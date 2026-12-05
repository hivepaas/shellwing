package com.hivepaas.shellwing

import android.content.Context
import android.content.Intent
import android.net.Uri
import androidx.browser.customtabs.CustomTabsIntent
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.hivepaas.shellwing.core.MicrosoftSignIn

/**
 * OneDrive on Android (docs/design/sync.md, OneDrive): signing in to
 * Microsoft in a Custom Tab, which comes back to the app's own scheme
 * (`com.hivepaas.shellwing://auth`, a redirect of the app registration).
 * MainActivity is singleTask, so coming back closes the tab and hands the
 * address to [cameBack]. The core exchanges the code and keeps the refresh
 * token, as on the desktop: no Google Play services, nothing of the app's
 * own to keep here.
 */
object OneDrive {
    private const val SCHEME = "com.hivepaas.shellwing"
    private const val HOST = "auth"

    /** Where the tab came back to, for the screen that opened it. */
    var cameBack by mutableStateOf<String?>(null)

    /** Opens a sign-in in a tab: its address comes back in [cameBack]. */
    fun open(context: Context): MicrosoftSignIn {
        val signIn = MicrosoftSignIn()
        cameBack = null
        CustomTabsIntent.Builder().build().launchUrl(context, Uri.parse(signIn.url()))
        return signIn
    }

    /** Takes `intent` if it is the tab coming back. */
    fun take(intent: Intent?): Boolean {
        val data = intent?.data ?: return false
        if (intent.action != Intent.ACTION_VIEW || data.scheme != SCHEME || data.host != HOST) return false
        cameBack = data.toString()
        return true
    }
}
