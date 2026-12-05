package com.hivepaas.shellwing

import android.content.Context
import android.content.Intent
import android.net.Uri
import androidx.browser.customtabs.CustomTabsIntent
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.hivepaas.shellwing.core.ICloudSignIn
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/**
 * iCloud on Android, through CloudKit Web Services (docs/design/sync.md,
 * through the web): signing in to Apple in a Custom Tab, which Apple sends
 * back to the app's scheme (`cloudkit-icloud.com.hivepaas.shellwing://signed-in`,
 * the API token's callback). MainActivity is singleTask, so coming back
 * closes the tab and hands the address to [cameBack]. The core keeps the
 * token as the place's secret and renews it as it syncs, as on the desktop.
 */
object ICloud {
    private const val SCHEME = "cloudkit-icloud.com.hivepaas.shellwing"

    /** Where the tab came back to, for the screen that opened it. */
    var cameBack by mutableStateOf<String?>(null)

    /** Opens a sign-in in a tab: its address comes back in [cameBack]. Asks iCloud where first. */
    suspend fun open(context: Context): ICloudSignIn {
        val signIn = withContext(Dispatchers.IO) { ICloudSignIn() }
        cameBack = null
        CustomTabsIntent.Builder().build().launchUrl(context, Uri.parse(signIn.url()))
        return signIn
    }

    /** Takes `intent` if it is the tab coming back. */
    fun take(intent: Intent?): Boolean {
        val data = intent?.data ?: return false
        if (intent.action != Intent.ACTION_VIEW || data.scheme != SCHEME) return false
        cameBack = data.toString()
        return true
    }
}
