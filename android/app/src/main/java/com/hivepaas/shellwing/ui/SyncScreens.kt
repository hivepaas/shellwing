package com.hivepaas.shellwing.ui

import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.filled.CheckCircle
import androidx.compose.material.icons.outlined.Cloud
import androidx.compose.material.icons.outlined.CloudDone
import androidx.compose.material.icons.outlined.CloudOff
import androidx.compose.material.icons.outlined.CloudSync
import androidx.compose.material.icons.outlined.PersonAddAlt
import androidx.compose.material.icons.outlined.SyncProblem
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.produceState
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import android.app.Activity
import android.os.Build
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.IntentSenderRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.lifecycle.compose.LocalLifecycleOwner
import com.hivepaas.shellwing.AppModel
import com.hivepaas.shellwing.Folders
import com.hivepaas.shellwing.GoogleDrive
import com.hivepaas.shellwing.ICloud
import com.hivepaas.shellwing.SignInTab
import com.hivepaas.shellwing.core.Connected
import com.hivepaas.shellwing.core.DropboxSignIn
import com.hivepaas.shellwing.core.PlanKind
import com.hivepaas.shellwing.core.licensePricingPage
import com.hivepaas.shellwing.core.DropboxSignedIn
import com.hivepaas.shellwing.core.GoogleAccount
import com.hivepaas.shellwing.core.ICloudSignIn
import com.hivepaas.shellwing.core.ICloudSignedIn
import com.hivepaas.shellwing.core.icloudThroughTheWeb
import com.hivepaas.shellwing.core.MicrosoftSignIn
import com.hivepaas.shellwing.core.MicrosoftSignedIn
import com.hivepaas.shellwing.core.Pairing
import com.hivepaas.shellwing.core.ServerSignIn
import com.hivepaas.shellwing.core.Place
import com.hivepaas.shellwing.core.Shellwing
import com.hivepaas.shellwing.core.SyncStatus
import com.hivepaas.shellwing.said
import com.hivepaas.shellwing.tr
import com.hivepaas.shellwing.trN
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/**
 * Settings › Sync: where the vault syncs, and joining one another device set
 * up, as the desktop's Settings › Sync and the iOS app's SyncView. WebDAV,
 * S3 and Git: Android gives an app no folder of the user's to write in by
 * its path, which a synced folder needs.
 */
@Composable
fun SyncScreen(model: AppModel, onBack: () -> Unit, onLicense: () -> Unit) {
    val status = model.sync
    val pairing = status?.pairing
    // The recovery key of a vault this phone just put at the place, shown
    // until Done: the place is set by then, which would show Syncing.
    var started by remember { mutableStateOf<String?>(null) }
    // A pairing that ended (joined, refused, expired) is said until Done;
    // leaving says it was seen.
    DisposableEffect(Unit) {
        onDispose {
            val p = model.sync?.pairing
            if (p != null && p !is Pairing.Waiting && p !is Pairing.Compare) model.core?.cancelJoin()
        }
    }
    SubScreen(tr("Sync"), onBack) {
        val key = started
        when {
            key != null -> Started(key) { started = null }
            status?.place != null && pairing == null -> Syncing(model, status, onLicense)
            // Under the pairing, so a cancel finds the place still typed.
            else -> SetUp(model, pairing, onLicense) { started = it }
        }
    }
}

/** Seconds since 1970, again every half minute: what "ago" counts from. */
@Composable
private fun now(): Long {
    val now by produceState(System.currentTimeMillis() / 1000) {
        while (true) {
            delay(30_000)
            value = System.currentTimeMillis() / 1000
        }
    }
    return now
}

/** "2 minutes ago", for a sync: the desktop's words. */
private fun ago(last: ULong?, now: Long): String? {
    val s = (now - (last ?: return null).toLong()).coerceAtLeast(0)
    return when {
        s < 60 -> tr("just now")
        s < 120 -> tr("a minute ago")
        s < 3600 -> trN((s / 60).toInt(), "{n} minute ago", "{n} minutes ago")
        s < 7200 -> tr("an hour ago")
        s < 86400 -> trN((s / 3600).toInt(), "{n} hour ago", "{n} hours ago")
        else -> trN((s / 86400).toInt(), "{n} day ago", "{n} days ago")
    }
}

/** The recovery key of the vault this phone put at the place. */
@Composable
private fun Started(key: String, onDone: () -> Unit) {
    val context = LocalContext.current
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Heading(tr("Recovery key"))
        Text(tr("This phone syncs there now. The recovery key opens the vault on your other devices: write it down."), color = Dusk.soft)
        Text(
            key, fontFamily = FontFamily.Monospace, fontSize = 16.sp,
            modifier = Modifier.fillMaxWidth().clip(RoundedCornerShape(12.dp)).background(Dusk.field).padding(14.dp),
        )
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            OutlinedButton(onClick = { copy(context, tr("Recovery key"), key, secret = true) }) { Text(tr("Copy")) }
            Button(onClick = onDone) { Text(tr("Done")) }
        }
    }
}

/** Where it syncs, how it went, and the devices asking to join. */
@Composable
private fun Syncing(model: AppModel, status: SyncStatus, onLicense: () -> Unit) {
    val context = LocalContext.current
    var stopping by remember { mutableStateOf(false) }
    // Apple ends a sign-in from the web now and then: a new one, here.
    val webICloud = (status.place as? Place.ICloud)?.takeIf { icloudThroughTheWeb() }
    var againProblem by remember { mutableStateOf<String?>(null) }
    val again = rememberICloudSigning(
        onSigned = { s ->
            if (s.accountId != webICloud?.accountId) {
                againProblem = tr("That is another Apple ID than the one this vault syncs with: sign in with that one.")
            } else {
                againProblem = null
                try {
                    model.core?.signedInAgain(s.webToken)
                } catch (e: Exception) {
                    againProblem = e.said()
                }
                model.refreshSync()
            }
        },
        onFailed = { againProblem = it },
    )
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Labeled(tr("Place"), status.said ?: "")
        // How other devices' changes reach this one: at once, every 30
        // seconds, every minute.
        status.hearing?.let { Text(it, fontSize = 13.sp, color = Dusk.muted) }
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text(tr("Last synced"), modifier = Modifier.weight(1f))
            if (status.syncing) {
                CircularProgressIndicator(Modifier.size(18.dp), strokeWidth = 2.dp)
            } else {
                Text(ago(status.last, now()) ?: tr("not yet"), color = if (status.last == null) Dusk.muted else Dusk.soft)
            }
        }
        val held = status.needsPlus
        if (held != null) {
            // Its key ended (docs/design/license.md): held, the place kept.
            Text(tr("Sync through {service} needs Plus", "service" to held), color = Dusk.amber, fontSize = 16.sp)
            Text(
                tr("Nothing syncs until a key is back. The vault and {place} are left as they are.", "place" to (status.said ?: held)),
                fontSize = 14.sp, color = Dusk.soft,
            )
            Button(onClick = onLicense) { Text(tr("Renew")) }
        } else {
            status.error?.let { Text(it, color = Dusk.bad, fontSize = 14.sp) }
            OutlinedButton(onClick = { model.core?.syncNow() }, enabled = !status.syncing) { Text(tr("Sync now")) }
        }
        if (webICloud != null) {
            OutlinedButton(onClick = { againProblem = null; again.start() }, enabled = !again.waiting) {
                Text(tr("Sign in to iCloud again"))
            }
            againProblem?.let { Text(it, color = Dusk.bad, fontSize = 14.sp) }
        }
        Hint(tr("End-to-end encrypted: the place holds only what the vault's key opens. It syncs every minute while shellwing is open, and when something changes."))

        if (status.requests.isNotEmpty()) {
            HorizontalDivider(color = Dusk.line)
            Heading(tr("Devices asking"))
            for (r in status.requests) {
                Column(
                    Modifier.fillMaxWidth().clip(RoundedCornerShape(12.dp)).background(Dusk.surface).padding(14.dp),
                    verticalArrangement = Arrangement.spacedBy(8.dp),
                ) {
                    Text(tr("{device} asks to join", "device" to r.device), fontSize = 16.sp)
                    Text(
                        tr("Approve only if it shows {code}. It gets everything the vault holds: passwords, keys, snippets and hosts.", "code" to r.code),
                        fontSize = 14.sp, color = Dusk.soft,
                    )
                    Row {
                        TextButton(onClick = { model.core?.refuse(r.id); model.refreshSync() }) { Text(tr("Refuse"), color = Dusk.bad) }
                        Spacer(Modifier.weight(1f))
                        Button(onClick = { model.core?.approve(r.id); model.refreshSync() }) { Text(tr("Approve")) }
                    }
                }
            }
        }
        HorizontalDivider(color = Dusk.line)
        TextButton(onClick = { stopping = true }) { Text(tr("Stop syncing"), color = Dusk.bad) }
    }
    if (stopping) {
        AlertDialog(
            onDismissRequest = { stopping = false },
            title = { Text(tr("Stop syncing on this phone?")) },
            text = { Text(tr("The vault stays here, and the copy at the place stays for your other devices.")) },
            confirmButton = {
                TextButton(onClick = {
                    stopping = false
                    (status.place as? Place.GoogleDrive)?.let { GoogleDrive.revoke(context, it.account) }
                    (status.place as? Place.Folder)?.let { Folders.giveBack(context, it.path) }
                    try {
                        model.core?.stopSync()
                    } catch (e: Exception) {
                        model.error = e.said()
                    }
                    model.refreshSync()
                }) { Text(tr("Stop syncing"), color = Dusk.bad) }
            },
            dismissButton = { TextButton(onClick = { stopping = false }) { Text(tr("Cancel")) } },
        )
    }
}

@Composable
private fun Labeled(label: String, value: String) {
    Row {
        Text(label, modifier = Modifier.weight(1f))
        Text(value, color = Dusk.soft, textAlign = TextAlign.End, modifier = Modifier.weight(2f))
    }
}

/** This phone's request to join, while another device answers. */
@Composable
private fun Pairing(model: AppModel, pairing: Pairing) {
    Column(
        Modifier.fillMaxSize().padding(24.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(18.dp),
    ) {
        when (pairing) {
            is Pairing.Waiting -> {
                CircularProgressIndicator()
                Text(tr("Waiting for a device that syncs there…"), fontSize = 18.sp)
                Text(tr("Open shellwing on it: it asks whether to let this phone in."), color = Dusk.soft, textAlign = TextAlign.Center)
            }
            is Pairing.Compare -> {
                Text(tr("{device} answered", "device" to pairing.device), fontSize = 18.sp)
                Text(
                    pairing.code, fontFamily = FontFamily.Monospace, fontSize = 34.sp,
                    modifier = Modifier.clip(RoundedCornerShape(12.dp)).background(Dusk.field).padding(horizontal = 18.dp, vertical = 10.dp),
                )
                Text(tr("Approve on {device} if it shows the same code.", "device" to pairing.device), color = Dusk.soft, textAlign = TextAlign.Center)
            }
            is Pairing.Joined -> {
                Icon(Icons.Filled.CheckCircle, null, tint = Dusk.ok, modifier = Modifier.size(44.dp))
                Text(tr("Joined: this phone syncs there now."), fontSize = 18.sp, textAlign = TextAlign.Center)
            }
            is Pairing.Refused -> Text(tr("The other device refused to let this one in."), color = Dusk.bad, textAlign = TextAlign.Center)
            is Pairing.Expired -> Text(
                tr("No device let this one in within 10 minutes. Ask again, or use the recovery key."),
                color = Dusk.bad, textAlign = TextAlign.Center,
            )
        }
        val pending = pairing is Pairing.Waiting || pairing is Pairing.Compare
        OutlinedButton(onClick = { model.core?.cancelJoin(); model.refreshSync() }) {
            Text(if (pending) tr("Cancel") else tr("Done"))
        }
    }
}

/** How a place is named in a question: the account, or its address. */
private fun placeName(p: Place): String = when (p) {
    is Place.GoogleDrive -> "${p.account} (Google Drive)"
    is Place.OneDrive -> "${p.account} (OneDrive)"
    is Place.Dropbox -> "${p.account} (Dropbox)"
    is Place.WebDav -> p.url
    is Place.S3 -> p.bucket
    is Place.Git -> p.url
    is Place.Folder -> Folders.name(p.path)
    is Place.Server -> p.url
    is Place.ICloud -> "iCloud"
}

private enum class Kind {
    GoogleDrive, OneDrive, ICloud, Dropbox, Server, Folder, WebDav, S3, Git;

    /** A service signed in to from the app: syncing through it needs Plus. */
    val service: Boolean get() = this == GoogleDrive || this == OneDrive || this == ICloud || this == Dropbox

    /** As the desktop names it. */
    val label: String get() = when (this) {
        GoogleDrive -> "Google Drive"
        OneDrive -> "OneDrive"
        ICloud -> "iCloud"
        Dropbox -> "Dropbox"
        Server -> tr("shellwing server")
        Folder -> tr("A folder")
        WebDav -> "WebDAV"
        S3 -> tr("S3-compatible")
        Git -> "Git"
    }
}

/** Signing in to iCloud in a tab (ICloud.kt), and whether it is under way. */
private class ICloudSigning(val start: () -> Unit, val waiting: Boolean)

/**
 * Signing in to iCloud through the web: [ICloudSigning.start] asks iCloud
 * where, then opens the tab; what it came back with goes to `onSigned`, a
 * failure to `onFailed`. The tab closed without coming back: nothing waits.
 */
@Composable
private fun rememberICloudSigning(onSigned: (ICloudSignedIn) -> Unit, onFailed: (String) -> Unit): ICloudSigning {
    val scope = rememberCoroutineScope()
    val context = LocalContext.current
    val signed by rememberUpdatedState(onSigned)
    val failed by rememberUpdatedState(onFailed)
    var signIn by remember { mutableStateOf<ICloudSignIn?>(null) }
    var opening by remember { mutableStateOf(false) }
    // Taken in the screen's scope: clearing cameBack changes this effect's
    // key, which cancels the effect's own coroutine.
    val back = ICloud.cameBack
    LaunchedEffect(back) {
        val s = signIn ?: return@LaunchedEffect
        val address = back ?: return@LaunchedEffect
        ICloud.cameBack = null
        signIn = null
        scope.launch {
            try {
                signed(withContext(Dispatchers.IO) { s.finish(address) })
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                failed(e.said())
            }
        }
    }
    // Coming back hands the address over before the app resumes.
    val lifecycle = LocalLifecycleOwner.current.lifecycle
    DisposableEffect(lifecycle) {
        var away = false
        val observer = LifecycleEventObserver { _, event ->
            when (event) {
                Lifecycle.Event.ON_STOP -> away = true
                Lifecycle.Event.ON_RESUME -> {
                    if (away && signIn != null && ICloud.cameBack == null) signIn = null
                    away = false
                }
                else -> {}
            }
        }
        lifecycle.addObserver(observer)
        onDispose { lifecycle.removeObserver(observer) }
    }
    return ICloudSigning(
        start = {
            opening = true
            scope.launch {
                try {
                    signIn = ICloud.open(context)
                } catch (e: CancellationException) {
                    throw e
                } catch (e: Exception) {
                    failed(e.said())
                } finally {
                    opening = false
                }
            }
        },
        waiting = opening || signIn != null,
    )
}

/** Choosing a place, connecting, and joining what is there; while this phone asks to join, how that goes. */
@Composable
private fun SetUp(model: AppModel, pairing: Pairing?, onLicense: () -> Unit, onStarted: (String) -> Unit) {
    val scope = rememberCoroutineScope()
    val context = LocalContext.current
    var kind by rememberSaveable { mutableStateOf(Kind.GoogleDrive) }
    /** On Free, signing in to a service needs Plus (docs/design/license.md). */
    val free = remember { model.core?.licenseStatus()?.let { it.limits && it.plan == PlanKind.FREE } ?: false }
    var url by rememberSaveable { mutableStateOf("") }
    /** A shellwing server's address. */
    var serverAddress by rememberSaveable { mutableStateOf("") }
    var user by rememberSaveable { mutableStateOf("") }
    var password by remember { mutableStateOf("") }
    var endpoint by rememberSaveable { mutableStateOf("") }
    var region by rememberSaveable { mutableStateOf("") }
    var bucket by rememberSaveable { mutableStateOf("") }
    var prefix by rememberSaveable { mutableStateOf("") }
    var accessKey by rememberSaveable { mutableStateOf("") }
    var secretKey by remember { mutableStateOf("") }
    var repository by rememberSaveable { mutableStateOf("") }
    var branch by rememberSaveable { mutableStateOf("") }
    var token by remember { mutableStateOf("") }
    var tokenUser by rememberSaveable { mutableStateOf("") }
    /** The folder chosen in the system's picker: its address. */
    var folder by rememberSaveable { mutableStateOf<String?>(null) }
    var busy by remember { mutableStateOf(false) }
    var problem by remember { mutableStateOf<String?>(null) }
    /** Another device's vault was there: how to join it. */
    var other by remember { mutableStateOf<Pair<Place, Boolean>?>(null) }
    var joinKey by remember { mutableStateOf("") }
    var joinPassphrase by remember { mutableStateOf("") }
    /** Signed in to another Google account than this vault's before: to confirm. */
    var anotherAccount by remember { mutableStateOf<GoogleAccount?>(null) }
    /** Starting over where another device's vault is: to confirm. */
    var startingOver by remember { mutableStateOf<Place?>(null) }
    /** Signing in to Microsoft, while its tab is open. */
    var microsoft by remember { mutableStateOf<MicrosoftSignIn?>(null) }
    /** Signed in to another Microsoft account than this vault's before: to confirm. */
    var anotherMicrosoft by remember { mutableStateOf<MicrosoftSignedIn?>(null) }
    /** Signing in to Dropbox, while its tab is open. */
    var dropbox by remember { mutableStateOf<DropboxSignIn?>(null) }
    /** Signed in to another Dropbox account than this vault's before: to confirm. */
    var anotherDropbox by remember { mutableStateOf<DropboxSignedIn?>(null) }
    /** Signing in to a shellwing server, while its tab is open. */
    var server by remember { mutableStateOf<ServerSignIn?>(null) }
    if (pairing != null) {
        Pairing(model, pairing)
        return
    }

    /** A call that reaches the place, off the main thread. */
    fun reach(work: (Shellwing) -> Unit) {
        val core = model.core ?: run { problem = model.problem; return }
        busy = true
        problem = null
        scope.launch {
            try {
                withContext(Dispatchers.IO) { work(core) }
            } catch (e: Exception) {
                problem = e.said()
            }
            busy = false
            model.refreshSync()
        }
    }

    /** Connects to `p`: started there (the recovery key to show), or another device's vault to join. */
    fun connectTo(p: Place, secret: String?) {
        val core = model.core ?: return
        busy = true
        problem = null
        scope.launch {
            try {
                when (val found = withContext(Dispatchers.IO) { core.connectSync(p, secret) }) {
                    is Connected.Started -> onStarted(found.recoveryKey)
                    is Connected.Other -> other = p to found.passphrase
                }
            } catch (e: Exception) {
                problem = e.said()
            }
            busy = false
            model.refreshSync()
        }
    }

    /** Signed in: whose account, then connected (asked first if it is not this vault's of before). */
    fun signedIn(token: String) {
        val core = model.core ?: return
        busy = true
        problem = null
        scope.launch {
            try {
                val account = withContext(Dispatchers.IO) { core.googleAccount(token) }
                val before = core.googleAccountBefore()
                busy = false
                if (before != null && before != account.id) {
                    anotherAccount = account
                } else {
                    connectTo(Place.GoogleDrive(account.email, account.id), null)
                }
            } catch (e: Exception) {
                problem = e.said()
                busy = false
            }
        }
    }

    val consent = rememberLauncherForActivityResult(ActivityResultContracts.StartIntentSenderForResult()) { r ->
        if (r.resultCode != Activity.RESULT_OK) {
            busy = false
            return@rememberLauncherForActivityResult
        }
        try {
            signedIn(GoogleDrive.fromIntent(context, r.data))
        } catch (e: Exception) {
            problem = e.said()
            busy = false
        }
    }

    fun signInWithGoogle() {
        busy = true
        problem = null
        GoogleDrive.signIn(
            context,
            onAnswer = { a ->
                when (a) {
                    is GoogleDrive.Answer.Token -> signedIn(a.token)
                    is GoogleDrive.Answer.Ask -> consent.launch(IntentSenderRequest.Builder(a.intent.intentSender).build())
                }
            },
            onFailed = { e ->
                problem = e.said()
                busy = false
            },
        )
    }

    val pickFolder = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocumentTree()) { uri ->
        if (uri == null) return@rememberLauncherForActivityResult
        try {
            Folders.keep(context, uri)
            // The one chosen before, never synced with, is not needed any more.
            folder?.takeIf { it != uri.toString() }?.let { Folders.giveBack(context, it) }
            folder = uri.toString()
            problem = null
        } catch (e: Exception) {
            problem = e.said()
        }
    }

    /** Signed in to iCloud: its zone, the web auth token kept as the place's secret. */
    val icloud = rememberICloudSigning(
        onSigned = { s -> connectTo(Place.ICloud(s.accountId), s.webToken) },
        onFailed = { problem = it },
    )

    /** Signed in to Microsoft: its OneDrive, the refresh token kept as the place's secret. */
    fun connectToOneDrive(s: MicrosoftSignedIn) = connectTo(Place.OneDrive(s.account.email, s.account.id), s.refreshToken)

    fun signInWithMicrosoft() {
        problem = null
        try {
            val signIn = MicrosoftSignIn()
            SignInTab.open(context, signIn.url())
            microsoft = signIn
            busy = true
        } catch (e: Exception) {
            problem = e.said()
        }
    }

    /** Signed in to Dropbox: its app folder, the refresh token kept as the place's secret. */
    fun connectToDropbox(s: DropboxSignedIn) = connectTo(Place.Dropbox(s.account.email, s.account.id), s.refreshToken)

    fun signInWithDropbox() {
        problem = null
        try {
            val signIn = DropboxSignIn()
            SignInTab.open(context, signIn.url())
            dropbox = signIn
            busy = true
        } catch (e: Exception) {
            problem = e.said()
        }
    }

    /** Signs in to a shellwing server in a tab, where the server signs the person in its own way and they allow this phone. */
    fun signInToServer() {
        problem = null
        try {
            val signIn = ServerSignIn(serverAddress, Build.MODEL)
            SignInTab.open(context, signIn.url())
            server = signIn
            busy = true
        } catch (e: Exception) {
            problem = e.said()
        }
    }

    // The tab came back (Microsoft's, Dropbox's or a server's, whichever is
    // under way: one at a time): its code exchanged, then connected (asked
    // first if it is another account than this vault's of before).
    // Exchanged in the screen's scope: clearing cameBack changes this
    // effect's key, which cancels the effect's own coroutine.
    val back = SignInTab.cameBack
    LaunchedEffect(back) {
        val address = back ?: return@LaunchedEffect
        val toMicrosoft = microsoft
        val toDropbox = dropbox
        val toServer = server
        if (toMicrosoft == null && toDropbox == null && toServer == null) return@LaunchedEffect
        SignInTab.cameBack = null
        microsoft = null
        dropbox = null
        server = null
        val core = model.core ?: run { busy = false; return@LaunchedEffect }
        scope.launch {
            try {
                if (toServer != null) {
                    // The phone's token is the place's secret.
                    val signed = withContext(Dispatchers.IO) { toServer.finish(address) }
                    busy = false
                    connectTo(Place.Server(signed.url), signed.refreshToken)
                } else if (toDropbox != null) {
                    val signed = withContext(Dispatchers.IO) { toDropbox.finish(address) }
                    val before = core.dropboxAccountBefore()
                    busy = false
                    if (before != null && before != signed.account.id) {
                        anotherDropbox = signed
                    } else {
                        connectToDropbox(signed)
                    }
                } else if (toMicrosoft != null) {
                    val signed = withContext(Dispatchers.IO) { toMicrosoft.finish(address) }
                    val before = core.microsoftAccountBefore()
                    busy = false
                    if (before != null && before != signed.account.id) {
                        anotherMicrosoft = signed
                    } else {
                        connectToOneDrive(signed)
                    }
                }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                problem = e.said()
                busy = false
            }
        }
    }
    // The tab closed without coming back: nothing to wait for. (Coming back
    // hands the address over before the app resumes.)
    val lifecycle = LocalLifecycleOwner.current.lifecycle
    DisposableEffect(lifecycle) {
        var away = false
        val observer = LifecycleEventObserver { _, event ->
            when (event) {
                Lifecycle.Event.ON_STOP -> away = true
                Lifecycle.Event.ON_RESUME -> {
                    if (away && (microsoft != null || dropbox != null || server != null) && SignInTab.cameBack == null) {
                        microsoft = null
                        dropbox = null
                        server = null
                        busy = false
                    }
                    away = false
                }
                else -> {}
            }
        }
        lifecycle.addObserver(observer)
        onDispose { lifecycle.removeObserver(observer) }
    }

    anotherMicrosoft?.let { signed ->
        AlertDialog(
            onDismissRequest = { anotherMicrosoft = null },
            title = { Text(tr("This vault synced with another Microsoft account here")) },
            text = {
                Text(
                    tr(
                        "Your devices sync through one Microsoft account's OneDrive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.",
                        "account" to signed.account.email,
                    ),
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    anotherMicrosoft = null
                    connectToOneDrive(signed)
                }) { Text(tr("Use {account}", "account" to signed.account.email)) }
            },
            dismissButton = { TextButton(onClick = { anotherMicrosoft = null }) { Text(tr("Cancel")) } },
        )
    }

    anotherDropbox?.let { signed ->
        AlertDialog(
            onDismissRequest = { anotherDropbox = null },
            title = { Text(tr("This vault synced with another Dropbox account here")) },
            text = {
                Text(
                    tr(
                        "Your devices sync through one Dropbox account. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.",
                        "account" to signed.account.email,
                    ),
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    anotherDropbox = null
                    connectToDropbox(signed)
                }) { Text(tr("Use {account}", "account" to signed.account.email)) }
            },
            dismissButton = { TextButton(onClick = { anotherDropbox = null }) { Text(tr("Cancel")) } },
        )
    }

    startingOver?.let { p ->
        AlertDialog(
            onDismissRequest = { startingOver = null },
            title = { Text(tr("Delete the vault at {place}?", "place" to placeName(p))) },
            text = {
                Text(tr("It is deleted for every device. The devices that sync there stop syncing, and join the vault from here again. What each device holds stays on it."))
            },
            confirmButton = {
                TextButton(onClick = {
                    startingOver = null
                    val core = model.core ?: return@TextButton
                    busy = true
                    problem = null
                    scope.launch {
                        try {
                            val key = withContext(Dispatchers.IO) { core.startOver(p) }
                            other = null
                            onStarted(key)
                        } catch (e: Exception) {
                            problem = e.said()
                        }
                        busy = false
                        model.refreshSync()
                    }
                }) { Text(tr("Delete and start over"), color = Dusk.bad) }
            },
            dismissButton = { TextButton(onClick = { startingOver = null }) { Text(tr("Cancel")) } },
        )
    }

    anotherAccount?.let { account ->
        AlertDialog(
            onDismissRequest = { anotherAccount = null },
            title = { Text(tr("This vault synced with another Google account here")) },
            text = {
                Text(
                    tr(
                        "Your devices sync through one Google account's Drive. If you meant the one you used before, sign in with it instead; {account} is another, where your other devices are not.",
                        "account" to account.email,
                    ),
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    anotherAccount = null
                    connectTo(Place.GoogleDrive(account.email, account.id), null)
                }) { Text(tr("Use {account}", "account" to account.email)) }
            },
            dismissButton = { TextButton(onClick = { anotherAccount = null }) { Text(tr("Cancel")) } },
        )
    }

    val place: Pair<Place, String?> = when (kind) {
        Kind.GoogleDrive -> Place.GoogleDrive("", "") to null
        Kind.OneDrive -> Place.OneDrive("", "") to null
        Kind.ICloud -> Place.ICloud("") to null
        Kind.Dropbox -> Place.Dropbox("", "") to null
        // Signed in to first: the address as checked, and the token.
        Kind.Server -> Place.Server(serverAddress.trim()) to null
        Kind.Folder -> Place.Folder(folder ?: "") to null
        Kind.WebDav -> Place.WebDav(url.trim(), user) to password.ifEmpty { null }
        Kind.S3 -> Place.S3(endpoint.trim(), region.trim(), bucket.trim(), prefix.trim(), accessKey.trim()) to secretKey
        Kind.Git -> Place.Git(repository.trim(), branch.trim(), tokenUser.trim()) to token
    }
    val ready = when (kind) {
        Kind.GoogleDrive, Kind.OneDrive, Kind.ICloud, Kind.Dropbox -> false
        Kind.Server -> serverAddress.isNotBlank()
        Kind.Folder -> folder != null
        Kind.WebDav -> url.isNotBlank()
        Kind.S3 -> endpoint.isNotBlank() && bucket.isNotBlank() && accessKey.isNotBlank() && secretKey.isNotBlank()
        Kind.Git -> repository.trim().startsWith("https://") && token.isNotEmpty()
    }

    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        if (busy || icloud.waiting) LinearProgressIndicator(Modifier.fillMaxWidth())
        val join = other
        when {
            join != null -> {
                val (p, hasPassphrase) = join
                Heading(tr("Join"))
                Text(tr("Another device's vault is there. Join it to get its hosts, keys, passwords and snippets on this phone."), color = Dusk.soft)
                Button(onClick = { model.core?.askToJoin(p); model.refreshSync() }, enabled = !busy) {
                    Text(tr("Pair with a device that syncs there"))
                }
                HorizontalDivider(color = Dusk.line)
                Heading(tr("Recovery key"))
                PlainField(tr("XXXX-XXXX-…, 13 groups of 4"), joinKey, mono = true) { joinKey = it }
                OutlinedButton(onClick = { reach { it.joinWithRecoveryKey(p, joinKey) } }, enabled = !busy && joinKey.length >= 20) {
                    Text(tr("Join with the recovery key"))
                }
                if (hasPassphrase) {
                    HorizontalDivider(color = Dusk.line)
                    Heading(tr("Passphrase"))
                    Secret(tr("The passphrase set on the other device"), joinPassphrase) { joinPassphrase = it }
                    OutlinedButton(onClick = { reach { it.joinWithPassphrase(p, joinPassphrase) } }, enabled = !busy && joinPassphrase.isNotEmpty()) {
                        Text(tr("Join with the passphrase"))
                    }
                }
                // Not wanted: what is there removed, for every device, wherever
                // it is, as on the desktop. The app does it even where a person
                // could: this vault's format.json goes first, so the devices
                // still syncing the old one stop rather than start their own.
                HorizontalDivider(color = Dusk.line)
                Heading(tr("To start over instead"))
                Hint(tr("Delete the vault there, for every device, and sync this one instead."))
                OutlinedButton(onClick = { startingOver = p }, enabled = !busy) {
                    Text(tr("Start over here"), color = Dusk.bad)
                }
            }
            else -> {
                Heading(tr("Sync the vault"))
                // Nothing tells a phone where the others sync: picking another
                // place starts a second vault, silently.
                Hint(tr("Choose the place your other devices sync with. Another place starts a vault of its own there, which they do not see."))
                // Chips, which wrap: the names do not fit a phone's width side by side.
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    // iCloud with the other clouds, off Apple's devices only through the web.
                    for (k in Kind.entries.filter { it != Kind.ICloud || icloudThroughTheWeb() }) {
                        FilterChip(
                            selected = kind == k, onClick = { kind = k }, label = { Text(k.label, maxLines = 1) },
                            leadingIcon = if (kind == k) ({ Icon(Icons.Filled.Check, null, Modifier.size(18.dp)) }) else null,
                            trailingIcon = if (free && k.service) ({ Text("Plus", fontSize = 11.sp, color = Dusk.accent) }) else null,
                        )
                    }
                }
                when (kind) {
                    Kind.GoogleDrive -> {
                        Hint(tr("A hidden folder of shellwing's own in your Google account's Drive: every device signs in with the same account. shellwing sees nothing else in your Drive, and what it keeps there is encrypted."))
                    }
                    Kind.OneDrive -> {
                        Hint(tr("A folder of shellwing's own in your OneDrive, Apps › shellwing: you sign in in the browser, on each device with the same Microsoft account. shellwing sees nothing else in your OneDrive, and what it keeps there is encrypted."))
                        Hint(tr("A personal Microsoft account; work and school accounts are not supported yet."))
                    }
                    Kind.ICloud -> {
                        Hint(tr("shellwing's own storage in your iCloud, reached through Apple's web service: your Macs, iPhones and iPads signed in to the same Apple ID sync there too. shellwing sees nothing else in your iCloud, and what it keeps there is encrypted."))
                        Text(
                            tr("Off Apple devices, iCloud asks more: you sign in to your Apple ID in the browser, with its password and code, and again whenever Apple ends the sign-in. It syncs slower than on a Mac or iPhone, and a first sync of a big vault takes minutes."),
                            fontSize = 13.sp, color = Dusk.amber,
                        )
                    }
                    Kind.Server -> {
                        Hint(tr("A shellwing server your company or you run: you sign in in the browser. It keeps your data encrypted and never has your keys."))
                        PlainField(tr("Address"), serverAddress, type = KeyboardType.Uri, placeholder = "https://shellwing.example.com") { serverAddress = it }
                    }
                    Kind.Dropbox -> {
                        Hint(tr("A folder of shellwing's own in your Dropbox, Apps › shellwing: you sign in in the browser, on each device with the same Dropbox account. shellwing sees nothing else in your Dropbox, and what it keeps there is encrypted."))
                    }
                    Kind.Folder -> {
                        Hint(tr("A folder another app keeps in step with your other devices, such as Syncthing or Nextcloud: shellwing keeps its files in a shellwing folder in it, encrypted."))
                        OutlinedButton(onClick = { pickFolder.launch(null) }, enabled = !busy) {
                            Text(if (folder == null) tr("Choose a folder…") else tr("Choose another folder…"))
                        }
                        folder?.let { Text(Folders.name(it), fontFamily = FontFamily.Monospace, fontSize = 13.sp, color = Dusk.muted) }
                    }
                    Kind.WebDav -> {
                        PlainField(tr("Where"), url, type = KeyboardType.Uri, placeholder = "https://cloud.example.com/remote.php/dav/files/me/shellwing") { url = it }
                        PlainField(tr("User"), user) { user = it }
                        Secret(tr("Password or app password"), password) { password = it }
                    }
                    Kind.S3 -> {
                        PlainField(tr("Endpoint: https://s3.eu-west-1.amazonaws.com"), endpoint, type = KeyboardType.Uri) { endpoint = it }
                        PlainField(tr("Region (empty: auto)"), region) { region = it }
                        PlainField(tr("Bucket"), bucket) { bucket = it }
                        PlainField(tr("Folder in the bucket (optional)"), prefix) { prefix = it }
                        PlainField(tr("Access key"), accessKey) { accessKey = it }
                        Secret(tr("Secret key"), secretKey) { secretKey = it }
                    }
                    Kind.Git -> {
                        PlainField(tr("Where"), repository, type = KeyboardType.Uri, placeholder = "https://github.com/you/vault.git") { repository = it }
                        PlainField(tr("Branch"), branch) { branch = it }
                        Secret(tr("Token"), token) { token = it }
                        PlainField(tr("The token's user"), tokenUser) { tokenUser = it }
                    }
                }
                if (free && kind.service) {
                    Text(
                        tr("Syncing through {service} needs Plus. Free syncs through a folder, WebDAV, S3, Git or a shellwing server.", "service" to kind.label),
                        fontSize = 14.sp, color = Dusk.amber,
                    )
                    Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        Button(onClick = { openPage(context, licensePricingPage()) }) { Text(tr("Buy Plus")) }
                        OutlinedButton(onClick = onLicense) { Text(tr("Enter a key")) }
                    }
                } else if (kind == Kind.GoogleDrive) {
                    Button(onClick = ::signInWithGoogle, enabled = !busy) { Text(tr("Sign in with Google")) }
                } else if (kind == Kind.OneDrive) {
                    Button(onClick = ::signInWithMicrosoft, enabled = !busy) { Text(tr("Sign in with Microsoft")) }
                } else if (kind == Kind.Dropbox) {
                    Button(onClick = ::signInWithDropbox, enabled = !busy) { Text(tr("Sign in with Dropbox")) }
                } else if (kind == Kind.ICloud) {
                    Button(onClick = { problem = null; icloud.start() }, enabled = !busy && !icloud.waiting) { Text(tr("Sign in to iCloud")) }
                } else if (kind == Kind.Server) {
                    Button(onClick = ::signInToServer, enabled = ready && !busy) { Text(tr("Sign in")) }
                } else {
                    Button(onClick = {
                        val (p, secret) = place
                        connectTo(p, secret)
                    }, enabled = ready && !busy) { Text(tr("Connect")) }
                }
                when (kind) {
                    Kind.Git -> Hint(tr("A private repository on GitHub, GitLab, Gitea or your own server, by its https:// address, with a token that may push there (on GitHub, a fine-grained token with Contents: read and write). Each change is a commit. The token is kept in this phone's vault."))
                    Kind.WebDav, Kind.S3 -> Hint(tr("The password is kept in this phone's vault, never in the place."))
                    Kind.GoogleDrive, Kind.OneDrive, Kind.ICloud, Kind.Dropbox, Kind.Server, Kind.Folder -> {}
                }
            }
        }
        problem?.let { Text(it, color = Dusk.bad) }
    }
}

@Composable
private fun Secret(label: String, value: String, onChange: (String) -> Unit) {
    OutlinedTextField(
        value = value, onValueChange = onChange, label = { Text(label) }, singleLine = true,
        visualTransformation = PasswordVisualTransformation(),
        keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password, autoCorrectEnabled = false),
        modifier = Modifier.fillMaxWidth(),
    )
}

/** How the sync stands at a glance: its icon, color and words. */
private data class Look(val icon: ImageVector, val color: Color, val said: String)

private fun look(s: SyncStatus?, now: Long): Look {
    if (s?.place == null) return Look(Icons.Outlined.CloudOff, Dusk.muted, tr("Not synced"))
    s.needsPlus?.let { return Look(Icons.Outlined.SyncProblem, Dusk.amber, tr("Sync through {service} needs Plus", "service" to it)) }
    s.requests.firstOrNull()?.let { return Look(Icons.Outlined.PersonAddAlt, Dusk.amber, tr("{device} asks to join", "device" to it.device)) }
    s.error?.let { return Look(Icons.Outlined.SyncProblem, Dusk.bad, tr("Cannot sync: {e}", "e" to it)) }
    if (s.syncing) return Look(Icons.Outlined.CloudSync, Dusk.accent, tr("Syncing…"))
    val when_ = ago(s.last, now) ?: return Look(Icons.Outlined.Cloud, Dusk.soft, tr("Not synced"))
    return Look(Icons.Outlined.CloudDone, Dusk.ok, tr("Synced · {when}", "when" to when_))
}

/**
 * The sync at a glance, in the host list's top bar as the design has it:
 * green when synced, blue while it syncs, amber when a device asks to join,
 * red when it cannot sync, crossed out when off. A tap opens Sync; held,
 * Sync now.
 */
@OptIn(ExperimentalFoundationApi::class)
@Composable
fun SyncButton(model: AppModel, onOpen: () -> Unit) {
    val l = look(model.sync, now())
    var menu by remember { mutableStateOf(false) }
    Box {
        Box(
            Modifier.size(48.dp).clip(CircleShape)
                .combinedClickable(onClick = onOpen, onLongClick = { menu = true })
                .semantics { contentDescription = l.said },
            contentAlignment = Alignment.Center,
        ) { Icon(l.icon, null, tint = l.color) }
        DropdownMenu(expanded = menu, onDismissRequest = { menu = false }) {
            if (model.sync?.place != null) {
                DropdownMenuItem(text = { Text(tr("Sync now")) }, onClick = { menu = false; model.core?.syncNow() })
            }
            DropdownMenuItem(text = { Text(tr("Sync")) }, onClick = { menu = false; onOpen() })
        }
    }
}

/** The sync's state in a line, for Settings. */
@Composable
fun syncSummary(s: SyncStatus?): String = look(s, now()).said
