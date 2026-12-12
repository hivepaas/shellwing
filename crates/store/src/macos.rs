//! The Swift library's C functions (swift/Sources/ShellwingStore/Store.swift):
//! each takes the product's id (for held, restore and watch, ids separated by
//! commas), a context and a function it calls with the context and its answer,
//! once, on a thread of its own; `shellwing_store_watch` calls it again and
//! again. Taken from packwing's.
#![allow(unsafe_code)]

use std::ffi::{CStr, CString, c_char, c_void};

use futures_channel::oneshot;

use crate::{Bought, Held};

type Done = extern "C" fn(*mut c_void, i32, *const c_char);

unsafe extern "C" {
    fn shellwing_store_held(id: *const c_char, context: *mut c_void, done: Done);
    fn shellwing_store_signed(id: *const c_char, context: *mut c_void, done: Done);
    fn shellwing_store_price(id: *const c_char, context: *mut c_void, done: Done);
    fn shellwing_store_buy(id: *const c_char, context: *mut c_void, done: Done);
    fn shellwing_store_restore(id: *const c_char, context: *mut c_void, done: Done);
    fn shellwing_store_watch(id: *const c_char, context: *mut c_void, done: Done);
    fn shellwing_store_request_review();
}

/// The Swift code's statuses.
const NO: i32 = 0;
const YES: i32 = 1;
const PENDING: i32 = 2;
const CANCELLED: i32 = 3;

type Answer = (i32, Option<String>);

/// The text Swift passes, copied: it lasts for the call alone.
fn text_of(text: *const c_char) -> Option<String> {
    // SAFETY: Swift passes null or a C string that lasts for the call.
    (!text.is_null()).then(|| {
        unsafe { CStr::from_ptr(text) }
            .to_string_lossy()
            .into_owned()
    })
}

extern "C" fn answered(context: *mut c_void, status: i32, text: *const c_char) {
    // SAFETY: the context is the Box `ask` leaked, and Swift calls this once with it.
    let answer = unsafe { Box::from_raw(context.cast::<oneshot::Sender<Answer>>()) };
    let _ = answer.send((status, text_of(text)));
}

/// Calls `f` with `id`, and waits for its answer.
async fn ask(
    f: unsafe extern "C" fn(*const c_char, *mut c_void, Done),
    id: &str,
) -> Result<Answer, String> {
    let id = CString::new(id).map_err(|e| e.to_string())?;
    let (answer, answered_rx) = oneshot::channel::<Answer>();
    let context = Box::into_raw(Box::new(answer)).cast::<c_void>();
    // SAFETY: the id lasts for the call (Swift copies it); `answered` takes the
    // context back, once.
    unsafe { f(id.as_ptr(), context, answered) };
    answered_rx
        .await
        .map_err(|_| "the App Store did not answer".to_owned())
}

fn failed((status, text): Answer) -> String {
    text.unwrap_or_else(|| format!("the App Store answered {status}"))
}

/// What the App Store said the person holds.
fn held_of(answer: Answer) -> Result<Option<Held>, String> {
    match answer {
        (YES, Some(text)) => Ok(Held::parse(&text)),
        (NO, _) => Ok(None),
        other => Err(failed(other)),
    }
}

pub async fn held(ids: &str) -> Result<Option<Held>, String> {
    held_of(ask(shellwing_store_held, ids).await?)
}

pub async fn signed(ids: &str) -> Result<Option<String>, String> {
    match ask(shellwing_store_signed, ids).await? {
        (YES, Some(jws)) => Ok(Some(jws)),
        (NO, _) => Ok(None),
        other => Err(failed(other)),
    }
}

pub async fn price(id: &str) -> Result<Option<String>, String> {
    match ask(shellwing_store_price, id).await? {
        (YES, Some(price)) => Ok(Some(price)),
        (NO, _) => Ok(None),
        other => Err(failed(other)),
    }
}

pub async fn buy(id: &str) -> Result<Bought, String> {
    match ask(shellwing_store_buy, id).await? {
        (YES, _) => Ok(Bought::Yes),
        (PENDING, _) => Ok(Bought::Pending),
        (CANCELLED, _) => Ok(Bought::Cancelled),
        (NO, _) => Err("the App Store has no such product".to_owned()),
        other => Err(failed(other)),
    }
}

pub async fn restore(ids: &str) -> Result<Option<Held>, String> {
    held_of(ask(shellwing_store_restore, ids).await?)
}

type Changed = Box<dyn Fn(Option<Held>) + Send + Sync>;

extern "C" fn changed(context: *mut c_void, status: i32, text: *const c_char) {
    // SAFETY: the context is the Box `watch` leaked, which is never freed.
    let changed = unsafe { &*context.cast::<Changed>() };
    let held = text_of(text).filter(|_| status == YES);
    changed(held.as_deref().and_then(Held::parse));
}

pub fn watch(ids: &str, f: impl Fn(Option<Held>) + Send + Sync + 'static) {
    let Ok(ids) = CString::new(ids) else {
        return;
    };
    let f: Changed = Box::new(f);
    // Kept for as long as shellwing runs, as Swift keeps calling it.
    let context = Box::into_raw(Box::new(f)).cast::<c_void>();
    // SAFETY: the ids last for the call (Swift copies them); the context is
    // never freed.
    unsafe { shellwing_store_watch(ids.as_ptr(), context, changed) };
}

pub fn request_review() {
    // SAFETY: it takes nothing, and only queues the prompt on the main thread.
    unsafe { shellwing_store_request_review() };
}
