package com.hivepaas.shellwing.ui

import android.content.Intent
import android.net.Uri
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Button
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.hivepaas.shellwing.AppModel
import com.hivepaas.shellwing.core.LicenseStatus
import com.hivepaas.shellwing.core.PlanKind
import com.hivepaas.shellwing.core.licensePricingPage
import com.hivepaas.shellwing.core.licenseSubscriptionsPage
import com.hivepaas.shellwing.core.planGives
import com.hivepaas.shellwing.said
import com.hivepaas.shellwing.tr
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/** Opens `url` in the browser. */
fun openPage(context: android.content.Context, url: String) {
    runCatching { context.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url))) }
}

/**
 * Settings › License, as the desktop's (docs/design/license.md): the plan
 * this phone's key gives, who it is issued to and until when, and Refresh,
 * Manage subscription and Remove; without a key, the plans, Buy Plus and a
 * field to paste a key into. The key is this phone's own: it never syncs.
 */
@Composable
fun LicenseScreen(model: AppModel, onBack: () -> Unit) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    var status by remember { mutableStateOf(model.core?.licenseStatus()) }
    var pasted by remember { mutableStateOf("") }
    var refused by remember { mutableStateOf<String?>(null) }
    var busy by remember { mutableStateOf(false) }
    fun reread() {
        status = model.core?.licenseStatus()
        model.refreshSync()
    }

    SubScreen(tr("License"), onBack) {
        val s = status ?: return@SubScreen
        Column(
            Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp),
        ) {
            if (busy) LinearProgressIndicator(Modifier.fillMaxWidth())
            Column(
                Modifier.fillMaxWidth().clip(RoundedCornerShape(12.dp)).background(Dusk.surface).padding(14.dp),
                verticalArrangement = Arrangement.spacedBy(4.dp),
            ) {
                Text(s.title, fontSize = 18.sp, fontWeight = FontWeight.SemiBold)
                Text(s.gives, fontSize = 14.sp, color = Dusk.soft)
            }
            val key = s.key
            if (key != null) {
                Heading(tr("Your key"))
                Labeled(tr("Issued to"), key.holder)
                Labeled(tr("Valid"), key.standing)
                key.seats?.let { Labeled(tr("Seats"), it.toString()) }
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedButton(onClick = {
                        val core = model.core ?: return@OutlinedButton
                        busy = true
                        scope.launch {
                            try {
                                withContext(Dispatchers.IO) { core.refreshLicense() }
                            } catch (_: Exception) {
                                // Said by the status, as the last refresh's problem.
                            }
                            busy = false
                            reread()
                        }
                    }, enabled = !busy) { Text(tr("Refresh")) }
                    OutlinedButton(onClick = { openPage(context, licenseSubscriptionsPage()) }) {
                        Text(tr("Manage subscription"))
                    }
                }
                s.problem?.let {
                    Text(tr("The last refresh failed: {why}", "why" to it), fontSize = 13.sp, color = Dusk.amber)
                }
                Row(
                    Modifier.fillMaxWidth().clickable {
                        try {
                            model.core?.setLicenseRefresh(!s.refresh)
                        } catch (e: Exception) {
                            model.error = e.said()
                        }
                        reread()
                    },
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Column(Modifier.weight(1f)) {
                        Text(tr("Ask for a newer key once a day"), fontSize = 16.sp)
                        Text(
                            tr("It sends the key alone to the portal it came from, so that a renewal, a change of plan or a cancel reaches this device within a day. Off, the key lasts to its end."),
                            fontSize = 13.sp, color = Dusk.muted,
                        )
                    }
                    Spacer(Modifier.width(12.dp))
                    Switch(checked = s.refresh, onCheckedChange = {
                        try {
                            model.core?.setLicenseRefresh(it)
                        } catch (e: Exception) {
                            model.error = e.said()
                        }
                        reread()
                    })
                }
                HorizontalDivider(color = Dusk.line)
                TextButton(onClick = {
                    try {
                        model.core?.removeLicense()
                    } catch (e: Exception) {
                        model.error = e.said()
                    }
                    reread()
                }) { Text(tr("Remove"), color = Dusk.bad) }
            } else {
                Plans(s)
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Button(onClick = { openPage(context, licensePricingPage()) }) { Text(tr("Buy Plus")) }
                }
                Hint(tr("Or try it free for 14 days, once, from the same page."))
                HorizontalDivider(color = Dusk.line)
                Heading(tr("Enter a key"))
                Hint(tr("The key was emailed to you, and is on your account's page. Paste it whole: line breaks do not matter. It stays on this device: each of yours takes it once."))
                // A key is long: four lines of it, scrolled within.
                OutlinedTextField(
                    value = pasted, onValueChange = { pasted = it; refused = null },
                    label = { Text(tr("Paste your license key")) }, minLines = 3, maxLines = 4,
                    textStyle = TextStyle(fontFamily = FontFamily.Monospace, fontSize = 13.sp),
                    keyboardOptions = KeyboardOptions(autoCorrectEnabled = false, keyboardType = KeyboardType.Ascii),
                    modifier = Modifier.fillMaxWidth(),
                )
                Button(onClick = {
                    if (pasted.isBlank()) {
                        refused = tr("Paste your license key first.")
                        return@Button
                    }
                    try {
                        model.core?.activateLicense(pasted)
                        pasted = ""
                        refused = null
                    } catch (e: Exception) {
                        refused = e.said()
                    }
                    reread()
                }, enabled = !s.vaultClosed) { Text(tr("Activate")) }
                if (s.vaultClosed) Hint(tr("Open the vault to keep a key on this device."))
                refused?.let { Text(it, fontSize = 13.sp, color = Dusk.amber) }
            }
        }
    }
}

/** The plans and their prices, as the desktop lists them. */
@Composable
private fun Plans(s: LicenseStatus) {
    Heading(tr("Plans"))
    val plans = listOf(
        Triple("Free", "", PlanKind.FREE),
        Triple("Plus", tr("$1.99 a month, or $19.99 a year"), PlanKind.PLUS),
        Triple("Pro", tr("Coming soon"), PlanKind.PRO),
        Triple("Business", tr("Coming soon"), PlanKind.BUSINESS),
    )
    for ((name, price, kind) in plans) {
        Column(Modifier.fillMaxWidth().padding(vertical = 4.dp)) {
            Row(verticalAlignment = Alignment.Bottom, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Text(name, fontWeight = FontWeight.SemiBold, color = if (s.plan == kind) Dusk.accent else Dusk.soft)
                if (price.isNotEmpty()) Text(price, fontSize = 13.sp, color = Dusk.muted)
            }
            Text(planGives(kind), fontSize = 13.sp, color = Dusk.muted)
        }
    }
}

@Composable
private fun Labeled(label: String, value: String) {
    Row(Modifier.fillMaxWidth()) {
        Text(label, color = Dusk.muted, modifier = Modifier.width(110.dp))
        Text(value, color = Dusk.soft)
    }
}
