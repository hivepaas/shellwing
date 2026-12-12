//! What a shellwing window shows, without the window: sessions and their
//! terminals, the prompts they ask through, saved secrets and host targets.
//! The desktop app draws it with GPUI; other front ends can use it as is.

pub mod ai;
pub mod as_admin;
pub mod bench;
pub mod certs;
pub mod collections;
pub mod command;
#[cfg(debug_assertions)]
pub mod demo;
pub mod environment;
pub mod envs;
pub mod host_icons;
pub mod images;
pub mod library;
pub mod license;
pub mod local;
pub mod logs;
pub mod placing;
pub mod review;
pub mod run;
pub mod secrets;
pub mod session;
pub mod snippets;
pub mod sync;
pub mod systems;
pub mod target;
pub mod writer;

pub use writer::Writer;
