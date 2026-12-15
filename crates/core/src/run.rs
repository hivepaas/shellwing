//! Running a command or a script on many hosts at once: each host on a
//! connection of its own for it, with no shell, a few at a time; what each
//! printed and how it ended, to put side by side.
//!
//! The script goes in on the command's input and is read whole before any
//! of it runs, so nothing in it can read the rest of it. sudo's password,
//! when the script uses sudo, goes in on the same input, ahead of it: sudo
//! gets it from an askpass program (see [`SUDO_ASKPASS`]), so it is never on
//! a command line, in a file or typed into a terminal.

use std::collections::BTreeMap;
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant};

use shellwing_ssh::config::Resolved;
use shellwing_ssh::{
    Auth, ExecConnection, Exit, HostKeyPolicy, Options, Prompt, Prompter, Secrets, Stream,
};
use tokio::runtime::Handle;
use tokio::sync::{Semaphore, oneshot};
use tokio::task::AbortHandle;
use zeroize::Zeroizing;

/// The largest script that is sent.
pub const MOST_SCRIPT: usize = 256 * 1024;

/// How much of each stream a host's run keeps.
pub const KEEP: usize = 1024 * 1024;

/// How often a running host's new output is sent to the app.
pub const PRINT_BEAT: Duration = Duration::from_millis(250);

/// How long a host may take to answer when its own settings say nothing
/// (`ConnectTimeout`).
pub const CONNECT_TIMEOUT: Duration = Duration::from_secs(10);

/// What runs the script on the host.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Interpreter {
    /// A POSIX shell (`sh`, `bash`, `zsh`…), by its name or path on the
    /// host, with the flags its `#!` line gave.
    Shell { program: String, flags: Vec<String> },
    /// Python, by its name or path on the host.
    Python(String),
    /// Windows PowerShell.
    PowerShell,
}

impl Interpreter {
    /// The ones offered to choose from.
    pub fn offered() -> Vec<Interpreter> {
        ["sh", "bash", "zsh", "python3", "powershell"]
            .iter()
            .filter_map(|n| Interpreter::named(n))
            .collect()
    }

    /// The one called `name` (a program's name or path on the host), if it
    /// is one the app knows how to give a script to.
    pub fn named(name: &str) -> Option<Interpreter> {
        // A name or path only: it is put in the command as it is.
        if name.is_empty()
            || !name
                .chars()
                .all(|c| c.is_ascii_alphanumeric() || "/._-".contains(c))
        {
            return None;
        }
        let base = name.rsplit('/').next().unwrap_or(name);
        let shell =
            |b: &str| ["sh", "bash", "dash", "zsh", "ksh", "mksh", "ash", "busybox"].contains(&b);
        Some(if shell(base) {
            Interpreter::Shell {
                program: name.to_string(),
                flags: vec![],
            }
        } else if base.starts_with("python") {
            Interpreter::Python(name.to_string())
        } else if matches!(base, "powershell" | "pwsh" | "powershell.exe" | "pwsh.exe") {
            Interpreter::PowerShell
        } else {
            return None;
        })
    }

    /// What the script's own first line asks for (`#!/bin/bash`,
    /// `#!/usr/bin/env python3`), else `sh`. A `#!` the app cannot give a
    /// script to is run by `sh`, as the shell would.
    pub fn of(script: &str) -> Interpreter {
        Self::from_shebang(script).unwrap_or_else(Self::sh)
    }

    /// The one the script's `#!` line names, if it names one.
    pub fn from_shebang(script: &str) -> Option<Interpreter> {
        let line = script.lines().next()?.strip_prefix("#!")?;
        let mut words = line.split_whitespace();
        let mut program = words.next()?;
        if program.rsplit('/').next() == Some("env") {
            program = words.find(|w| !w.starts_with('-'))?;
        }
        let mut found = Interpreter::named(program)?;
        if let Interpreter::Shell { flags, .. } = &mut found {
            // `-e`, `-eu` and the like; nothing that takes a value, nor
            // what changes where the script is read from (`-c`, `-s`).
            *flags = words
                .filter(|w| {
                    w.len() > 1
                        && w.starts_with('-')
                        && w[1..]
                            .chars()
                            .all(|c| c.is_ascii_alphabetic() && !"cs".contains(c))
                })
                .map(str::to_string)
                .collect();
        }
        Some(found)
    }

    pub fn sh() -> Interpreter {
        Interpreter::Shell {
            program: "sh".into(),
            flags: vec![],
        }
    }

    /// Its name, as shown.
    pub fn name(&self) -> &str {
        match self {
            Interpreter::Shell { program, .. } | Interpreter::Python(program) => {
                program.rsplit('/').next().unwrap_or(program)
            }
            Interpreter::PowerShell => "powershell",
        }
    }

    /// Whether sudo's password can be given to the script: a shell's.
    pub fn takes_sudo(&self) -> bool {
        matches!(self, Interpreter::Shell { .. })
    }
}

/// Whether `script` calls sudo itself, run by `interpreter`: a word `sudo`
/// where a command starts.
pub fn uses_sudo(script: &str, interpreter: &Interpreter) -> bool {
    interpreter.takes_sudo()
        && script.lines().any(|line| {
            let line = line.trim_start();
            !line.starts_with('#')
                && line
                    .split(|c: char| c.is_whitespace() || ";&|()`{}".contains(c))
                    .any(|w| w == "sudo")
        })
}

/// How a shell's script gives sudo its password, read from the first line
/// of the input: sudo runs an askpass that prints `$SHELLWING_SUDO`, and
/// only sudo's own process has that in its environment.
///
/// The askpass is a two-line script of its own, made where the host lets
/// it run, holding no secret, and taken away when the script ends: it
/// prints the password whatever it is asked. sudo-rs (Ubuntu's sudo from
/// 25.10) asks with `[sudo: <prompt>] Password: `, not with the prompt
/// alone. Where no such script can be made or run (no `mktemp`, every
/// place `noexec`), `printenv` is the askpass, asked with the prompt
/// `SHELLWING_SUDO`: as sudo itself asks it, not sudo-rs.
const SUDO_ASKPASS: &str = r#"IFS= read -r __shellwing_sudo
__shellwing_askpass=
for __shellwing_d in "${XDG_RUNTIME_DIR:-}" "${TMPDIR:-/tmp}" "${HOME:-}"; do
[ -n "$__shellwing_d" ] && [ -d "$__shellwing_d" ] || continue
__shellwing_a=$(umask 077 && mktemp "$__shellwing_d/.shellwing-askpass.XXXXXX" 2>/dev/null) || continue
printf '#!/bin/sh\nprintf "%%s\\n" "$SHELLWING_SUDO"\n' >"$__shellwing_a" && chmod 700 "$__shellwing_a" && [ "$(SHELLWING_SUDO=ok "$__shellwing_a" '[sudo: x] Password: ' 2>/dev/null)" = ok ] && { __shellwing_askpass=$__shellwing_a; break; }
rm -f "$__shellwing_a"
done
unset __shellwing_d __shellwing_a
if [ -n "$__shellwing_askpass" ]; then trap 'rm -f "$__shellwing_askpass"' EXIT
else __shellwing_askpass=$(command -v printenv) || { echo 'shellwing: no printenv on this host, for sudo to get the password from' >&2; exit 127; }
fi
sudo() ( SHELLWING_SUDO=$__shellwing_sudo; SUDO_ASKPASS=$__shellwing_askpass; export SHELLWING_SUDO SUDO_ASKPASS; command sudo -A -p SHELLWING_SUDO "$@" )
"#;

/// Whether `output` says sudo wanted a password it was not given, or a
/// terminal to ask on: in sudo's words, or sudo-rs's.
pub fn sudo_wanted_password(output: &str) -> bool {
    output.contains("sudo: a password is required")
        || output.contains("sudo: a terminal is required")
        || output.contains("you must have a tty to run sudo")
        || output.contains("sudo: A terminal is required to authenticate")
        || output.contains("sudo: interactive authentication is required")
}

/// Whether `output` says sudo turned the password down: sudo's
/// `3 incorrect password attempts`, sudo-rs's `maximum 3 incorrect
/// authentication attempts`.
pub fn sudo_refused_password(output: &str) -> bool {
    output.contains("incorrect password attempt")
        || output.contains("incorrect authentication attempt")
}

/// Whether `output` says sudo-rs got no password from its askpass: the
/// password was not given to it, not turned down.
pub fn sudo_got_no_password(output: &str) -> bool {
    output.contains("sudo: Authentication required but not attempted")
}

/// Whether `output` says sudo takes no askpass at all: a sudo-rs from
/// before it had one (Debian 13's 0.2.5) turns `-A` down as an option it
/// does not know, and says how it is used. The password cannot reach it.
pub fn sudo_lacks_askpass(output: &str) -> bool {
    output.contains("invalid option provided") && output.contains("usage: sudo")
}

/// What the host is sent: the command its shell runs, and the command's
/// input. `sudo`: the password sudo is given, for a shell's script.
pub fn invocation(
    script: &str,
    interpreter: &Interpreter,
    sudo: Option<&str>,
) -> (String, Zeroizing<Vec<u8>>) {
    let mut input = Zeroizing::new(Vec::with_capacity(script.len() + 64));
    match interpreter {
        Interpreter::Shell { program, flags } => {
            // Read whole first; then run in this shell, as the script.
            let mut body = String::new();
            if let Some(password) = sudo {
                input.extend_from_slice(password.as_bytes());
                input.push(b'\n');
                body.push_str(SUDO_ASKPASS);
            }
            body.push_str("__shellwing_script=$(cat); eval \"$__shellwing_script\"");
            input.extend_from_slice(script.as_bytes());
            let mut command = quote(program);
            for f in flags {
                command.push(' ');
                command.push_str(&quote(f));
            }
            command.push_str(" -c ");
            command.push_str(&quote(&body));
            (command, input)
        }
        Interpreter::Python(program) => {
            input.extend_from_slice(script.as_bytes());
            let body = "import sys; exec(compile(sys.stdin.read(), '<script>', 'exec'))";
            (format!("{} -c {}", quote(program), quote(body)), input)
        }
        Interpreter::PowerShell => {
            input.extend_from_slice(script.as_bytes());
            // Run by cmd, Windows' own shell for commands: no `'` quoting;
            // `$s` is PowerShell's, which cmd leaves alone.
            (
                "powershell -NoProfile -NonInteractive -Command \
                 \"$s = [Console]::In.ReadToEnd(); Invoke-Expression $s\""
                    .into(),
                input,
            )
        }
    }
}

/// `s` in single quotes for a POSIX shell (and fish), a `'` in it closed,
/// escaped and opened again.
fn quote(s: &str) -> String {
    format!("'{}'", s.replace('\'', "'\\''"))
}

/// How a host's run ended.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Outcome {
    /// It ran, and ended so.
    Ran(Ran),
    /// It could not connect, or sign in: why.
    NotConnected(String),
    /// It was still running after this long, and was given up on.
    GaveUp(Duration),
    /// Stopped by the person while it ran: `ended`, the host said it
    /// ended; else it may still run there (a server that takes no signals).
    Stopped { ended: bool },
    /// Connected, but the command did not start or its end was not seen:
    /// why.
    Failed(String),
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Ran {
    /// None when the host sent none (a signal ended it).
    pub status: Option<u32>,
    pub stdout: String,
    pub stderr: String,
    pub took: Duration,
    /// It printed more than [`KEEP`] on a stream: the rest is not kept.
    pub cut: bool,
}

impl Ran {
    pub fn ok(&self) -> bool {
        self.status == Some(0)
    }

    /// Whether sudo turned the password down.
    pub fn sudo_refused(&self) -> bool {
        sudo_refused_password(&self.stderr)
    }

    /// Whether sudo wanted a password the script was not given, or a
    /// terminal to ask on.
    pub fn sudo_asked(&self) -> bool {
        sudo_wanted_password(&self.stderr)
    }

    /// Whether the host's sudo takes no askpass, so not the password.
    pub fn sudo_lacks_askpass(&self) -> bool {
        sudo_lacks_askpass(&self.stderr)
    }
}

impl Outcome {
    pub fn ok(&self) -> bool {
        matches!(self, Outcome::Ran(r) if r.ok())
    }
}

/// What hosts that said the same thing have in common: an outcome without
/// its time.
#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Said {
    Ran {
        status: Option<u32>,
        stdout: String,
        stderr: String,
    },
    NotConnected(String),
    GaveUp,
    Stopped {
        ended: bool,
    },
    Failed(String),
}

impl From<&Outcome> for Said {
    fn from(o: &Outcome) -> Said {
        match o {
            Outcome::Ran(r) => Said::Ran {
                status: r.status,
                stdout: r.stdout.trim_end().to_string(),
                stderr: r.stderr.trim_end().to_string(),
            },
            Outcome::NotConnected(why) => Said::NotConnected(why.clone()),
            Outcome::GaveUp(_) => Said::GaveUp,
            Outcome::Stopped { ended } => Said::Stopped { ended: *ended },
            Outcome::Failed(why) => Said::Failed(why.clone()),
        }
    }
}

/// The hosts that ended the same way, together: those that ran and ended
/// well first, then the larger groups, else as they came.
pub fn groups<'a>(
    ended: impl IntoIterator<Item = (&'a str, &'a Outcome)>,
) -> Vec<(Said, Vec<String>)> {
    let mut out: Vec<(Said, Vec<String>)> = vec![];
    for (host, outcome) in ended {
        let said = Said::from(outcome);
        match out.iter_mut().find(|(s, _)| *s == said) {
            Some((_, hosts)) => hosts.push(host.to_string()),
            None => out.push((said, vec![host.to_string()])),
        }
    }
    let ok = |s: &Said| {
        matches!(
            s,
            Said::Ran {
                status: Some(0),
                ..
            }
        )
    };
    // Stable: equal ones keep the order they came in.
    out.sort_by_key(|(s, hosts)| (!ok(s), std::cmp::Reverse(hosts.len())));
    out
}

/// What a run tells the app, host by host.
#[derive(Debug)]
pub enum Event {
    /// The host's connection asks something (a password, a passphrase, a
    /// new host key): answer on `reply`, None to give up on the host.
    Asks {
        host: String,
        prompt: Prompt,
        reply: oneshot::Sender<Option<String>>,
    },
    Connected {
        host: String,
    },
    NotConnected {
        host: String,
        why: String,
    },
    /// The script started on the host.
    Started {
        host: String,
    },
    /// What the host printed since the last time, on each stream; sent
    /// every [`PRINT_BEAT`] while it prints, the rest coming with `Ended`.
    Printed {
        host: String,
        stdout: String,
        stderr: String,
    },
    Ended {
        host: String,
        outcome: Outcome,
    },
}

/// What is run, and how.
#[derive(Clone)]
pub struct Job {
    pub script: String,
    pub interpreter: Interpreter,
    /// sudo's password, given to a shell's script when it uses sudo.
    pub sudo: Option<Zeroizing<String>>,
    /// How long a host may run it before it is given up on.
    pub give_up: Duration,
}

/// The hosts of one Run tab: their connections, kept between runs, and the
/// work going on. Dropping it stops the work and closes the connections.
pub struct Fleet {
    rt: Handle,
    secrets: Arc<dyn Secrets>,
    policy: HostKeyPolicy,
    keepalive: Duration,
    connections: Arc<Mutex<BTreeMap<String, Arc<ExecConnection>>>>,
    /// Each host's task, by host.
    work: Mutex<Vec<(String, AbortHandle)>>,
    /// The hosts whose command runs now: what asks it to stop there.
    running: Running,
}

/// What stops the command running on each host, by host.
type Running = Arc<Mutex<BTreeMap<String, oneshot::Sender<()>>>>;

impl Fleet {
    pub fn new(rt: Handle, secrets: Arc<dyn Secrets>, settings: &shellwing_config::Ssh) -> Fleet {
        Fleet {
            rt,
            secrets,
            policy: crate::target::policy(settings.host_key),
            keepalive: Duration::from_secs(settings.keepalive),
            connections: Arc::default(),
            work: Mutex::default(),
            running: Arc::default(),
        }
    }

    /// Whether a command runs on any host now.
    pub fn running(&self) -> bool {
        self.running.lock().is_ok_and(|r| !r.is_empty())
    }

    /// Whether `host` is connected now.
    pub fn connected(&self, host: &str) -> bool {
        self.connections.lock().is_ok_and(|c| c.contains_key(host))
    }

    /// Connects to each of `hosts` (its name, and where it is) not
    /// connected yet, `limit` at a time, telling `events` how each went.
    pub fn connect(
        &self,
        hosts: Vec<(String, Resolved)>,
        limit: usize,
        events: async_channel::Sender<Event>,
    ) {
        self.each(hosts, limit, events, None);
    }

    /// Runs `job` on `hosts`, `limit` at a time, connecting first to those
    /// not connected yet.
    pub fn run(
        &self,
        hosts: Vec<(String, Resolved)>,
        job: Job,
        limit: usize,
        events: async_channel::Sender<Event>,
    ) {
        self.each(hosts, limit, events, Some(Arc::new(job)));
    }

    /// Stops what is going on: hosts not yet started are left alone; on
    /// those running, the command is stopped on the host (TERM, then KILL),
    /// each ending as [`Outcome::Stopped`]. Cutting them off would leave the
    /// commands running there. The connections stay.
    pub fn stop(&self) {
        let mut running = self
            .running
            .lock()
            .map(|mut r| std::mem::take(&mut *r))
            .unwrap_or_default();
        if let Ok(mut work) = self.work.lock() {
            for (host, task) in work.drain(..) {
                match running.remove(&host) {
                    Some(stop) => {
                        let _ = stop.send(());
                    }
                    None => task.abort(),
                }
            }
        }
    }

    fn each(
        &self,
        hosts: Vec<(String, Resolved)>,
        limit: usize,
        events: async_channel::Sender<Event>,
        job: Option<Arc<Job>>,
    ) {
        let turns = Arc::new(Semaphore::new(limit.max(1)));
        let mut tasks = vec![];
        for (host, target) in hosts {
            let (turns, events, job) = (turns.clone(), events.clone(), job.clone());
            let (connections, running) = (self.connections.clone(), self.running.clone());
            let options = self.options(&host, target, events.clone());
            let name = host.clone();
            tasks.push((
                name,
                self.rt
                    .spawn(async move {
                        let Ok(_turn) = turns.acquire_owned().await else {
                            return;
                        };
                        one(host, options, job, connections, running, events).await;
                    })
                    .abort_handle(),
            ));
        }
        if let Ok(mut work) = self.work.lock() {
            work.retain(|(_, t)| !t.is_finished());
            work.extend(tasks);
        }
    }

    /// How `host` is connected to: as a tab would, its questions sent to
    /// the app, its forwards, agent and X11 left out.
    fn options(
        &self,
        host: &str,
        mut target: Resolved,
        events: async_channel::Sender<Event>,
    ) -> Options {
        target.forwards.clear();
        target.forward_agent = false;
        for hop in target.jumps.iter_mut() {
            hop.connect_timeout.get_or_insert(CONNECT_TIMEOUT);
        }
        target.connect_timeout.get_or_insert(CONNECT_TIMEOUT);
        let (prompter, mut questions) = Prompter::new();
        let asking = host.to_string();
        self.rt.spawn(async move {
            while let Some(req) = questions.recv().await {
                let (reply, answer) = oneshot::channel();
                let asked = Event::Asks {
                    host: asking.clone(),
                    prompt: req.prompt,
                    reply,
                };
                if events.send(asked).await.is_err() {
                    let _ = req.reply.send(None);
                    continue;
                }
                let _ = req.reply.send(answer.await.ok().flatten());
            }
        });
        Options {
            target,
            auth: Auth {
                agent: true,
                password: cfg!(debug_assertions)
                    .then(|| std::env::var("SHELLWING_PASSWORD").ok())
                    .flatten(),
                agent_socket: None,
            },
            policy: self.policy,
            known_hosts: std::env::var_os("SHELLWING_KNOWN_HOSTS").map(Into::into),
            prompter: Some(prompter),
            host_key_prompter: None,
            secrets: Some(self.secrets.clone()),
            forwarded: None,
            keepalive: Some(self.keepalive),
            size: None,
            cols: 80,
            rows: 24,
            term: "dumb".into(),
        }
    }
}

impl Drop for Fleet {
    fn drop(&mut self) {
        self.stop();
    }
}

/// One host: connected if it is not, then `job` run on it, if there is one.
async fn one(
    host: String,
    options: Options,
    job: Option<Arc<Job>>,
    connections: Arc<Mutex<BTreeMap<String, Arc<ExecConnection>>>>,
    running: Running,
    events: async_channel::Sender<Event>,
) {
    let existing = connections.lock().ok().and_then(|c| c.get(&host).cloned());
    let connection = match existing {
        Some(c) => c,
        None => match shellwing_ssh::connect_exec(options).await {
            Ok(c) => {
                let c = Arc::new(c);
                if let Ok(mut all) = connections.lock() {
                    all.insert(host.clone(), c.clone());
                }
                let _ = events.send(Event::Connected { host: host.clone() }).await;
                c
            }
            Err(e) => {
                let why = e.to_string();
                let _ = events
                    .send(Event::NotConnected {
                        host: host.clone(),
                        why: why.clone(),
                    })
                    .await;
                if job.is_some() {
                    let outcome = Outcome::NotConnected(why);
                    let _ = events.send(Event::Ended { host, outcome }).await;
                }
                return;
            }
        },
    };
    let Some(job) = job else {
        return;
    };
    let sudo = job
        .sudo
        .as_deref()
        .filter(|_| uses_sudo(&job.script, &job.interpreter))
        .map(String::as_str);
    let (command, input) = invocation(&job.script, &job.interpreter, sudo);
    let _ = events.send(Event::Started { host: host.clone() }).await;
    let began = Instant::now();
    let printing = Arc::new(Mutex::new(Printing::default()));
    // Given up on, it is stopped on the host (TERM, then KILL), and
    // waited for that long more: cutting its channel would leave it running.
    let (stop, asked) = oneshot::channel();
    // The person's Stop ([`Fleet::stop`]) comes through here.
    let (stopper, mut stopped) = oneshot::channel();
    if let Ok(mut r) = running.lock() {
        r.insert(host.clone(), stopper);
    }
    let ran = {
        let printing = printing.clone();
        let host = host.clone();
        let events = events.clone();
        let give_up = job.give_up;
        async move {
            let to = printing.clone();
            let ran = connection.stream(
                &command,
                &input,
                move |stream, data| {
                    if let Ok(mut p) = to.lock() {
                        p.add(stream, data);
                    }
                },
                asked,
            );
            tokio::pin!(ran);
            let mut beat = tokio::time::interval(PRINT_BEAT);
            let over = tokio::time::sleep(give_up);
            tokio::pin!(over);
            let (mut stop, mut gave_up, mut by_person) = (Some(stop), false, false);
            loop {
                tokio::select! {
                    ended = &mut ran => break (ended, gave_up, by_person),
                    () = &mut over, if !gave_up && !by_person => {
                        gave_up = true;
                        if let Some(stop) = stop.take() {
                            let _ = stop.send(());
                        }
                    }
                    asked = &mut stopped, if !gave_up && !by_person => {
                        // Dropped, not sent: the run is over for this host.
                        if asked.is_ok() {
                            by_person = true;
                            if let Some(stop) = stop.take() {
                                let _ = stop.send(());
                            }
                        }
                    }
                    _ = beat.tick() => {
                        let new = printing.lock().ok().and_then(|mut p| p.take_new());
                        if let Some((stdout, stderr)) = new {
                            let host = host.clone();
                            let _ = events.send(Event::Printed { host, stdout, stderr }).await;
                        }
                    }
                }
            }
        }
    };
    let ran = ran.await;
    if let Ok(mut r) = running.lock() {
        r.remove(&host);
    }
    let outcome = match ran {
        (_, true, _) => Outcome::GaveUp(job.give_up),
        (ended, _, true) => Outcome::Stopped {
            ended: matches!(ended, Ok(Exit::Ended(_))),
        },
        (Ok(Exit::Unheard), _, _) => Outcome::Failed("its end was not heard".into()),
        (Ok(Exit::Ended(status)), _, _) => {
            let p = printing.lock().map(|p| p.clone()).unwrap_or_default();
            Outcome::Ran(Ran {
                status,
                cut: p.stdout.len() >= KEEP || p.stderr.len() >= KEEP,
                stdout: String::from_utf8_lossy(&p.stdout).into_owned(),
                stderr: String::from_utf8_lossy(&p.stderr).into_owned(),
                took: began.elapsed(),
            })
        }
        (Err(e), _, _) => {
            // The connection is likely gone: the next run connects again.
            if let Ok(mut all) = connections.lock() {
                all.remove(&host);
            }
            Outcome::Failed(e.to_string())
        }
    };
    let _ = events.send(Event::Ended { host, outcome }).await;
}

/// What a running host printed: the first [`KEEP`] bytes of each stream,
/// and how much of each was sent to the app already.
#[derive(Clone, Default)]
struct Printing {
    stdout: Vec<u8>,
    stderr: Vec<u8>,
    sent: (usize, usize),
}

impl Printing {
    fn add(&mut self, stream: Stream, data: &[u8]) {
        let buf = match stream {
            Stream::Out => &mut self.stdout,
            Stream::Err => &mut self.stderr,
        };
        let room = KEEP.saturating_sub(buf.len());
        buf.extend_from_slice(&data[..data.len().min(room)]);
    }

    /// What was printed since the last time, if anything: up to the end of
    /// its last whole character, the rest waiting for the bytes that end it.
    fn take_new(&mut self) -> Option<(String, String)> {
        let out = whole(&self.stdout[self.sent.0..]);
        let err = whole(&self.stderr[self.sent.1..]);
        if out.is_empty() && err.is_empty() {
            return None;
        }
        self.sent.0 += out.len();
        self.sent.1 += err.len();
        Some((
            String::from_utf8_lossy(out).into_owned(),
            String::from_utf8_lossy(err).into_owned(),
        ))
    }
}

/// `bytes` but a character cut off at their end, whose other bytes are to
/// come.
fn whole(bytes: &[u8]) -> &[u8] {
    // The last character starts at most 3 bytes back.
    for back in 1..=bytes.len().min(3) {
        let b = bytes[bytes.len() - back];
        if b & 0xC0 != 0x80 {
            let needs = match b {
                0xC0..=0xDF => 2,
                0xE0..=0xEF => 3,
                0xF0..=0xF7 => 4,
                _ => 1,
            };
            return if needs > back {
                &bytes[..bytes.len() - back]
            } else {
                bytes
            };
        }
    }
    bytes
}

/// The person's saved passwords and passphrases, keys and certificates, for
/// a run's connections as for a tab's; what is typed there is not offered
/// for saving.
pub fn secrets(
    vault: crate::secrets::VaultSlot,
    settings: &shellwing_config::Settings,
) -> Arc<dyn Secrets> {
    let (learned, _) = async_channel::unbounded();
    Arc::new(crate::secrets::SessionSecrets {
        vault,
        learned,
        server: match settings.sync.place() {
            Some(shellwing_config::SyncPlace::Server(s)) => Some(s.url),
            _ => None,
        },
    })
}

#[cfg(all(test, unix))]
mod tests {
    use super::*;
    use std::io::Write;
    use std::process::{Command, Stdio};

    /// Runs what [`invocation`] makes as a host's shell would: `sh -c`.
    fn run(
        script: &str,
        interpreter: &Interpreter,
        sudo: Option<&str>,
        path: Option<&str>,
    ) -> (Option<i32>, String, String) {
        run_with(script, interpreter, sudo, path, &[])
    }

    /// As [`run`], with `env` set too: an empty value unset.
    fn run_with(
        script: &str,
        interpreter: &Interpreter,
        sudo: Option<&str>,
        path: Option<&str>,
        env: &[(&str, &str)],
    ) -> (Option<i32>, String, String) {
        let (command, input) = invocation(script, interpreter, sudo);
        let mut c = Command::new("sh");
        c.arg("-c").arg(&command);
        if let Some(dir) = path {
            let old = std::env::var("PATH").unwrap_or_default();
            c.env("PATH", format!("{dir}:{old}"));
        }
        for (k, v) in env {
            if v.is_empty() {
                c.env_remove(k);
            } else {
                c.env(k, v);
            }
        }
        let mut child = c
            .stdin(Stdio::piped())
            .stdout(Stdio::piped())
            .stderr(Stdio::piped())
            .spawn()
            .expect("sh");
        child
            .stdin
            .take()
            .expect("stdin")
            .write_all(&input)
            .expect("input");
        let out = child.wait_with_output().expect("ran");
        (
            out.status.code(),
            String::from_utf8_lossy(&out.stdout).into_owned(),
            String::from_utf8_lossy(&out.stderr).into_owned(),
        )
    }

    #[test]
    fn the_first_line_names_the_interpreter() {
        assert_eq!(Interpreter::of("echo hi"), Interpreter::sh());
        assert_eq!(
            Interpreter::of("#!/bin/bash -eu\nx"),
            Interpreter::Shell {
                program: "/bin/bash".into(),
                flags: vec!["-eu".into()]
            }
        );
        assert_eq!(Interpreter::of("#!/usr/bin/env bash\n").name(), "bash");
        assert_eq!(
            Interpreter::of("#!/usr/bin/env python3\nprint(1)"),
            Interpreter::Python("python3".into())
        );
        assert_eq!(
            Interpreter::of("#!/usr/bin/env -S ruby\n"),
            Interpreter::sh()
        );
        // Nothing that could be read as more than a program.
        assert_eq!(Interpreter::named("bash; rm -rf ~"), None);
        assert_eq!(
            Interpreter::of("#!/bin/sh -c 'x'\n"),
            Interpreter::Shell {
                program: "/bin/sh".into(),
                flags: vec![]
            }
        );
    }

    #[test]
    fn sudo_where_a_command_starts() {
        let sh = Interpreter::sh();
        assert!(uses_sudo("sudo systemctl reload nginx", &sh));
        assert!(uses_sudo("set -e\nnginx -t && sudo nginx -s reload", &sh));
        assert!(uses_sudo("x=$(sudo cat /etc/shadow)", &sh));
        assert!(!uses_sudo("# sudo is not needed\necho pseudo", &sh));
        assert!(!uses_sudo("echo sudoers", &sh));
        assert!(!uses_sudo("sudo x", &Interpreter::Python("python3".into())));
    }

    #[test]
    fn the_script_arrives_as_it_was_written() {
        let script = "#!/bin/sh\nx='it'\\''s'\necho \"$x\" '$HOME' \\\\ \"é\"\necho \"$0\" >/dev/null\nexit 3";
        let (code, out, _) = run(script, &Interpreter::of(script), None, None);
        assert_eq!(code, Some(3));
        assert_eq!(out, "it's $HOME \\ é\n");
    }

    /// What reads its input gets nothing: not the rest of the script.
    #[test]
    fn nothing_in_it_reads_the_rest_of_it() {
        let script = "read line\necho \"read: [$line]\"\necho after";
        let (code, out, _) = run(script, &Interpreter::sh(), None, None);
        assert_eq!(code, Some(0));
        assert_eq!(out, "read: []\nafter\n");
    }

    /// Which sudo a stand-in is.
    #[derive(Clone, Copy, Debug)]
    enum Sudo {
        /// sudo itself: asks its askpass with the prompt as given.
        Classic,
        /// sudo-rs: asks with `[sudo: <prompt>] Password: `, and says so
        /// when the askpass gave nothing.
        Rs,
        /// sudo-rs before it had an askpass (Debian 13's 0.2.5): `-A` is
        /// an option it does not know.
        Old,
    }

    /// A stand-in for sudo: asks its askpass with its prompt, as sudo -A
    /// does (or sudo-rs, with the prompt in its own words), and runs the
    /// command for the right password.
    fn fake_sudo(kind: Sudo) -> tempdir::Dir {
        let dir = tempdir::Dir::new(&format!("fake-sudo-{kind:?}"));
        let sudo = dir.path.join("sudo");
        let old = match kind {
            Sudo::Old => {
                "for a; do [ \"$a\" = -A ] && { echo 'invalid option provided' >&2; \
                 echo 'usage: sudo -h | -K | -k | -V' >&2; exit 1; }; done\n"
            }
            _ => "",
        };
        let (ask, nothing, refused) = match kind {
            Sudo::Classic | Sudo::Old => ("\"$prompt\"", "", "sudo: 3 incorrect password attempts"),
            Sudo::Rs => (
                "\"[sudo: $prompt] Password: \"",
                "[ -n \"$pw\" ] || { echo 'sudo: Authentication required but not attempted' >&2; exit 1; }\n",
                "sudo: maximum 3 incorrect authentication attempts",
            ),
        };
        std::fs::write(
            &sudo,
            format!(
                "#!/bin/sh\n\
                 {old}\
                 [ \"$1\" = -A ] || {{ echo 'sudo: a terminal is required to read the password' >&2; exit 1; }}\n\
                 shift; [ \"$1\" = -p ] && {{ prompt=$2; shift 2; }}\n\
                 pw=$(\"$SUDO_ASKPASS\" {ask})\n\
                 {nothing}\
                 [ \"$pw\" = 'pa ss' ] && exec \"$@\"\n\
                 echo '{refused}' >&2; exit 1\n"
            ),
        )
        .expect("sudo");
        use std::os::unix::fs::PermissionsExt;
        std::fs::set_permissions(&sudo, std::fs::Permissions::from_mode(0o755)).expect("chmod");
        dir
    }

    mod tempdir {
        pub struct Dir {
            pub path: std::path::PathBuf,
        }
        impl Dir {
            pub fn new(name: &str) -> Dir {
                let path = std::env::temp_dir().join(format!(
                    "shellwing-run-{name}-{}-{:?}",
                    std::process::id(),
                    std::thread::current().id()
                ));
                let _ = std::fs::remove_dir_all(&path);
                std::fs::create_dir_all(&path).expect("dir");
                Dir { path }
            }
        }
        impl Drop for Dir {
            fn drop(&mut self) {
                let _ = std::fs::remove_dir_all(&self.path);
            }
        }
    }

    #[test]
    fn sudo_gets_the_password_and_nothing_else_does() {
        for kind in [Sudo::Classic, Sudo::Rs] {
            let dir = fake_sudo(kind);
            let path = dir.path.to_string_lossy().into_owned();
            let script = "sudo echo \"as root: $1\" ok\necho \"seen: [$SHELLWING_SUDO]\"\nread x; echo \"read: [$x]\"";
            let (code, out, err) = run(script, &Interpreter::sh(), Some("pa ss"), Some(&path));
            assert_eq!(code, Some(0), "{kind:?}: {err}");
            assert_eq!(out, "as root:  ok\nseen: []\nread: []\n", "{kind:?}");

            // What is piped to sudo's command still reaches it.
            let (code, out, err) = run(
                "echo piped | sudo cat",
                &Interpreter::sh(),
                Some("pa ss"),
                Some(&path),
            );
            assert_eq!(
                (code, out.as_str()),
                (Some(0), "piped\n"),
                "{kind:?}: {err}"
            );

            let (code, _, err) = run("sudo true", &Interpreter::sh(), Some("wrong"), Some(&path));
            assert_eq!(code, Some(1), "{kind:?}");
            let ran = Ran {
                status: Some(1),
                stdout: String::new(),
                stderr: err,
                took: Duration::ZERO,
                cut: false,
            };
            assert!(ran.sudo_refused(), "{kind:?}: {}", ran.stderr);
        }
    }

    /// The askpass is made where the script runs and gone when it ends.
    #[test]
    fn the_askpass_is_taken_away() {
        let dir = fake_sudo(Sudo::Rs);
        let path = dir.path.to_string_lossy().into_owned();
        let tmp = tempdir::Dir::new("askpass-tmp");
        let at = tmp.path.to_string_lossy().into_owned();
        let env = [("XDG_RUNTIME_DIR", ""), ("TMPDIR", at.as_str())];
        let script = "sudo true; ls -A \"$TMPDIR\"";
        let (code, out, err) =
            run_with(script, &Interpreter::sh(), Some("pa ss"), Some(&path), &env);
        assert_eq!(code, Some(0), "{err}");
        assert!(
            out.starts_with(".shellwing-askpass."),
            "made there: {out:?}"
        );
        let left: Vec<_> = std::fs::read_dir(&tmp.path).expect("dir").collect();
        assert!(left.is_empty(), "left: {left:?}");
    }

    /// A sudo-rs from before it had an askpass is said as such: not as a
    /// password turned down, nor one wanted.
    #[test]
    fn a_sudo_without_an_askpass_is_said_as_such() {
        let dir = fake_sudo(Sudo::Old);
        let path = dir.path.to_string_lossy().into_owned();
        let (code, out, err) = run(
            "sudo echo ok",
            &Interpreter::sh(),
            Some("pa ss"),
            Some(&path),
        );
        assert_eq!((code, out.as_str()), (Some(1), ""), "{err}");
        assert!(sudo_lacks_askpass(&err), "{err}");
        assert!(
            !sudo_refused_password(&err)
                && !sudo_wanted_password(&err)
                && !sudo_got_no_password(&err),
            "{err}"
        );
        // Without the password, it asks for a terminal, as any sudo.
        let (_, _, err) = run("sudo echo ok", &Interpreter::sh(), None, Some(&path));
        assert!(
            sudo_wanted_password(&err) && !sudo_lacks_askpass(&err),
            "{err}"
        );
    }

    /// Where no askpass of its own can be made, `printenv` is: sudo takes
    /// it, and sudo-rs says it got no password.
    #[test]
    fn without_a_place_for_the_askpass_printenv_is_it() {
        let env = [
            ("XDG_RUNTIME_DIR", ""),
            ("TMPDIR", "/nonexistent/shellwing"),
            ("HOME", "/nonexistent/shellwing"),
        ];
        let dir = fake_sudo(Sudo::Classic);
        let path = dir.path.to_string_lossy().into_owned();
        let (code, out, err) = run_with(
            "sudo echo ok",
            &Interpreter::sh(),
            Some("pa ss"),
            Some(&path),
            &env,
        );
        assert_eq!((code, out.as_str()), (Some(0), "ok\n"), "{err}");

        let dir = fake_sudo(Sudo::Rs);
        let path = dir.path.to_string_lossy().into_owned();
        let (code, _, err) = run_with(
            "sudo echo ok",
            &Interpreter::sh(),
            Some("pa ss"),
            Some(&path),
            &env,
        );
        assert_eq!(code, Some(1));
        assert!(
            sudo_got_no_password(&err) && !sudo_refused_password(&err),
            "{err}"
        );
    }

    #[test]
    fn python_reads_its_script_whole() {
        if Command::new("python3").arg("-V").output().is_err() {
            eprintln!("skipped: no python3");
            return;
        }
        let script = "#!/usr/bin/env python3\nimport sys\nprint('it\\'s', repr(sys.stdin.read()))\nsys.exit(4)";
        let (code, out, err) = run(script, &Interpreter::of(script), None, None);
        assert_eq!(code, Some(4), "{err}");
        assert_eq!(out, "it's ''\n");
    }

    #[test]
    fn what_is_printed_goes_on_in_whole_characters() {
        let mut p = Printing::default();
        assert_eq!(p.take_new(), None, "nothing yet");
        let e = "é".as_bytes();
        p.add(Stream::Out, b"h");
        p.add(Stream::Out, &e[..1]);
        p.add(Stream::Err, b"oops\n");
        assert_eq!(p.take_new(), Some(("h".into(), "oops\n".into())));
        assert_eq!(p.take_new(), None, "the rest of it to come");
        p.add(Stream::Out, &e[1..]);
        p.add(Stream::Out, b"llo");
        assert_eq!(p.take_new(), Some(("éllo".into(), String::new())));
        assert_eq!(p.stdout, "héllo".as_bytes(), "all of it kept");
    }

    #[test]
    fn a_stream_keeps_its_first_part() {
        let mut p = Printing::default();
        p.add(Stream::Out, &vec![b'a'; KEEP - 1]);
        p.add(Stream::Out, b"bcd");
        assert_eq!(p.stdout.len(), KEEP);
        assert_eq!(p.stdout.last(), Some(&b'b'));
    }

    #[test]
    fn hosts_that_said_the_same_go_together() {
        let ran = |status, out: &str| {
            Outcome::Ran(Ran {
                status: Some(status),
                stdout: out.into(),
                stderr: String::new(),
                took: Duration::from_millis(status as u64 * 10 + out.len() as u64),
                cut: false,
            })
        };
        let ended = [
            ("web-3", ran(3, "inactive\n")),
            ("api-1", ran(0, "active\n")),
            ("stg-web", Outcome::NotConnected("timed out".into())),
            ("api-2", ran(0, "active")),
            ("web-4", ran(3, "inactive")),
            ("web-5", ran(3, "inactive")),
        ];
        let groups = groups(ended.iter().map(|(h, o)| (*h, o)));
        let hosts: Vec<Vec<String>> = groups.into_iter().map(|(_, h)| h).collect();
        assert_eq!(
            hosts,
            [
                vec!["api-1", "api-2"],
                vec!["web-3", "web-4", "web-5"],
                vec!["stg-web"]
            ]
            .map(|v| v.into_iter().map(String::from).collect::<Vec<_>>())
        );
    }
}
