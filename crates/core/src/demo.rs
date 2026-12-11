//! Demo data for screenshots, in debug builds only (docs/releasing.md,
//! Screenshots): a `demo.toml` in the config directory, beside `vault.db`, is
//! put into the vault once it opens, then renamed `demo.toml.done`, so it is
//! put in once. The app makes its vault and keeps its key as on any first
//! start; nothing outside it needs the keychain. Release builds never look.
//!
//! ```toml
//! [[key]]
//! name = "deploy"
//! public = "ssh-ed25519 AAAA… demo"
//! private = """-----BEGIN OPENSSH PRIVATE KEY-----
//! …
//! -----END OPENSSH PRIVATE KEY-----"""
//!
//! [[snippet]]
//! name = "Tail nginx"
//! command = "tail -f /var/log/nginx/access.log"
//! category = "Logs"          # optional
//! scope = "group:Production" # optional: every host
//! enter = true               # optional, default true
//!
//! [[note]]
//! title = "web-01 runbook"
//! category = "Runbooks"      # optional
//! markdown = true            # optional, default true
//! hosts = ["web-01"]         # optional
//! text = """# web-01 …"""
//! ```
//!
//! A snippet or note whose name is in the vault already is left alone; a key
//! is kept by its public half, so the same one is never kept twice.

use std::path::Path;

use serde::Deserialize;
use shellwing_vault::{Note, NoteFormat, Snippet, Vault};

/// The file's name in the config directory.
pub const FILE: &str = "demo.toml";

#[derive(Debug, Default, Deserialize)]
#[serde(default)]
struct Demo {
    key: Vec<Key>,
    snippet: Vec<DemoSnippet>,
    note: Vec<DemoNote>,
}

#[derive(Debug, Deserialize)]
struct Key {
    name: String,
    public: String,
    private: String,
}

#[derive(Debug, Deserialize)]
struct DemoSnippet {
    name: String,
    command: String,
    #[serde(default)]
    category: String,
    #[serde(default)]
    scope: String,
    #[serde(default = "yes")]
    enter: bool,
}

#[derive(Debug, Deserialize)]
struct DemoNote {
    title: String,
    text: String,
    #[serde(default)]
    category: String,
    #[serde(default = "yes")]
    markdown: bool,
    #[serde(default)]
    hosts: Vec<String>,
}

fn yes() -> bool {
    true
}

/// Puts `dir`'s `demo.toml` into `vault`, if there is one, and renames it
/// `demo.toml.done`. What goes wrong is printed, not returned: a demo must
/// not stop the app.
pub fn put_in_once(dir: &Path, vault: &Vault) {
    let file = dir.join(FILE);
    let Ok(text) = std::fs::read_to_string(&file) else {
        return;
    };
    match put_in(&text, vault) {
        Ok(n) => eprintln!("demo: {n} things put in the vault from {}", file.display()),
        Err(why) => eprintln!("demo: {} not put in: {why}", file.display()),
    }
    let _ = std::fs::rename(&file, dir.join(format!("{FILE}.done")));
}

/// Puts what `text` holds into `vault`; how many things went in.
fn put_in(text: &str, vault: &Vault) -> Result<usize, String> {
    let demo: Demo = toml::from_str(text).map_err(|e| e.to_string())?;
    let mut n = 0;
    for k in &demo.key {
        vault
            .add_ssh_key(&k.name, k.public.trim(), &k.private)
            .map_err(|e| format!("key {}: {e}", k.name))?;
        n += 1;
    }
    let snippets = vault.snippets().map_err(|e| e.to_string())?;
    for s in demo.snippet {
        if snippets.iter().any(|have| have.name == s.name) {
            continue;
        }
        vault
            .save_snippet(&Snippet {
                id: String::new(),
                name: s.name.clone(),
                command: s.command,
                scope: s.scope,
                enter: s.enter,
                category: s.category,
                needs: Vec::new(),
                origin: String::new(),
            })
            .map_err(|e| format!("snippet {}: {e}", s.name))?;
        n += 1;
    }
    let notes = vault.notes().map_err(|e| e.to_string())?;
    for d in demo.note {
        if notes.iter().any(|have| have.title == d.title) {
            continue;
        }
        let note = Note {
            id: String::new(),
            title: d.title.clone(),
            category: d.category,
            format: if d.markdown {
                NoteFormat::Markdown
            } else {
                NoteFormat::Plain
            },
            hosts: d.hosts,
            sensitive: false,
            shown_to_ai: false,
            changed: String::new(),
            size: d.text.len(),
        };
        vault
            .save_note(&note, Some(&d.text))
            .map_err(|e| format!("note {}: {e}", d.title))?;
        n += 1;
    }
    Ok(n)
}

#[cfg(test)]
mod tests {
    use super::*;
    use shellwing_vault::MemoryKeys;

    #[test]
    fn the_file_is_read_with_its_defaults() {
        let demo: Demo = toml::from_str(
            r##"
            [[snippet]]
            name = "Disk"
            command = "df -h"

            [[note]]
            title = "Runbook"
            text = "# Runbook"
            hosts = ["web-01"]
            "##,
        )
        .expect("in the test");
        assert!(demo.key.is_empty());
        assert!(demo.snippet[0].enter);
        assert_eq!(demo.snippet[0].scope, "");
        assert!(demo.note[0].markdown);
        assert_eq!(demo.note[0].hosts, ["web-01"]);
    }

    #[test]
    fn it_goes_into_the_vault_once() {
        let dir = std::env::temp_dir().join(format!("shellwing-demo-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).expect("in the test");
        let vault =
            Vault::open(&dir.join("vault.db"), &MemoryKeys::default()).expect("in the test");
        std::fs::write(
            dir.as_path().join(FILE),
            r##"
            [[snippet]]
            name = "Disk"
            command = "df -h"
            category = "System"

            [[note]]
            title = "Runbook"
            text = "# Runbook"
            hosts = ["web-01"]
            "##,
        )
        .expect("in the test");
        put_in_once(dir.as_path(), &vault);
        assert!(!dir.as_path().join(FILE).exists());
        assert!(dir.as_path().join("demo.toml.done").exists());
        let snippets = vault.snippets().expect("in the test");
        assert_eq!(snippets.len(), 1);
        assert_eq!(snippets[0].category, "System");
        let notes = vault.notes().expect("in the test");
        assert_eq!(notes[0].format, NoteFormat::Markdown);
        assert_eq!(
            vault
                .note_text(&notes[0].id)
                .expect("read")
                .expect("the note")
                .as_str(),
            "# Runbook"
        );

        // Again, as a second start would: nothing is doubled.
        std::fs::rename(
            dir.as_path().join("demo.toml.done"),
            dir.as_path().join(FILE),
        )
        .expect("in the test");
        put_in_once(dir.as_path(), &vault);
        assert_eq!(vault.snippets().expect("in the test").len(), 1);
        assert_eq!(vault.notes().expect("in the test").len(), 1);
        drop(vault);
        let _ = std::fs::remove_dir_all(&dir);
    }
}
