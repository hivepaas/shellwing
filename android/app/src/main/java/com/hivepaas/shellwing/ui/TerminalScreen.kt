package com.hivepaas.shellwing.ui

import android.content.ClipboardManager
import android.os.Build
import android.view.InputDevice
import android.view.inputmethod.InputMethodManager
import androidx.compose.foundation.background
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.platform.LocalHapticFeedback
import androidx.compose.ui.hapticfeedback.HapticFeedbackType
import androidx.compose.material.icons.filled.Code
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.isImeVisible
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.material.icons.filled.Close
import androidx.compose.material3.AssistChip
import androidx.compose.material3.InputChip
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import com.hivepaas.shellwing.core.EnvRow
import com.hivepaas.shellwing.core.NoteRow
import com.hivepaas.shellwing.core.SnippetRow
import kotlinx.coroutines.launch
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.consumeWindowInsets
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.KeyboardArrowLeft
import androidx.compose.material.icons.filled.KeyboardArrowRight
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.material.icons.filled.MoreVert
import androidx.compose.material.icons.outlined.Keyboard
import androidx.compose.material.icons.outlined.Lightbulb
import androidx.compose.material3.Badge
import androidx.compose.material3.BadgedBox
import androidx.compose.material.icons.outlined.KeyboardHide
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import com.hivepaas.shellwing.AppModel
import com.hivepaas.shellwing.SessionModel
import com.hivepaas.shellwing.core.Key
import com.hivepaas.shellwing.core.KeepShell
import com.hivepaas.shellwing.core.OnDisconnectWay
import com.hivepaas.shellwing.core.SessionStatus
import com.hivepaas.shellwing.said
import com.hivepaas.shellwing.statusWord
import com.hivepaas.shellwing.tr

/** A session: the terminal, why it ended or when it tries again, the keys a phone lacks. Full screen, or [embedded] beside the host list on a tablet. */
@OptIn(ExperimentalMaterial3Api::class, ExperimentalLayoutApi::class)
@Composable
fun TerminalScreen(
    model: AppModel,
    session: SessionModel,
    onBack: () -> Unit,
    onOpen: (Screen) -> Unit,
    embedded: Boolean = false,
) {
    val context = LocalContext.current
    var typing by remember { mutableStateOf(true) }
    var menu by remember { mutableStateOf(false) }
    var view by remember { mutableStateOf<TerminalView?>(null) }
    var sheet by remember { mutableStateOf<Sheet?>(null) }
    // Keeping the shell, as it was suggested when its sheet opened (marked lost or not).
    var keepHint by remember { mutableStateOf<KeepShell?>(null) }
    var running by remember { mutableStateOf<SnippetRow?>(null) }
    val scope = rememberCoroutineScope()
    val prefs = model.prefs
    val say: (String?) -> Unit = { it?.let { said -> session.notice = said } }
    // The window wider than tall: held sideways, a phone or a tablet. The
    // header then takes one line, and the keys one row: the height it has
    // least of. The configuration's size is the window's, the keyboard's
    // part too, so the keyboard coming up does not make a tablet held
    // upright look sideways.
    val config = LocalConfiguration.current
    val sideways = config.screenWidthDp > config.screenHeightDp

    // The terminal gone (closed from its tab, or left): its keyboard with it,
    // through the window's root, still attached when the terminal is not.
    val root = LocalView.current
    DisposableEffect(Unit) {
        onDispose {
            context.getSystemService(InputMethodManager::class.java)?.hideSoftInputFromWindow(root.windowToken, 0)
        }
    }

    // A selection copied: on the clipboard. Android 13 and later say so themselves.
    LaunchedEffect(session.copied) {
        val text = session.copied ?: return@LaunchedEffect
        copy(context, session.spec, text)
        session.copied = null
        if (Build.VERSION.SDK_INT < 33) say(tr("Copied."))
    }

    // With Close as the setting, a session that ended goes, and its screen with it.
    LaunchedEffect(session.status) {
        if (session.status == SessionStatus.CLOSED && model.onDisconnect == OnDisconnectWay.CLOSE) {
            model.close(session)
            onBack()
        }
    }

    Scaffold(
        topBar = {
            TopAppBar(
                colors = TopAppBarDefaults.topAppBarColors(containerColor = Dusk.chrome),
                // Embedded, the session tabs above it are under the status bar already.
                windowInsets = if (embedded) WindowInsets(0) else TopAppBarDefaults.windowInsets,
                expandedHeight = if (sideways) 40.dp else TopAppBarDefaults.TopAppBarExpandedHeight,
                navigationIcon = {
                    // Beside the host list on a tablet: nothing to go back to.
                    if (!embedded) IconButton(onClick = onBack) { Icon(Icons.AutoMirrored.Filled.ArrowBack, tr("Hosts")) }
                },
                title = {
                    // Under the host's name: the title its shell set, or how it stands.
                    val sub = if (session.status == SessionStatus.CONNECTED) session.title else statusWord(session.status)
                    if (sideways) {
                        // The name, then the rest in brackets, on one line.
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Dot(statusColor(session.status))
                            Spacer(Modifier.width(8.dp))
                            Text(session.spec, fontSize = 16.sp, maxLines = 1)
                            Spacer(Modifier.width(6.dp))
                            Text(
                                "($sub)", fontSize = 13.sp, color = Dusk.muted, maxLines = 1,
                                overflow = TextOverflow.Ellipsis, modifier = Modifier.weight(1f, fill = false),
                            )
                        }
                    } else {
                        Column {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Dot(statusColor(session.status))
                                Spacer(Modifier.width(8.dp))
                                Text(session.spec, fontSize = 18.sp)
                            }
                            Text(sub, fontSize = 13.sp, color = Dusk.muted, maxLines = 1)
                        }
                    }
                },
                actions = {
                    // Where the host does not keep the shell: a phone loses connections in the background.
                    session.keepShell?.let { hint ->
                        // Narrower than a button, and close to the menu: the two read as one group.
                        IconButton(
                            onClick = {
                                keepHint = hint
                                session.keepShellRead()
                                sheet = Sheet.KeepShell
                            },
                            modifier = Modifier.width(32.dp).offset(x = 6.dp),
                        ) {
                            BadgedBox(badge = { if (hint.lost) Badge(containerColor = Dusk.bad) }) {
                                Icon(Icons.Outlined.Lightbulb, tr("Keep the shell on the host (tmux)"), tint = Dusk.amber)
                            }
                        }
                    }
                    IconButton(
                        onClick = { menu = true },
                        modifier = if (session.keepShell != null) Modifier.width(36.dp) else Modifier,
                    ) { Icon(Icons.Filled.MoreVert, tr("Actions")) }
                    DropdownMenu(expanded = menu, onDismissRequest = { menu = false }) {
                        DropdownMenuItem(text = { Text(tr("Paste")) }, onClick = {
                            menu = false
                            val clip = context.getSystemService(ClipboardManager::class.java)?.primaryClip
                            clip?.getItemAt(0)?.coerceToText(context)?.toString()?.let { session.paste(it) }
                        })
                        DropdownMenuItem(text = { Text(tr("Back to the bottom")) }, onClick = {
                            menu = false
                            session.scrollToBottom()
                        })
                        if (session.status == SessionStatus.CONNECTED) {
                            for ((label, which) in listOf(
                                tr("Files (SFTP)…") to null,
                                tr("Snippets…") to Sheet.Snippets,
                                tr("Load an environment…") to Sheet.Environments,
                                tr("Notes…") to Sheet.Notes,
                                tr("Place a config file…") to Sheet.Place,
                                tr("Install a key on this host…") to Sheet.InstallKey,
                            )) {
                                DropdownMenuItem(text = { Text(label) }, onClick = {
                                    menu = false
                                    if (which != null) sheet = which else onOpen(Screen.Files(session.id))
                                })
                            }
                        }
                        if (!session.isLive) {
                            DropdownMenuItem(text = { Text(tr("Connect again")) }, onClick = {
                                menu = false
                                session.reconnect()
                            })
                        }
                        DropdownMenuItem(text = { Text(tr("Close")) }, onClick = {
                            menu = false
                            model.close(session)
                            onBack()
                        })
                    }
                },
            )
        },
    ) { pad ->
        // The bar's padding counted as given: the keyboard's (which takes in
        // the navigation bar) and the keys row's own then add only the rest,
        // not the navigation bar's height again above the keyboard.
        Column(Modifier.fillMaxSize().padding(pad).consumeWindowInsets(pad).imePadding().background(Dusk.page)) {
            if (session.placed.isNotEmpty() || session.envs.isNotEmpty()) {
                Badges(session, onPlaced = { keep, path ->
                    val core = model.core
                    val handle = session.handle
                    if (core != null && handle != null) {
                        scope.launch {
                            try {
                                if (keep) {
                                    core.keepPlaced(handle, path)
                                    say(tr("{path} stays when the session ends.", "path" to path))
                                } else {
                                    core.removePlaced(handle, path)
                                    say(tr("{path} taken away.", "path" to path))
                                }
                            } catch (e: Exception) {
                                say(e.said())
                            }
                            session.changed()
                        }
                    }
                })
            }
            AndroidView(
                factory = { ctx ->
                    TerminalView(ctx) { focused -> typing = focused }.also {
                        it.fontSize = prefs.getFloat(TerminalView.SIZE_KEY, TerminalView.DEFAULT_SIZE)
                        it.onFontSize = { size -> prefs.edit().putFloat(TerminalView.SIZE_KEY, size).apply() }
                        view = it
                        it.post { it.showKeyboard() }
                    }
                },
                update = {
                    it.model = session
                    it.frame = session.frame
                },
                modifier = Modifier.weight(1f).fillMaxWidth(),
            )

            session.notice?.let { said ->
                Bar(said, Dusk.surface, Dusk.text) { TextButton(onClick = { session.notice = null }) { Text(tr("OK")) } }
            }
            if (session.heldBack.isNotEmpty()) {
                HeldBackBar(session) {
                    val core = model.core ?: return@HeldBackBar
                    runCatching { session.allowHeldBack(core) }.onFailure {
                        session.notice = tr("Not allowed: {e}", "e" to it.said())
                    }
                }
            }
            session.offer?.let { offer ->
                Bar(tr("Save {offer} in the vault? It is tried first next time.", "offer" to offer), Color(0xff3a2a14), Color(0xfffde68a)) {
                    TextButton(onClick = { session.dismissOffer() }) { Text(tr("Not now"), color = Color(0xfffde68a)) }
                    Button(
                        onClick = {
                            runCatching { session.keepOffer() }.onFailure {
                                session.notice = tr("Not saved: {error}", "error" to it.said())
                            }
                        },
                        colors = ButtonDefaults.buttonColors(containerColor = Dusk.amber, contentColor = Color(0xff241703)),
                    ) { Text(tr("Save")) }
                }
            }
            val retrying = session.retrying
            if (retrying != null) {
                Bar(
                    tr(
                        "Connection lost. Trying again in {seconds} s (attempt {attempt} of {attempts}).",
                        "seconds" to "${retrying.seconds}", "attempt" to "${retrying.attempt}",
                        "attempts" to "${retrying.attempts}",
                    ),
                    Dusk.surface, Color(0xfffdba74),
                ) {
                    TextButton(onClick = { session.stopRetrying() }) { Text(tr("Stop")) }
                    TextButton(onClick = { session.reconnect() }) { Text(tr("Connect again")) }
                }
            } else if (!session.isLive) {
                Bar(session.ended ?: statusWord(session.status), Dusk.surface, Dusk.soft) {
                    TextButton(onClick = { session.reconnect() }) { Text(tr("Connect again")) }
                }
            }

            // A keyboard attached has the keys the row stands in for, unless
            // the on-screen one is up anyway. Asked again when the
            // configuration changes, as it does when a keyboard comes or goes.
            val keyboard = remember(config) { keyboardAttached() }
            if (!keyboard || WindowInsets.isImeVisible) {
                KeysRow(session, typing = typing, oneRow = sideways, onSnippets = { sheet = Sheet.Snippets }, onKeyboard = {
                    val v = view ?: return@KeysRow
                    if (typing) v.hideKeyboard() else v.showKeyboard()
                })
            }
        }
    }

    sheet?.let { which ->
        val close = { sheet = null }
        ModalBottomSheet(onDismissRequest = close, sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = which == Sheet.InstallKey)) {
            when (which) {
                Sheet.Snippets -> {
                    Heading(tr("Snippets"), Modifier.padding(16.dp))
                    SnippetsList(model, session.spec) { s -> close(); running = s }
                }
                Sheet.Environments -> {
                    Heading(tr("Load an environment"), Modifier.padding(16.dp))
                    EnvironmentsPick(model) { e ->
                        close()
                        val core = model.core
                        val handle = session.handle
                        say(
                            if (core == null || handle == null) tr("Not connected.")
                            else runCatching { core.loadEnv(handle, e.id) }.exceptionOrNull()?.said(),
                        )
                    }
                }
                Sheet.Notes -> {
                    var reading by remember { mutableStateOf<NoteRow?>(null) }
                    val note = reading
                    if (note == null) {
                        Heading(tr("Notes"), Modifier.padding(16.dp))
                        NotesList(model, session.spec) { reading = it }
                    } else {
                        NoteReader(model, note, session, onDone = close)
                    }
                }
                Sheet.Place -> PlaceConfig(model, session) { said -> close(); say(said) }
                Sheet.InstallKey -> InstallKey(model, session) { said -> close(); say(said) }
                Sheet.KeepShell -> keepHint?.let { hint ->
                    KeepShellSheet(model, session, hint) { said -> close(); say(said) }
                }
            }
        }
    }
    running?.let { s -> RunSnippet(model, s, session) { said -> running = null; say(said) } }
}

/** What opens over a session from its menu. */
private enum class Sheet { Snippets, Environments, Notes, Place, InstallKey, KeepShell }

@Composable
private fun EnvironmentsPick(model: AppModel, onPick: (EnvRow) -> Unit) {
    val envs = remember { model.core?.environments() ?: emptyList() }
    Library(empty = if (envs.isEmpty()) tr("No environments yet: variables kept in the vault, loaded into a session's shell without showing their values.") else null) {
        items(envs.size) { i -> Item(envs[i].name, envs[i].names.joinToString(" "), mono = true, onClick = { onPick(envs[i]) }) }
    }
}

/**
 * The environments loaded into the shell (✕ unloads one), and the config
 * files placed until the session ends (kept, or taken away, from their menu).
 */
@Composable
private fun Badges(session: SessionModel, onPlaced: (keep: Boolean, path: String) -> Unit) {
    Row(
        Modifier.fillMaxWidth().horizontalScroll(rememberScrollState()).padding(horizontal = 10.dp, vertical = 6.dp),
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        for (p in session.placed) {
            var menu by remember { mutableStateOf(false) }
            Box {
                AssistChip(
                    onClick = { menu = true },
                    label = { Text(p.name) },
                    modifier = Modifier.semantics { contentDescription = tr("{name}, placed until the session ends", "name" to p.name) },
                )
                DropdownMenu(expanded = menu, onDismissRequest = { menu = false }) {
                    DropdownMenuItem(text = { Text(tr("Keep it there")) }, onClick = { menu = false; onPlaced(true, p.path) })
                    DropdownMenuItem(text = { Text(tr("Take it away now"), color = Dusk.bad) }, onClick = { menu = false; onPlaced(false, p.path) })
                }
            }
        }
        for (e in session.envs) {
            InputChip(
                selected = true,
                onClick = { session.unload(e.id) },
                label = { Text("ENV ${e.name}", fontFamily = FontFamily.Monospace, fontSize = 12.sp) },
                trailingIcon = { Icon(Icons.Filled.Close, tr("Unload {name}", "name" to e.name), modifier = Modifier.size(16.dp)) },
            )
        }
    }
}

/**
 * What a collection's hosts asked to do, which the connection went without:
 * set by whoever may edit the collection, so it is read before it is allowed.
 */
@Composable
private fun HeldBackBar(session: SessionModel, onAllow: () -> Unit) {
    val (background, color) = Color(0xff3a2a14) to Color(0xfffde68a)
    Column(
        Modifier.fillMaxWidth().background(background).padding(start = 14.dp, end = 6.dp, top = 8.dp, bottom = 6.dp),
    ) {
        Text(
            tr("Connected without what these hosts of an organization's collection ask. Whoever may edit the collection sets it, and it acts on this device: allow it only if you trust them."),
            color = color, fontSize = 14.sp,
        )
        for (h in session.heldBack) {
            Text(h.name, color = color, fontSize = 14.sp, fontWeight = FontWeight.SemiBold, modifier = Modifier.padding(top = 6.dp))
            for (item in h.items) {
                Text("• $item", color = Dusk.soft, fontSize = 13.sp, modifier = Modifier.padding(start = 10.dp))
            }
        }
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.End) {
            TextButton(onClick = { session.dismissHeldBack() }) { Text(tr("Not now"), color = color) }
            OutlinedButton(onClick = onAllow) { Text(tr("Allow and reconnect"), color = color) }
        }
    }
}

@Composable
private fun Bar(text: String, background: Color, color: Color, actions: @Composable () -> Unit) {
    Row(
        Modifier.fillMaxWidth().background(background).padding(start = 14.dp, end = 6.dp, top = 6.dp, bottom = 6.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(text, color = color, fontSize = 14.sp, modifier = Modifier.weight(1f))
        actions()
    }
}

/**
 * A keyboard with letters is attached (Bluetooth, USB, a Chromebook's own).
 * Asked of the devices rather than the configuration, which says "qwerty"
 * on some devices that have none (the emulator does).
 */
private fun keyboardAttached(): Boolean = InputDevice.getDeviceIds().any { id ->
    val device = InputDevice.getDevice(id) ?: return@any false
    !device.isVirtual && device.keyboardType == InputDevice.KEYBOARD_TYPE_ALPHABETIC &&
        device.supportsSource(InputDevice.SOURCE_KEYBOARD)
}

/**
 * The keys a phone's keyboard lacks: Esc, Tab, Ctrl and Alt (held for the
 * next key), the arrows (held: Home and End, Page Up and Page Down), a few
 * symbols, the session's snippets. On two rows, or on one when [oneRow]
 * (held sideways), which leaves the terminal the height it has least of.
 */
@Composable
private fun KeysRow(
    session: SessionModel,
    typing: Boolean,
    oneRow: Boolean,
    onSnippets: () -> Unit,
    onKeyboard: () -> Unit,
) {
    // Esc, Tab, the modifiers held for the next key, and the arrows.
    val moving: @Composable RowScope.() -> Unit = {
        KeyButton("Esc") { session.press(Key.Escape) }
        KeyButton("Tab") { session.press(Key.Tab) }
        KeyButton("Ctrl", on = session.ctrl) { session.ctrl = !session.ctrl }
        KeyButton("Alt", on = session.alt) { session.alt = !session.alt }
        KeyButton(icon = Icons.Filled.KeyboardArrowLeft, label = tr("Left"), onLongClick = { session.press(Key.Home) }) {
            session.press(Key.Left)
        }
        KeyButton(icon = Icons.Filled.KeyboardArrowUp, label = tr("Up"), onLongClick = { session.press(Key.PageUp) }) {
            session.press(Key.Up)
        }
        KeyButton(icon = Icons.Filled.KeyboardArrowDown, label = tr("Down"), onLongClick = { session.press(Key.PageDown) }) {
            session.press(Key.Down)
        }
        KeyButton(icon = Icons.Filled.KeyboardArrowRight, label = tr("Right"), onLongClick = { session.press(Key.End) }) {
            session.press(Key.Right)
        }
    }
    // The symbols shells use most, Snippets, and the keyboard's own key.
    val typed: @Composable RowScope.() -> Unit = {
        for (c in listOf("|", "~", "/", "-", "_", ":")) KeyButton(c, mono = true) { session.type(c) }
        KeyButton(icon = Icons.Filled.Code, label = tr("Snippets"), tint = Dusk.accent, onClick = onSnippets)
        KeyButton(
            icon = if (typing) Icons.Outlined.KeyboardHide else Icons.Outlined.Keyboard,
            label = if (typing) tr("Hide the keyboard") else tr("Show the keyboard"),
            accent = true,
            onClick = onKeyboard,
        )
    }
    Column(
        Modifier.fillMaxWidth().background(Dusk.chrome)
            .padding(horizontal = 6.dp, vertical = if (oneRow) 5.dp else 8.dp)
            .navigationBarsPadding(),
        verticalArrangement = Arrangement.spacedBy(5.dp),
    ) {
        if (oneRow) {
            Row(horizontalArrangement = Arrangement.spacedBy(5.dp)) {
                moving()
                typed()
            }
        } else {
            Row(horizontalArrangement = Arrangement.spacedBy(5.dp)) { moving() }
            Row(horizontalArrangement = Arrangement.spacedBy(5.dp)) { typed() }
        }
    }
}

/** A key of the row; held, [onLongClick] if it has one, with a tick. */
@OptIn(ExperimentalFoundationApi::class)
@Composable
private fun RowScope.KeyButton(
    text: String? = null,
    icon: ImageVector? = null,
    label: String? = null,
    on: Boolean = false,
    mono: Boolean = false,
    accent: Boolean = false,
    tint: Color? = null,
    onLongClick: (() -> Unit)? = null,
    onClick: () -> Unit,
) {
    val shape = RoundedCornerShape(10.dp)
    val haptics = LocalHapticFeedback.current
    val bg = when {
        accent -> Dusk.accent
        on -> Dusk.accentContainer
        else -> Dusk.button
    }
    val fg = tint ?: when {
        accent -> Dusk.onAccent
        on -> Dusk.onAccentContainer
        else -> Dusk.text
    }
    Box(
        Modifier.weight(1f).height(44.dp).clip(shape).background(bg)
            .then(if (on) Modifier.border(1.dp, Dusk.accent, shape) else Modifier)
            .combinedClickable(
                role = Role.Button,
                onClick = onClick,
                onLongClick = onLongClick?.let { held ->
                    {
                        haptics.performHapticFeedback(HapticFeedbackType.LongPress)
                        held()
                    }
                },
            ),
        contentAlignment = Alignment.Center,
    ) {
        if (icon != null) {
            Icon(icon, label, tint = fg)
        } else {
            Text(
                text ?: "",
                color = fg,
                fontSize = if (mono) 15.sp else 14.sp,
                fontWeight = FontWeight.Medium,
                fontFamily = if (mono) FontFamily.Monospace else FontFamily.Default,
            )
        }
    }
}
