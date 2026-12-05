package com.hivepaas.shellwing

import android.content.Context
import android.content.Intent
import android.net.Uri
import androidx.browser.customtabs.CustomTabsIntent
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue

/**
 * Signing in to Microsoft (OneDrive), Dropbox or a shellwing server in a
 * Custom Tab, which comes back to the app's own scheme
 * (`com.hivepaas.shellwing://auth`, a redirect registered with Microsoft and
 * Dropbox; `com.hivepaas.shellwing://server`, which servers take besides a
 * loopback port; docs/design/sync.md). MainActivity is singleTask,
 * so coming back closes the tab and hands the address to [cameBack]. The
 * core checks it is its own sign-in's (its state), exchanges the code and
 * keeps the refresh token, as on the desktop: no Google Play services,
 * nothing of the app's own to keep here.
 */
object SignInTab {
    private const val SCHEME = "com.hivepaas.shellwing"
    /** Microsoft's and Dropbox's redirect, then a shellwing server's. */
    private val HOSTS = setOf("auth", "server")

    /** Where the tab came back to, for the screen that opened it. */
    var cameBack by mutableStateOf<String?>(null)

    /** Opens `url` in a tab: the address it comes back to is in [cameBack]. */
    fun open(context: Context, url: String) {
        cameBack = null
        CustomTabsIntent.Builder().build().launchUrl(context, Uri.parse(url))
    }

    /** Takes `intent` if it is the tab coming back. */
    fun take(intent: Intent?): Boolean {
        val data = intent?.data ?: return false
        if (intent.action != Intent.ACTION_VIEW || data.scheme != SCHEME || data.host !in HOSTS) return false
        cameBack = data.toString()
        return true
    }
}
