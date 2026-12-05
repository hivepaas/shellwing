//! What the Android app hands the core once, from the JVM, before anything
//! goes over HTTPS: its `Context`, through which rustls-platform-verifier
//! checks certificates with Android's own trust store (the sync's WebDAV and
//! S3). Without it the first HTTPS request would panic in the verifier.

use std::ffi::{CString, c_char, c_int};
use std::sync::Once;

use jni::EnvUnowned;
use jni::objects::{JClass, JObject};

/// `com.hivepaas.shellwing.Native.init(context)`, called by the app before
/// it makes its `Shellwing`. A second call is a no-op.
#[unsafe(no_mangle)]
pub extern "system" fn Java_com_hivepaas_shellwing_Native_init<'caller>(
    mut env: EnvUnowned<'caller>,
    _class: JClass<'caller>,
    context: JObject<'caller>,
) {
    log_panics();
    env.with_env(|env| rustls_platform_verifier::android::init_with_env(env, context))
        .resolve::<jni::errors::ThrowRuntimeExAndDefault>()
}

/// Rust's panics, in logcat. On Android stderr goes nowhere: a thread that
/// panicked (the sync's) just stopped, and nothing said why.
fn log_panics() {
    static ONCE: Once = Once::new();
    ONCE.call_once(|| {
        let default = std::panic::take_hook();
        std::panic::set_hook(Box::new(move |info| {
            let said = format!("{info}\n{}", std::backtrace::Backtrace::force_capture());
            if let Ok(text) = CString::new(said.replace('\0', " ")) {
                // SAFETY: both are NUL-terminated C strings that outlive the
                // call; liblog copies what it writes.
                unsafe {
                    __android_log_write(ANDROID_LOG_ERROR, c"shellwing".as_ptr(), text.as_ptr())
                };
            }
            default(info);
        }));
    });
}

/// `android_LogPriority`'s ERROR.
const ANDROID_LOG_ERROR: c_int = 6;

#[link(name = "log")]
unsafe extern "C" {
    fn __android_log_write(priority: c_int, tag: *const c_char, text: *const c_char) -> c_int;
}
