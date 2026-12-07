package com.hivepaas.shellwing.ui

import android.os.Build
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.ContentCopy
import androidx.compose.material3.Button
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.hivepaas.shellwing.AppModel
import com.hivepaas.shellwing.SessionModel
import com.hivepaas.shellwing.core.KeepShell
import com.hivepaas.shellwing.core.SessionStatus
import com.hivepaas.shellwing.said
import com.hivepaas.shellwing.tr

/**
 * Keeping the shell on the host, suggested from the session's bar (as the
 * iOS app does): why, tmux turned on for the host in a tap, how to install
 * it on the host's system (copied, or typed into the shell to run), the
 * other programs that do it, and not suggesting it for the host again.
 */
@Composable
fun KeepShellSheet(model: AppModel, session: SessionModel, hint: KeepShell, onDone: (String?) -> Unit) {
    val context = LocalContext.current
    var problem by remember { mutableStateOf<String?>(null) }
    val connected = session.status == SessionStatus.CONNECTED

    fun copied(text: String) {
        copy(context, "command", text)
        if (Build.VERSION.SDK_INT < 33) onDone(tr("Copied."))
    }

    Column(
        Modifier.verticalScroll(rememberScrollState()).padding(start = 16.dp, end = 16.dp, bottom = 24.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp),
    ) {
        Heading(tr("Keep the shell on the host (tmux)"))
        if (hint.lost) {
            Text(
                tr("The connection was lost: the shell it opened again is a new one, and what ran in the old one has stopped."),
                fontSize = 14.sp, color = Dusk.amber,
            )
        }
        Hint(tr("In tmux, a connection made again finds the same shell, its programs still running: the phone may lose it in the background. tmux has to be on the host; without it, the shell is as usual."))
        if (hint.canTurnOn) {
            Button(onClick = {
                val core = model.core ?: return@Button
                try {
                    session.keepShellOn(core)
                    onDone(tr("From the next connection, {host} opens in tmux.", "host" to session.spec))
                } catch (e: Exception) {
                    problem = e.said()
                }
            }) { Text(tr("Turn it on for this host")) }
        } else if (hint.runsACommand) {
            Hint(tr("This host runs a command after connecting: add tmux to it in the host's settings."))
        }
        problem?.let { Text(it, color = Dusk.bad) }

        HorizontalDivider(color = Dusk.line)
        Heading(tr("Install tmux"))
        Hint(
            if (hint.systemKnown) tr("On {host}, with its package manager:", "host" to session.spec)
            else tr("On the host, as its system installs it:"),
        )
        for (line in hint.installs) {
            Command(line.systems, line.command, onCopy = { copied(line.command) })
        }
        if (connected) {
            // Typed, not run: the person reads it (and its sudo) first.
            TextButton(onClick = {
                session.paste(hint.installs.first().command)
                onDone(tr("Typed into the shell: press Enter to run it."))
            }) {
                Text(
                    if (hint.systemKnown) tr("Type it into the shell")
                    else tr("Type the first one into the shell"),
                )
            }
        }

        HorizontalDivider(color = Dusk.line)
        Heading(tr("Or another program"))
        Hint(tr("Put its command in the host's Run after connecting."))
        for (other in hint.others) {
            Command(other.name, other.command, onCopy = { copied(other.command) })
        }

        HorizontalDivider(color = Dusk.line)
        TextButton(onClick = {
            try {
                session.hideKeepShell()
                onDone(null)
            } catch (e: Exception) {
                problem = e.said()
            }
        }) { Text(tr("Don't suggest it for this host"), color = Dusk.muted) }
    }
}

/** A command to copy, under what it is for. */
@Composable
private fun Command(label: String, command: String, onCopy: () -> Unit) {
    Column(Modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(2.dp)) {
        Text(label, fontSize = 13.sp, color = Dusk.muted)
        Row(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(8.dp)).background(Dusk.page).padding(start = 12.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(command, fontFamily = FontFamily.Monospace, fontSize = 14.sp, modifier = Modifier.weight(1f))
            IconButton(onClick = onCopy) { Icon(Icons.Outlined.ContentCopy, tr("Copy")) }
        }
    }
}
