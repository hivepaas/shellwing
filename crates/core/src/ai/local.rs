//! A command an AI runs on this computer, the host the host list calls
//! *Local terminal*: the person's shell runs it, as a host's runs one over
//! SSH, with no terminal; what it prints is the job's output, and stopping it
//! stops its whole group, TERM then KILL, as a host's does.
//!
//! It runs as the person, with what they can reach from here: their keys,
//! the tokens of their tools. ssh-agent's socket is left out of what it
//! gets, so it does not reach hosts by the person's agent; writing in
//! shellwing's own folder is risky (see [`protected`]).

use std::process::Stdio;
use std::time::Duration;

use shellwing_ssh::{Exit, STOP_KILL_WAIT, STOP_TERM_WAIT};
use tokio::io::{AsyncReadExt, AsyncWriteExt};
use tokio::sync::oneshot;
use tokio::time::Instant;

/// What the host is called to an AI, and its spec.
pub const NAME: &str = "local";
pub use crate::local::SPEC;

/// How long what a command left running may still print once the command
/// ended (`sleep 60 &` keeps the output open): then it is not waited for.
const AFTER_END: Duration = Duration::from_secs(1);

/// The program and the words that run `command` in `shell` (the local
/// terminal's: `bash`, `zsh -l`, `pwsh -NoLogo`…), as `ssh host command`
/// runs it in the user's shell there. `posix`: the command is written for
/// `sh` (an environment's values or sudo's password on its input), and runs
/// in it whatever the shell.
pub fn argv(shell: &[String], command: &str, posix: bool) -> Vec<String> {
    if posix || shell.is_empty() {
        return vec!["/bin/sh".into(), "-c".into(), command.into()];
    }
    let name = name(shell);
    let mut argv = shell.to_vec();
    match name.as_str() {
        "pwsh" | "powershell" => {
            argv.retain(|a| !a.eq_ignore_ascii_case("-nologo"));
            argv.extend([
                "-NoLogo".into(),
                "-NonInteractive".into(),
                "-Command".into(),
            ]);
        }
        "cmd" => argv.extend(["/D".into(), "/S".into(), "/C".into()]),
        _ => argv.push("-c".into()),
    }
    argv.push(command.into());
    argv
}

/// Who runs a command here: the person's user name.
pub fn user() -> String {
    std::env::var("USER")
        .or_else(|_| std::env::var("USERNAME"))
        .unwrap_or_default()
}

/// The shell's name, whichever system wrote its path: `pwsh`, `cmd`, `zsh`.
fn name(shell: &[String]) -> String {
    let name = shell
        .first()
        .and_then(|p| p.rsplit(['/', '\\']).next())
        .unwrap_or_default()
        .to_lowercase();
    name.strip_suffix(".exe")
        .map(str::to_string)
        .unwrap_or(name)
}

/// Whether a command can be typed into a tab of `shell`, as through a tab
/// it is: its line is written for a POSIX shell (`printf`, `trap`, `eval`),
/// which fish, PowerShell and cmd are not.
pub fn types_into(shell: &[String]) -> bool {
    matches!(
        name(shell).as_str(),
        "sh" | "bash" | "zsh" | "dash" | "ksh" | "mksh" | "ash" | "busybox"
    )
}

/// Runs `argv` in the person's home folder, `input` on its input, and
/// gives `print` what it prints, its errors too, as it comes. A word on
/// `stop` stops it, and its group: TERM, then KILL; one that still has not
/// ended is left ([`Exit::Unheard`]).
pub async fn stream(
    argv: &[String],
    input: &[u8],
    mut print: impl FnMut(&[u8]),
    mut stop: oneshot::Receiver<()>,
) -> Result<Exit, String> {
    let (program, args) = argv.split_first().ok_or("no shell to run it")?;
    let mut cmd = tokio::process::Command::new(program);
    cmd.args(args)
        .env_remove("SSH_AUTH_SOCK")
        .env("TERM", "dumb")
        .stdin(if input.is_empty() {
            Stdio::null()
        } else {
            Stdio::piped()
        })
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .kill_on_drop(true);
    if let Some(home) = dirs::home_dir() {
        cmd.current_dir(home);
    }
    // Its own group, so stopping it stops what it started.
    #[cfg(unix)]
    cmd.process_group(0);
    // No console window flashing up for it.
    #[cfg(windows)]
    cmd.creation_flags(0x0800_0000);
    let mut child = cmd
        .spawn()
        .map_err(|e| format!("cannot run {program}: {e}"))?;
    let pid = child.id();
    if let Some(mut to) = child.stdin.take() {
        let input = input.to_vec();
        tokio::spawn(async move {
            let _ = to.write_all(&input).await;
        });
    }
    let (mut out, mut err) = (child.stdout.take(), child.stderr.take());
    let (mut out_buf, mut err_buf) = (vec![0u8; 16 * 1024], vec![0u8; 16 * 1024]);
    let mut status: Option<Option<u32>> = None;
    let mut asked = true;
    // When the next step of stopping is due: KILL, then leaving it.
    let mut next: Option<(Instant, bool)> = None;
    let far = Instant::now() + Duration::from_secs(365 * 24 * 3600);
    loop {
        if status.is_some() && out.is_none() && err.is_none() {
            break;
        }
        let due = next.map_or(far, |(at, _)| at);
        tokio::select! {
            n = read(&mut out, &mut out_buf), if out.is_some() => match n {
                Some(n) => print(&out_buf[..n]),
                None => out = None,
            },
            n = read(&mut err, &mut err_buf), if err.is_some() => match n {
                Some(n) => print(&err_buf[..n]),
                None => err = None,
            },
            s = child.wait(), if status.is_none() => {
                status = Some(s.ok().and_then(|s| s.code()).map(|c| c as u32));
                // What it left running may hold its output open.
                next = Some((Instant::now() + AFTER_END, false));
            }
            said = &mut stop, if asked && status.is_none() => {
                asked = false;
                if said.is_ok() {
                    signal(pid, false);
                    next = Some((Instant::now() + STOP_TERM_WAIT, true));
                }
            }
            _ = tokio::time::sleep_until(due), if next.is_some() => {
                match (status, next) {
                    // Ended: what it left is not waited for.
                    (Some(_), _) => break,
                    (None, Some((_, true))) => {
                        signal(pid, true);
                        next = Some((Instant::now() + STOP_KILL_WAIT, false));
                    }
                    _ => return Ok(Exit::Unheard),
                }
            }
        }
    }
    Ok(Exit::Ended(status.flatten()))
}

async fn read<R: tokio::io::AsyncRead + Unpin>(
    from: &mut Option<R>,
    buf: &mut [u8],
) -> Option<usize> {
    match from.as_mut()?.read(buf).await {
        Ok(0) | Err(_) => None,
        Ok(n) => Some(n),
    }
}

/// Sends the group of `pid` TERM, or KILL.
#[cfg(unix)]
fn signal(pid: Option<u32>, kill: bool) {
    use nix::sys::signal::{Signal, killpg};
    use nix::unistd::Pid;
    let Some(pid) = pid.and_then(|p| i32::try_from(p).ok()) else {
        return;
    };
    let sig = if kill {
        Signal::SIGKILL
    } else {
        Signal::SIGTERM
    };
    let _ = killpg(Pid::from_raw(pid), sig);
}

/// Ends `pid` and what it started: Windows has no TERM to send a program
/// with no window, so both steps end them.
#[cfg(windows)]
fn signal(pid: Option<u32>, _kill: bool) {
    use std::os::windows::process::CommandExt;
    let Some(pid) = pid else {
        return;
    };
    let _ = std::process::Command::new("taskkill")
        .args(["/T", "/F", "/PID", &pid.to_string()])
        .creation_flags(0x0800_0000)
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status();
}

/// The risky list's lines for writing in shellwing's own folder, its
/// grants (`state/ai.json`) and its AI activity among what is there: an
/// agent on this computer does not give itself more there unseen, where
/// risky commands wait. Under the home folder it is written from `~/`, so
/// it fits however the command spells the home; under `%APPDATA%` (Windows)
/// as cmd and PowerShell spell that too. Paths with `/`: see [`matched`].
pub fn protected() -> Vec<String> {
    let Some(dir) = shellwing_config::Store::default_dir() else {
        return vec![];
    };
    let slashed = |p: &std::path::Path| p.to_string_lossy().replace('\\', "/");
    let mut lines = vec![];
    match dirs::home_dir().and_then(|h| dir.strip_prefix(&h).ok().map(slashed)) {
        Some(rest) => lines.push(format!("~/{rest}")),
        None => lines.push(slashed(&dir)),
    }
    if let Some(rest) = std::env::var_os("APPDATA").and_then(|a| {
        dir.strip_prefix(std::path::PathBuf::from(a))
            .ok()
            .map(slashed)
    }) {
        lines.push(format!("%appdata%/{rest}"));
        lines.push(format!("$env:appdata/{rest}"));
    }
    lines
        .into_iter()
        .map(|p| format!("> {}/", p.trim_end_matches('/')))
        .collect()
}

/// `command` as the risky list reads it, run here in `shell`: cmd and
/// PowerShell take `\` as a path's, not an escape, so it reads as `/`.
pub fn matched(shell: &[String], command: &str) -> String {
    if types_into(shell) {
        command.to_string()
    } else {
        command.replace('\\', "/")
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn words(v: &[&str]) -> Vec<String> {
        v.iter().map(|s| s.to_string()).collect()
    }

    #[test]
    fn a_tab_is_typed_into_where_its_shell_is_posix() {
        assert!(types_into(&words(&["/bin/zsh", "-l"])));
        assert!(types_into(&words(&[
            "C:\\Program Files\\Git\\bin\\bash.exe"
        ])));
        assert!(!types_into(&words(&["/usr/bin/fish"])));
        assert!(!types_into(&words(&["pwsh.exe", "-NoLogo"])));
        assert!(!types_into(&words(&["cmd.exe"])));
    }

    #[test]
    fn cmd_and_powershell_paths_read_as_theirs() {
        let path = "type C:\\Users\\me\\x";
        assert_eq!(matched(&words(&["cmd.exe"]), path), "type C:/Users/me/x");
        assert_eq!(matched(&words(&["pwsh"]), path), "type C:/Users/me/x");
        assert_eq!(matched(&words(&["/bin/bash"]), "\\rm -rf x"), "\\rm -rf x");
    }

    #[test]
    fn the_shell_runs_the_command() {
        assert_eq!(
            argv(&words(&["/bin/zsh", "-l"]), "ls", false),
            words(&["/bin/zsh", "-l", "-c", "ls"])
        );
        assert_eq!(
            argv(&words(&["pwsh.exe", "-NoLogo"]), "dir", false),
            words(&["pwsh.exe", "-NoLogo", "-NonInteractive", "-Command", "dir"])
        );
        assert_eq!(
            argv(&words(&["C:\\Windows\\System32\\cmd.exe"]), "dir", false),
            words(&["C:\\Windows\\System32\\cmd.exe", "/D", "/S", "/C", "dir"])
        );
        // Written for sh: sh runs it, whatever the shell.
        assert_eq!(
            argv(&words(&["fish"]), "X=1 sh", true),
            words(&["/bin/sh", "-c", "X=1 sh"])
        );
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn it_runs_and_says_how_it_ended() {
        let (_keep, stop) = oneshot::channel();
        let mut out = Vec::new();
        let end = stream(
            &words(&[
                "/bin/sh",
                "-c",
                "read x; echo \"got $x\"; echo oops >&2; exit 3",
            ]),
            b"it\n",
            |b| out.extend_from_slice(b),
            stop,
        )
        .await;
        assert_eq!(end, Ok(Exit::Ended(Some(3))));
        let out = String::from_utf8_lossy(&out);
        assert!(out.contains("got it") && out.contains("oops"), "{out}");
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn ssh_agent_is_left_out() {
        // Where tests run with an agent (a person's own machine): it is
        // there, and the command does not get it.
        if std::env::var_os("SSH_AUTH_SOCK").is_none() {
            return;
        }
        let (_keep, stop) = oneshot::channel();
        let mut out = Vec::new();
        let end = stream(
            &words(&["/bin/sh", "-c", "echo \"[${SSH_AUTH_SOCK:-none}]\""]),
            b"",
            |b| out.extend_from_slice(b),
            stop,
        )
        .await;
        assert_eq!(end, Ok(Exit::Ended(Some(0))));
        assert_eq!(String::from_utf8_lossy(&out).trim(), "[none]");
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn stopping_it_stops_what_it_started() {
        let (asked, stop) = oneshot::channel();
        let started = std::time::Instant::now();
        let run = tokio::spawn(async move {
            let mut out = Vec::new();
            let end = stream(
                &words(&["/bin/sh", "-c", "sleep 30 & sleep 30; echo late"]),
                b"",
                |b| out.extend_from_slice(b),
                stop,
            )
            .await;
            (end, out)
        });
        tokio::time::sleep(Duration::from_millis(300)).await;
        asked.send(()).expect("running");
        let (end, out) = run.await.expect("ended");
        assert!(matches!(end, Ok(Exit::Ended(_))), "{end:?}");
        assert!(out.is_empty(), "{}", String::from_utf8_lossy(&out));
        // TERM ends both sleeps: the group, at once, not after KILL.
        assert!(
            started.elapsed() < Duration::from_secs(3),
            "{:?}",
            started.elapsed()
        );
    }

    #[cfg(unix)]
    #[tokio::test]
    async fn what_it_leaves_running_is_not_waited_for() {
        let (_keep, stop) = oneshot::channel();
        let started = std::time::Instant::now();
        let end = stream(
            &words(&["/bin/sh", "-c", "sleep 30 & echo done"]),
            b"",
            |_| {},
            stop,
        )
        .await;
        assert_eq!(end, Ok(Exit::Ended(Some(0))));
        assert!(
            started.elapsed() < Duration::from_secs(5),
            "{:?}",
            started.elapsed()
        );
    }

    /// A hub giving this computer to one client, in `mode`.
    fn hub(mode: shellwing_config::AiMode) -> std::sync::Arc<crate::ai::Hub> {
        use shellwing_config::{AiGrant, AiHow, AiState};
        struct Nothing;
        impl shellwing_ssh::Secrets for Nothing {
            fn password(&self, _: &str) -> Option<String> {
                None
            }
            fn passphrase(&self, _: &str) -> Option<String> {
                None
            }
            fn learned(&self, _: shellwing_ssh::Learned) {}
        }
        let (tx, _rx) = async_channel::unbounded();
        let hub = crate::ai::Hub::new(
            tokio::runtime::Handle::current(),
            std::sync::Arc::new(Nothing),
            &shellwing_config::Ssh::default(),
            None,
            tx,
        );
        hub.set_state(AiState {
            clients: vec![client()],
            grants: vec![AiGrant {
                client: "c1".into(),
                host: SPEC.into(),
                how: AiHow::Background,
                mode,
                until: None,
                session: false,
                run: true,
                read: true,
                write: true,
                notes_read: false,
                notes_add: false,
                snippets: false,
                paused: false,
            }],
            ..Default::default()
        });
        hub.set_hosts(
            [(
                SPEC.to_string(),
                crate::ai::Host {
                    name: NAME.into(),
                    detail: String::new(),
                    group: None,
                    target: Err("this computer".into()),
                    shell: Some(if cfg!(windows) {
                        words(&["cmd.exe"])
                    } else {
                        words(&["/bin/sh"])
                    }),
                },
            )]
            .into_iter()
            .collect(),
        );
        hub
    }

    fn client() -> shellwing_config::AiClient {
        shellwing_config::AiClient {
            id: "c1".into(),
            kind: "stdio".into(),
            name: "Some agent".into(),
            token_sha256: String::new(),
            added_at: 0,
            paused: false,
            folders: vec![],
            http_port: None,
            last_seen: None,
        }
    }

    /// Given as a host is, this computer runs an agent's command in its
    /// shell: what it printed, and how it ended, as a host's.
    #[cfg(unix)]
    #[tokio::test]
    async fn an_agent_runs_a_command_here() {
        let hub = hub(shellwing_config::AiMode::Free);
        let job = hub
            .run(
                &client(),
                NAME,
                "echo \"from $(basename \"$PWD\")\"; exit 4",
            )
            .expect("ran");
        let said = job.wait(Duration::from_secs(10), true).await;
        assert_eq!(said.end, Some(crate::ai::End::Exited(Some(4))));
        let home = dirs::home_dir().expect("a home");
        let name = home
            .file_name()
            .expect("named")
            .to_string_lossy()
            .to_string();
        assert_eq!(
            said.new.trim(),
            format!("from {name}"),
            "in the home folder"
        );

        // Stopped, it ends at once, by TERM.
        let job = hub.run(&client(), NAME, "sleep 30").expect("ran");
        tokio::time::sleep(Duration::from_millis(300)).await;
        hub.stop_job(&job);
        let said = job.wait(Duration::from_secs(10), true).await;
        assert_eq!(said.end, Some(crate::ai::End::Stopped));

        // Files as a host's: written, read back, listed.
        let dir = std::env::temp_dir().join(format!("shellwing-here-{}", std::process::id()));
        let file = dir.join("in").join("note.txt");
        let job = hub
            .file(
                &client(),
                NAME,
                crate::ai::FileOp::Write {
                    path: file.display().to_string(),
                    bytes: b"hello here".to_vec(),
                    how: shellwing_ssh::WriteHow::Create,
                },
            )
            .expect("written");
        let said = job.wait(Duration::from_secs(10), true).await;
        assert_eq!(
            said.end,
            Some(crate::ai::End::Exited(Some(0))),
            "{}",
            said.new
        );
        assert!(said.new.starts_with("Made 10 B at "), "{}", said.new);
        let job = hub
            .file(
                &client(),
                NAME,
                crate::ai::FileOp::Read {
                    path: file.display().to_string(),
                    offset: 0,
                    length: 100,
                },
            )
            .expect("read");
        let said = job.wait(Duration::from_secs(10), true).await;
        assert!(said.new.ends_with("hello here"), "{}", said.new);
        // Copies stay refused: it is this computer either way.
        let refused = hub.copy(
            &client(),
            NAME,
            crate::ai::transfers::Copy {
                way: crate::ai::transfers::Way::Up,
                local: "x".into(),
                remote: "y".into(),
                how: shellwing_ssh::WriteHow::Create,
            },
        );
        assert!(
            refused.as_ref().is_err_and(|e| e.contains("this computer")),
            "{:?}",
            refused.map(|j| j.id.clone())
        );
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// Where risky ones wait, writing in shellwing's own folder is risky
    /// here, whatever the list says.
    #[cfg(unix)]
    #[tokio::test]
    async fn writing_in_shellwings_folder_waits_here() {
        let hub = hub(shellwing_config::AiMode::Risky);
        let line = protected().into_iter().next().expect("a folder");
        let dir = line.trim_start_matches("> ");
        let job = hub
            .run(&client(), NAME, &format!("echo {{}} > {dir}state/ai.json"))
            .expect("asked");
        let said = job.wait(Duration::from_millis(100), true).await;
        assert!(said.waiting, "it waits");
        assert!(
            job.activity()
                .waiting
                .as_deref()
                .is_some_and(|w| w.starts_with(&line)),
            "{:?}",
            job.activity().waiting
        );
        hub.stop_job(&job);
        let job = hub
            .run(&client(), NAME, "echo hi > /tmp/x-shellwing-test")
            .expect("ran");
        let said = job.wait(Duration::from_secs(10), true).await;
        assert!(
            !said.waiting && said.end.is_some(),
            "a write elsewhere runs"
        );
        let _ = std::fs::remove_file("/tmp/x-shellwing-test");
    }

    /// cmd runs a command as `cmd /D /S /C`, and says its exit status.
    #[cfg(windows)]
    #[tokio::test]
    async fn cmd_runs_it_here() {
        let (_keep, stop) = oneshot::channel();
        let mut out = Vec::new();
        let end = stream(
            &argv(
                &words(&["cmd.exe"]),
                "echo from cmd& echo oops 1>&2& exit /b 3",
                false,
            ),
            b"",
            |b| out.extend_from_slice(b),
            stop,
        )
        .await;
        assert_eq!(end, Ok(Exit::Ended(Some(3))));
        let out = String::from_utf8_lossy(&out);
        assert!(out.contains("from cmd") && out.contains("oops"), "{out}");
    }

    /// PowerShell runs it as `-Command`, in the home folder, without
    /// ssh-agent's socket.
    #[cfg(windows)]
    #[tokio::test]
    async fn powershell_runs_it_here() {
        let (_keep, stop) = oneshot::channel();
        let mut out = Vec::new();
        let end = stream(
            &argv(
                &words(&["powershell.exe", "-NoLogo"]),
                "Write-Output \"at $PWD\"; Write-Output \"[$env:SSH_AUTH_SOCK]\"; exit 4",
                false,
            ),
            b"",
            |b| out.extend_from_slice(b),
            stop,
        )
        .await;
        assert_eq!(end, Ok(Exit::Ended(Some(4))));
        let out = String::from_utf8_lossy(&out);
        let home = dirs::home_dir().expect("a home");
        assert!(out.contains(&format!("at {}", home.display())), "{out}");
        assert!(out.contains("[]"), "{out}");
    }

    /// Stopped, what it runs ends, and what that started: the tree.
    #[cfg(windows)]
    #[tokio::test]
    async fn stopping_it_ends_its_tree_here() {
        let (asked, stop) = oneshot::channel();
        let started = std::time::Instant::now();
        let run = tokio::spawn(async move {
            stream(
                &argv(
                    &words(&["cmd.exe"]),
                    "ping -n 60 127.0.0.1 >nul & echo late",
                    false,
                ),
                b"",
                |_| {},
                stop,
            )
            .await
        });
        tokio::time::sleep(Duration::from_millis(1500)).await;
        asked.send(()).expect("running");
        let end = run.await.expect("ended");
        assert!(matches!(end, Ok(Exit::Ended(_))), "{end:?}");
        assert!(
            started.elapsed() < Duration::from_secs(10),
            "{:?}",
            started.elapsed()
        );
        // No ping left from it.
        let left = std::process::Command::new("tasklist")
            .args(["/FI", "IMAGENAME eq PING.EXE", "/NH"])
            .output()
            .expect("tasklist");
        let left = String::from_utf8_lossy(&left.stdout).to_lowercase();
        assert!(!left.contains("ping.exe"), "{left}");
    }

    /// A hub here, on Windows: cmd runs what an agent runs, in the home
    /// folder; writing in shellwing's folder waits, spelled as cmd does.
    #[cfg(windows)]
    #[tokio::test]
    async fn an_agent_runs_a_command_here_on_windows() {
        let hub = hub(shellwing_config::AiMode::Risky);
        let job = hub.run(&client(), NAME, "cd& exit /b 4").expect("ran");
        let said = job.wait(Duration::from_secs(20), true).await;
        assert_eq!(
            said.end,
            Some(crate::ai::End::Exited(Some(4))),
            "{}",
            said.new
        );
        let home = dirs::home_dir().expect("a home");
        assert_eq!(said.new.trim(), home.display().to_string());

        let job = hub
            .run(
                &client(),
                NAME,
                "echo x > %APPDATA%\\shellwing\\no-such-folder\\x",
            )
            .expect("asked");
        let said = job.wait(Duration::from_millis(300), true).await;
        assert!(said.waiting, "{:?}", job.activity());
        hub.stop_job(&job);
        let job = hub
            .run(
                &client(),
                NAME,
                "echo x > C:\\Users\\Public\\no-such-folder\\x",
            )
            .expect("ran");
        let said = job.wait(Duration::from_secs(20), true).await;
        assert!(
            !said.waiting && said.end.is_some(),
            "a write elsewhere runs"
        );
    }
}
