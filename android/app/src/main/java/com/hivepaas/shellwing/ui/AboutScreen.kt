package com.hivepaas.shellwing.ui

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Build
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.ContentCopy
import androidx.compose.material.icons.outlined.Dns
import androidx.compose.material.icons.outlined.Laptop
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.hivepaas.shellwing.BuildConfig
import com.hivepaas.shellwing.R
import com.hivepaas.shellwing.tr
import kotlinx.coroutines.delay

private const val SITE = "https://shellwing.app"
private const val SOURCE = "https://github.com/hivepaas/shellwing"
private const val ISSUES = "https://github.com/hivepaas/shellwing/issues/new"
private const val RELEASES = "https://github.com/hivepaas/shellwing/releases"

/** The year in the copyright line, as the desktop's. */
private const val YEAR = "2026"

/** shellwing's own blue, as the desktop's button has it. */
private val BLUE = rgb(0x0f87c9)

/** The system, as a problem report names it: `Android 16`. */
private val system: String get() = "Android ${Build.VERSION.RELEASE}"

/** The processor this build runs on, as the desktop names it: `arm64`, `x86_64`. */
private val arch: String
    get() = when (val abi = Build.SUPPORTED_ABIS.firstOrNull() ?: "") {
        "arm64-v8a" -> "arm64"
        "armeabi-v7a" -> "arm"
        else -> abi
    }

/** What a problem report needs to say about this build, as the desktop says it. */
private val versionInfo: String get() = "shellwing ${BuildConfig.VERSION_NAME} ($system $arch)"

/**
 * Settings › About, as the desktop (crates/app/src/settings_view/about.rs) and
 * the iPhone app have it: what shellwing is and which build this is, where its
 * code is, and the other apps from the same author.
 */
@OptIn(ExperimentalLayoutApi::class)
@Composable
fun AboutScreen(onBack: () -> Unit) {
    val context = LocalContext.current
    var copied by remember { mutableStateOf(false) }
    LaunchedEffect(copied) {
        if (copied) {
            delay(2000)
            copied = false
        }
    }

    SubScreen(tr("About"), onBack) {
        Column(
            Modifier
                .fillMaxSize()
                .verticalScroll(rememberScrollState())
                .testTag("about-list")
                .padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 24.dp),
            verticalArrangement = Arrangement.spacedBy(14.dp),
        ) {
            Card {
                Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(16.dp)) {
                        ShellwingLogo(64.dp)
                        Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
                            Text("shellwing", fontSize = 26.sp, fontWeight = FontWeight.Bold, color = Dusk.text)
                            Text(
                                tr(
                                    "Version {version} · {os} {arch}",
                                    "version" to BuildConfig.VERSION_NAME,
                                    "os" to system,
                                    "arch" to arch,
                                ),
                                fontSize = 13.sp,
                                color = Dusk.muted,
                                modifier = Modifier.testTag("about-version"),
                            )
                        }
                    }
                    Text(
                        tr("A native SSH client for iPhone, iPad, Android, Linux, macOS and Windows."),
                        fontSize = 15.sp,
                        lineHeight = 21.sp,
                        color = Dusk.soft,
                    )
                    OutlinedButton(
                        onClick = {
                            val clipboard = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                            clipboard.setPrimaryClip(ClipData.newPlainText("version", versionInfo))
                            copied = true
                        },
                        shape = RoundedCornerShape(20.dp),
                        modifier = Modifier.testTag("about-copy-version"),
                    ) {
                        Icon(Icons.Outlined.ContentCopy, null, tint = Dusk.accent, modifier = Modifier.size(18.dp))
                        Text(
                            if (copied) tr("Copied") else tr("Copy version info"),
                            Modifier.padding(start = 8.dp),
                            color = Dusk.accent,
                            fontWeight = FontWeight.SemiBold,
                        )
                    }
                }
            }

            SectionTitle(tr("Open source"))
            Card {
                Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    Text(
                        tr("shellwing is free and open source, under the GPL-3.0-or-later license. Read the code, build it yourself, report a problem or send a fix."),
                        fontSize = 15.sp,
                        lineHeight = 21.sp,
                        color = Dusk.soft,
                    )
                    FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Primary(tr("Visit shellwing.app"), SITE, BLUE, Color.White, "about-site")
                        Secondary("GitHub", SOURCE)
                        Secondary(tr("Report a problem"), ISSUES)
                        Secondary(tr("Release notes"), RELEASES)
                    }
                }
            }

            SectionTitle(tr("From the same author"))
            Card {
                otherApps().forEachIndexed { at, app ->
                    if (at > 0) HorizontalDivider(color = Dusk.line)
                    OtherAppCard(app)
                }
                HorizontalDivider(color = Dusk.line)
                HivePaaSCard()
            }

            Text(
                tr("© {year} HivePaaS. The shellwing name and logo are trademarks of HivePaaS.", "year" to YEAR),
                modifier = Modifier.padding(horizontal = 8.dp, vertical = 8.dp),
                fontSize = 12.sp,
                lineHeight = 17.sp,
                color = Dusk.muted,
            )
        }
    }
}

@Composable
private fun Card(content: @Composable () -> Unit) = Column(
    Modifier
        .fillMaxWidth()
        .clip(RoundedCornerShape(16.dp))
        .background(Dusk.surface),
) { content() }

@Composable
private fun SectionTitle(text: String) = Text(
    text.uppercase(),
    modifier = Modifier.padding(start = 8.dp, top = 6.dp),
    fontSize = 12.sp,
    fontWeight = FontWeight.SemiBold,
    letterSpacing = 0.7.sp,
    color = Dusk.muted,
)

/** A button that opens `url`, in its brand's `ground`. */
@Composable
private fun Primary(text: String, url: String, ground: Color, ink: Color, tag: String) {
    val context = LocalContext.current
    Button(
        onClick = { openPage(context, url) },
        shape = RoundedCornerShape(20.dp),
        colors = ButtonDefaults.buttonColors(containerColor = ground, contentColor = ink),
        modifier = Modifier.testTag(tag),
    ) { Text(text, fontSize = 14.sp, fontWeight = FontWeight.SemiBold) }
}

@Composable
private fun Secondary(text: String, url: String) {
    val context = LocalContext.current
    OutlinedButton(
        onClick = { openPage(context, url) },
        shape = RoundedCornerShape(20.dp),
        border = BorderStroke(1.dp, Dusk.edge),
    ) { Text(text, fontSize = 14.sp, fontWeight = FontWeight.SemiBold, color = Dusk.accent) }
}

/** shellwing's logo on its pale tile, as the desktop's About draws it. */
@Composable
fun ShellwingLogo(size: Dp) {
    Box(
        Modifier
            .size(size)
            .clip(RoundedCornerShape(size * 0.23f))
            .background(rgb(0xeef1f5))
            .border(2.dp, rgb(0xb9c3cf), RoundedCornerShape(size * 0.23f)),
        contentAlignment = Alignment.Center,
    ) {
        Icon(painterResource(R.drawable.mark_shellwing), null, tint = rgb(0x0284c7), modifier = Modifier.size(size * 0.69f))
    }
}

/** Another app from the same author: what it is and does, and where to see it. */
private class OtherApp(
    val id: String,
    val what: String,
    val more: String,
    val visit: String,
    val site: String,
    val source: String,
    /** Its button's color, as the desktop's. */
    val tint: Color,
)

// Said again each time: in the language in use.
private fun otherApps() = listOf(
    OtherApp(
        "tracewing",
        tr("A native HTTP(S) debugging proxy that keeps up with big sessions."),
        tr("See, pause and change every request your apps make: mobile and desktop apps, servers and AI agents."),
        tr("Visit tracewing.app"),
        "https://tracewing.app",
        "https://github.com/hivepaas/tracewing",
        rgb(0x2f55b4),
    ),
    OtherApp(
        "packwing",
        tr("A file archiver that puts every core to work and opens archives safely."),
        tr("ZIP, 7z, RAR, tar and more, on macOS, Windows and Linux."),
        tr("Visit packwing.app"),
        "https://packwing.app",
        "https://github.com/hivepaas/packwing",
        rgb(0x185b42),
    ),
)

@Composable
private fun OtherAppCard(app: OtherApp) {
    Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Row(horizontalArrangement = Arrangement.spacedBy(14.dp)) {
            AppLogo(app.id)
            Column(verticalArrangement = Arrangement.spacedBy(3.dp)) {
                Text(app.id, fontSize = 18.sp, fontWeight = FontWeight.Bold, color = Dusk.text)
                Text(app.what, fontSize = 14.sp, lineHeight = 19.sp, color = Dusk.soft)
                Text(app.more, fontSize = 13.sp, lineHeight = 18.sp, color = Dusk.muted)
            }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Primary(app.visit, app.site, app.tint, Color.White, "about-${app.id}")
            Secondary("GitHub", app.source)
        }
    }
}

/** Each app's icon on its own tile, in its own colors, as the desktop's brands folder has them. */
@Composable
private fun AppLogo(id: String) {
    val tile = Modifier.size(52.dp).clip(RoundedCornerShape(14.dp))
    when (id) {
        "tracewing" -> Box(tile.background(rgb(0x2f55b4)), contentAlignment = Alignment.Center) {
            Icon(painterResource(R.drawable.mark_tracewing), null, tint = Color.White, modifier = Modifier.size(28.dp))
        }
        // The zipper in its soft green, its pull a peach feather.
        else -> Box(
            tile.background(Brush.verticalGradient(listOf(rgb(0x2b8462), rgb(0x185b42)))),
            contentAlignment = Alignment.Center,
        ) {
            Icon(painterResource(R.drawable.logo_zipper), null, tint = rgb(0xcdebdd), modifier = Modifier.size(40.dp))
            Icon(painterResource(R.drawable.logo_feather), null, tint = rgb(0xffe1cc), modifier = Modifier.size(40.dp))
        }
    }
}

/** HivePaaS, told as the desktop tells it: what it is, where it runs, what it does, and where to see it. */
@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun HivePaaSCard() {
    Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
            Box(Modifier.size(52.dp).clip(RoundedCornerShape(14.dp)).background(rgb(0xfbf7f0)), contentAlignment = Alignment.Center) {
                HiveMark()
            }
            Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                    Text("HivePaaS", fontSize = 18.sp, fontWeight = FontWeight.Bold, color = Dusk.text)
                    Text(
                        tr("Open source · Apache-2.0"),
                        Modifier
                            .align(Alignment.CenterVertically)
                            .border(1.dp, Dusk.amber.copy(alpha = 0.6f), CircleShape)
                            .padding(horizontal = 8.dp, vertical = 2.dp),
                        fontSize = 11.sp,
                        fontWeight = FontWeight.SemiBold,
                        color = Dusk.amber,
                    )
                }
                Text(tr("A self-hosted platform for your apps, built on Docker Swarm"), fontSize = 13.sp, lineHeight = 18.sp, color = Dusk.muted)
            }
        }
        Text(
            tr("You might also like HivePaaS, from the same author: an open-source, self-hosted alternative to Heroku, Render and Coolify."),
            fontSize = 14.sp,
            lineHeight = 19.sp,
            color = Dusk.soft,
        )
        Place(
            Icons.Outlined.Dns,
            tr("On your servers"),
            tr("Deploy from Git or a Docker image, with domains and automatic TLS, logs, metrics and scaling across a cluster."),
        )
        Place(
            Icons.Outlined.Laptop,
            tr("On your own computer"),
            tr("Install it on your own computer in place of Docker Desktop or Portainer, and still get full app management on top."),
        )
        FlowRow(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            // Said again each time: in the language in use.
            listOf(
                tr("300+ one-click apps"),
                tr("Deploy on push"),
                tr("Pull request previews"),
                tr("Automatic TLS"),
                tr("Live logs and metrics"),
                tr("Functions"),
            ).forEach { feature ->
                Text(
                    feature,
                    Modifier.clip(CircleShape).background(Dusk.chip).padding(horizontal = 10.dp, vertical = 4.dp),
                    fontSize = 12.sp,
                    color = Dusk.soft,
                )
            }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Primary(tr("Visit hivepaas.com"), "https://hivepaas.com", rgb(0xf49a12), rgb(0x0b0c10), "about-hivepaas")
            Secondary("GitHub", "https://github.com/hivepaas/hivepaas")
        }
    }
}

/** Where HivePaaS runs: an icon, a name and what it does there. */
@Composable
private fun Place(icon: ImageVector, name: String, what: String) {
    Column(
        Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(8.dp))
            .background(Dusk.page)
            .border(1.dp, Dusk.line, RoundedCornerShape(8.dp))
            .padding(horizontal = 12.dp, vertical = 10.dp),
        verticalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Icon(icon, null, tint = Dusk.amber, modifier = Modifier.size(18.dp))
            Text(name, fontSize = 15.sp, fontWeight = FontWeight.SemiBold, color = Dusk.text)
        }
        Text(what, fontSize = 13.sp, lineHeight = 18.sp, color = Dusk.soft)
    }
}

/** HivePaaS's mark: seven cells of a hive in its brown and amber, as the desktop draws it. */
@Composable
private fun HiveMark() {
    val brown = rgb(0x543d2b)
    val amber = rgb(0xf59e0b)
    // Centers in the mark's 36-unit box, and whether each is brown.
    val cells = listOf(
        Triple(12.98f, 9.30f, true), Triple(23.02f, 9.30f, false),
        Triple(7.95f, 18.0f, true), Triple(18.0f, 18.0f, false), Triple(28.05f, 18.0f, false),
        Triple(12.98f, 26.70f, true), Triple(23.02f, 26.70f, false),
    )
    Canvas(Modifier.size(36.dp)) {
        val unit = size.width / 36f
        cells.forEach { (x, y, isBrown) ->
            drawCircle(if (isBrown) brown else amber, radius = 4.3f * unit, center = Offset(x * unit, y * unit))
        }
    }
}
