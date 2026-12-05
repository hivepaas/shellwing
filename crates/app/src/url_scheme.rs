//! The address iCloud's sign-in comes back to,
//! `cloudkit-icloud.com.hivepaas.shellwing://…`, opens this app: the
//! browser starts `shellwing <address>`, which hands it to the open one
//! (one app per config). Registered for the person when they sign in, so it
//! points at the binary they run, however it was installed.

use std::io;
#[cfg(any(target_os = "linux", target_os = "freebsd"))]
use std::path::Path;
#[cfg(any(target_os = "linux", target_os = "windows", target_os = "freebsd"))]
use std::path::PathBuf;

#[cfg(any(target_os = "linux", target_os = "windows", target_os = "freebsd"))]
use shellwing_remote::icloud::web::SCHEME;

/// The binary to start: an AppImage's own file, not where it is mounted.
#[cfg(any(target_os = "linux", target_os = "windows", target_os = "freebsd"))]
fn this_binary() -> io::Result<PathBuf> {
    if let Some(image) = std::env::var_os("APPIMAGE").filter(|a| !a.is_empty()) {
        return Ok(PathBuf::from(image));
    }
    std::env::current_exe()
}

/// The handler's file name, beside the launchers.
#[cfg(any(target_os = "linux", target_os = "freebsd"))]
const DESKTOP_FILE: &str = "shellwing-icloud-sign-in.desktop";

/// An argument of the Exec key: in double quotes, `"`, `` ` ``, `$` and
/// `\` escaped, `%` (a field code) doubled; then the desktop file's own
/// escape for a backslash.
#[cfg(any(target_os = "linux", target_os = "freebsd"))]
fn exec_argument(arg: &str) -> String {
    let mut quoted = String::from('"');
    for c in arg.chars() {
        match c {
            '"' | '`' | '$' | '\\' => {
                quoted.push('\\');
                quoted.push(c);
            }
            '%' => quoted.push_str("%%"),
            c => quoted.push(c),
        }
    }
    quoted.push('"');
    quoted.replace('\\', "\\\\")
}

/// A `.desktop` file that opens [`SCHEME`] with `binary`, hidden from the
/// launcher. `config`: the directory `$SHELLWING_CONFIG_DIR` chose, which
/// the address must be handed to the app on, as `shellwing mcp` is told.
#[cfg(any(target_os = "linux", target_os = "freebsd"))]
fn desktop_entry(binary: &Path, config: Option<&Path>) -> String {
    let mut exec = String::new();
    if let Some(dir) = config {
        exec.push_str("env ");
        exec.push_str(&exec_argument(&format!(
            "SHELLWING_CONFIG_DIR={}",
            dir.to_string_lossy()
        )));
        exec.push(' ');
    }
    exec.push_str(&exec_argument(&binary.to_string_lossy()));
    format!(
        "[Desktop Entry]\nType=Application\nName=shellwing\nComment=Signs shellwing in to iCloud\nExec={exec} %u\nTerminal=false\nNoDisplay=true\nMimeType=x-scheme-handler/{SCHEME};\n"
    )
}

/// Registers [`SCHEME`]: a hidden `.desktop` file, made the scheme's
/// handler.
#[cfg(any(target_os = "linux", target_os = "freebsd"))]
pub fn register() -> io::Result<()> {
    use std::process::{Command, Stdio};
    let data = std::env::var_os("XDG_DATA_HOME")
        .filter(|d| !d.is_empty())
        .map(PathBuf::from)
        .or_else(|| std::env::home_dir().map(|h| h.join(".local/share")))
        .ok_or_else(|| io::Error::other("no home folder"))?;
    let dir = data.join("applications");
    std::fs::create_dir_all(&dir)?;
    let config = shellwing_config::Store::chosen_dir();
    std::fs::write(
        dir.join(DESKTOP_FILE),
        desktop_entry(&this_binary()?, config.as_deref()),
    )?;
    let quiet = |c: &mut Command| {
        c.stdin(Stdio::null())
            .stdout(Stdio::null())
            .stderr(Stdio::null())
            .status()
    };
    // Not everywhere: the desktop finds the file by itself then.
    let _ = quiet(Command::new("update-desktop-database").arg(&dir));
    let made = quiet(Command::new("xdg-mime").args([
        "default",
        DESKTOP_FILE,
        &format!("x-scheme-handler/{SCHEME}"),
    ]))?;
    if made.success() {
        Ok(())
    } else {
        Err(io::Error::other(format!("xdg-mime: {made}")))
    }
}

/// Registers [`SCHEME`] for this user, under `HKCU\Software\Classes`. A
/// directory `$SHELLWING_CONFIG_DIR` chose is not carried (a command line
/// setting it goes through `cmd`, which the address's `&` would break):
/// the address reaches the app on the platform's directory, or is pasted.
#[cfg(target_os = "windows")]
pub fn register() -> io::Result<()> {
    use std::os::windows::process::CommandExt;
    use std::process::{Command, Stdio};
    // No console window flashing up for each.
    const CREATE_NO_WINDOW: u32 = 0x0800_0000;
    let binary = this_binary()?;
    let key = format!(r"HKCU\Software\Classes\{SCHEME}");
    let open = format!("\"{}\" \"%1\"", binary.display());
    // (key, value name, data); no name: the key's default value.
    let values = [
        (
            key.clone(),
            None,
            "URL:shellwing iCloud sign-in".to_string(),
        ),
        (key.clone(), Some("URL Protocol"), String::new()),
        (format!(r"{key}\shell\open\command"), None, open),
    ];
    for (key, name, data) in values {
        let mut c = Command::new("reg");
        c.arg("add").arg(&key);
        match name {
            Some(name) => c.arg("/v").arg(name),
            None => c.arg("/ve"),
        };
        let done = c
            .args(["/t", "REG_SZ", "/d"])
            .arg(&data)
            .arg("/f")
            .creation_flags(CREATE_NO_WINDOW)
            .stdin(Stdio::null())
            .stdout(Stdio::null())
            .stderr(Stdio::null())
            .status()?;
        if !done.success() {
            return Err(io::Error::other(format!("reg add {key}: {done}")));
        }
    }
    Ok(())
}

/// Elsewhere (a Mac reaches iCloud through its system) nothing answers the
/// scheme: the address is pasted.
#[cfg(not(any(target_os = "linux", target_os = "windows", target_os = "freebsd")))]
pub fn register() -> io::Result<()> {
    Err(io::Error::from(io::ErrorKind::Unsupported))
}

#[cfg(all(test, any(target_os = "linux", target_os = "freebsd")))]
mod tests {
    use super::*;

    #[test]
    fn the_handler_starts_this_binary_with_the_address() {
        let entry = desktop_entry(Path::new("/opt/shell wing/100%/shellwing"), None);
        assert!(
            entry.contains("Exec=\"/opt/shell wing/100%%/shellwing\" %u\n"),
            "{entry}"
        );
        assert!(
            entry.contains("MimeType=x-scheme-handler/cloudkit-icloud.com.hivepaas.shellwing;\n")
        );
        assert!(entry.contains("NoDisplay=true\n"));
        let odd = desktop_entry(Path::new("/a\"b$c"), None);
        assert!(odd.contains("Exec=\"/a\\\\\"b\\\\$c\" %u"), "{odd}");
        // Handed to the app on the directory chosen.
        let chosen = desktop_entry(Path::new("/bin/shellwing"), Some(Path::new("/tmp/two")));
        assert!(
            chosen.contains("Exec=env \"SHELLWING_CONFIG_DIR=/tmp/two\" \"/bin/shellwing\" %u\n"),
            "{chosen}"
        );
    }
}
