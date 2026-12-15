//! End-to-end tests of sudo's password against the sudo distributions ship,
//! which `scripts/e2e_sudo.sh` starts in Docker and describes in the
//! environment: containers of several distributions, sudo or sudo-rs in
//! each, and the users `tester` and `refused` with the run's password: the
//! wrong passwords go to `refused`, which pam_faillock may lock out. Each test sends every
//! container what a host is sent ([`run::invocation`]), run by `sh -c` as the
//! login shell runs it, and says which containers did not do as it expects.
//! Without the script's environment, each test says it was skipped.

use std::io::Write;
use std::process::{Command, Stdio};

use shellwing_core::run::{
    self, Interpreter, sudo_got_no_password, sudo_lacks_askpass, sudo_refused_password,
    sudo_wanted_password,
};

/// The containers the script started, and the password of their user.
struct Lab {
    /// (label, container): those whose sudo takes the askpass.
    targets: Vec<(String, String)>,
    /// Those whose sudo takes no askpass (an old sudo-rs).
    no_askpass: Vec<(String, String)>,
    password: String,
}

impl Lab {
    fn get() -> Option<Lab> {
        let targets = std::env::var("SHELLWING_E2E_SUDO_TARGETS").ok()?;
        let password = std::env::var("SHELLWING_E2E_SUDO_PASSWORD").ok()?;
        let no: Vec<String> = std::env::var("SHELLWING_E2E_SUDO_NO_ASKPASS")
            .unwrap_or_default()
            .split(',')
            .filter(|l| !l.is_empty())
            .map(str::to_string)
            .collect();
        let (no_askpass, targets) = targets
            .split(',')
            .filter_map(|t| t.split_once('='))
            .map(|(l, c)| (l.to_string(), c.to_string()))
            .partition(|(l, _)| no.contains(l));
        Some(Lab {
            targets,
            no_askpass,
            password,
        })
    }
}

/// What a container's run said: its exit status, stdout, stderr.
struct Said {
    code: Option<i32>,
    out: String,
    err: String,
}

/// Runs `script` as tester in `container`, as a host runs it: the command
/// [`run::invocation`] makes, by `sh -c`, with its input.
fn on(container: &str, script: &str, sudo: Option<&str>) -> Said {
    on_as("tester", container, script, sudo)
}

/// As [`on`], as `user`.
fn on_as(user: &str, container: &str, script: &str, sudo: Option<&str>) -> Said {
    let (command, input) = run::invocation(script, &Interpreter::sh(), sudo);
    let home = format!("/home/{user}");
    let mut child = Command::new("docker")
        .args(["exec", "-i", "-u", user, "-w", &home, container])
        .args(["sh", "-c", &command])
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .expect("docker");
    child
        .stdin
        .take()
        .expect("stdin")
        .write_all(&input)
        .expect("input");
    let out = child.wait_with_output().expect("ran");
    Said {
        code: out.status.code(),
        out: String::from_utf8_lossy(&out.stdout).into_owned(),
        err: String::from_utf8_lossy(&out.stderr).into_owned(),
    }
}

/// Runs `check` on every container whose sudo takes the askpass, at once,
/// and fails naming those it failed on.
fn each(name: &str, check: impl Fn(&Lab, &str) -> Result<(), String> + Sync) {
    each_of(name, |lab| &lab.targets, check)
}

/// As [`each`], on the containers `which` picks.
fn each_of(
    name: &str,
    which: impl Fn(&Lab) -> &Vec<(String, String)>,
    check: impl Fn(&Lab, &str) -> Result<(), String> + Sync,
) {
    let Some(lab) = Lab::get() else {
        eprintln!("skipped {name}: run scripts/e2e_sudo.sh");
        return;
    };
    assert!(!which(&lab).is_empty(), "{name}: no containers for it");
    let failed: Vec<String> = std::thread::scope(|scope| {
        let runs: Vec<_> = which(&lab)
            .iter()
            .map(|(label, c)| (label, scope.spawn(|| check(&lab, c))))
            .collect();
        runs.into_iter()
            .filter_map(|(label, run)| match run.join() {
                Ok(Ok(())) => None,
                Ok(Err(why)) => Some(format!("{label}: {why}")),
                Err(_) => Some(format!("{label}: panicked")),
            })
            .collect()
    });
    assert!(failed.is_empty(), "{name}:\n{}", failed.join("\n"));
}

/// Forgets what sudo remembers, so it asks its askpass again.
const FORGET: &str = "command sudo -k 2>/dev/null\n";

#[test]
fn sudo_gets_the_password() {
    each("sudo_gets_the_password", |lab, c| {
        let s = on(c, &format!("{FORGET}sudo id -u"), Some(&lab.password));
        match (s.code, s.out.trim()) {
            (Some(0), "0") => Ok(()),
            _ => Err(format!("{:?} {:?} {}", s.code, s.out, s.err.trim())),
        }
    });
}

#[test]
fn what_is_piped_to_sudo_reaches_its_command() {
    each("what_is_piped_to_sudo_reaches_its_command", |lab, c| {
        let s = on(
            c,
            &format!("{FORGET}printf 'one\\ntwo\\n' | sudo cat"),
            Some(&lab.password),
        );
        match (s.code, s.out.as_str()) {
            (Some(0), "one\ntwo\n") => Ok(()),
            _ => Err(format!("{:?} {:?} {}", s.code, s.out, s.err.trim())),
        }
    });
}

#[test]
fn the_password_is_nowhere_but_in_sudo() {
    each("the_password_is_nowhere_but_in_sudo", |lab, c| {
        let script = format!(
            "{FORGET}sudo true\n\
             echo \"env: [$SHELLWING_SUDO] [$SUDO_ASKPASS]\"\n\
             grep -l -F -e \"$__shellwing_sudo\" \"$__shellwing_askpass\" /tmp/* \"$HOME\"/.* 2>/dev/null || echo files: none"
        );
        let s = on(c, &script, Some(&lab.password));
        match (s.code, s.out.as_str()) {
            (Some(0), "env: [] []\nfiles: none\n") => Ok(()),
            _ => Err(format!("{:?} {:?} {}", s.code, s.out, s.err.trim())),
        }
    });
}

#[test]
fn the_askpass_is_gone_after_the_run() {
    each("the_askpass_is_gone_after_the_run", |lab, c| {
        // Its own askpass: other tests' runs on the container make theirs.
        let s = on(
            c,
            &format!("{FORGET}sudo true && echo \"$__shellwing_askpass\""),
            Some(&lab.password),
        );
        let askpass = s.out.trim();
        if s.code != Some(0) || !askpass.contains("/.shellwing-askpass.") {
            return Err(format!("{:?} {:?} {}", s.code, s.out, s.err.trim()));
        }
        let left = on(c, &format!("ls {askpass} 2>/dev/null || true"), None);
        match left.out.trim() {
            "" => Ok(()),
            l => Err(format!("left: {l}")),
        }
    });
}

#[test]
fn a_wrong_password_is_said_as_refused() {
    each("a_wrong_password_is_said_as_refused", |_, c| {
        let s = on_as(
            "refused",
            c,
            &format!("{FORGET}sudo true"),
            Some("not the password"),
        );
        if s.code != Some(0) && sudo_refused_password(&s.err) && !sudo_got_no_password(&s.err) {
            Ok(())
        } else {
            Err(format!("{:?} {}", s.code, s.err.trim()))
        }
    });
}

#[test]
fn without_the_password_sudo_is_said_to_want_it() {
    each("without_the_password_sudo_is_said_to_want_it", |_, c| {
        let s = on(c, &format!("{FORGET}sudo true"), None);
        if s.code != Some(0) && sudo_wanted_password(&s.err) {
            Ok(())
        } else {
            Err(format!("{:?} {}", s.code, s.err.trim()))
        }
    });
}

#[test]
fn a_sudo_without_an_askpass_is_said_as_such() {
    each_of(
        "a_sudo_without_an_askpass_is_said_as_such",
        |lab| &lab.no_askpass,
        |lab, c| {
            let s = on(c, "sudo id -u", Some(&lab.password));
            if s.code != Some(0)
                && sudo_lacks_askpass(&s.err)
                && !sudo_refused_password(&s.err)
                && !sudo_wanted_password(&s.err)
            {
                Ok(())
            } else {
                Err(format!("{:?} {:?} {}", s.code, s.out, s.err.trim()))
            }
        },
    );
}
