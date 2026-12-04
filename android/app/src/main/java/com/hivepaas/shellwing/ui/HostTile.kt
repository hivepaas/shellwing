package com.hivepaas.shellwing.ui

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.GridItemSpan
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.outlined.Search
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.graphics.vector.PathParser
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardCapitalization
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.hivepaas.shellwing.core.HostIconRow
import com.hivepaas.shellwing.core.IconSet
import com.hivepaas.shellwing.core.SystemSeenRow
import com.hivepaas.shellwing.core.hostIcons
import com.hivepaas.shellwing.core.hostInitials
import com.hivepaas.shellwing.tr
import kotlin.math.max
import kotlin.math.roundToInt

/** A shape of a host icon: path data in a 24 by 24 box, filled, else stroked [stroke] wide. */
internal class IconPart(val d: String, val stroke: Float)

/**
 * The app's host icons (`crates/core/src/host_icons.rs`), by id: drawn from
 * the desktop's SVGs (scripts/host_icons_android.py), their colors those
 * that read on a tile's dark ground. As the iOS app has them
 * (ios/Shellwing/HostTile.swift).
 */
object HostIcons {
    /** A tile's ground, uncolored: Dusk.button. */
    private const val GROUND = 0x2f3641u
    val all: List<HostIconRow> by lazy { hostIcons(GROUND) }
    val byId: Map<String, HostIconRow> by lazy { buildMap { for (r in all) putIfAbsent(r.id, r) } }
    private val vectors = HashMap<String, ImageVector?>()

    /** What a search finds: by id or by what it is called. */
    fun matching(query: String): List<HostIconRow> {
        val q = query.trim().lowercase()
        if (q.isEmpty()) return all
        return all.filter { q in it.id || q in it.label.lowercase() }
    }

    /** Its image, drawn black for a tint; null: none here. On the main thread. */
    fun vector(id: String): ImageVector? = vectors.getOrPut(id) {
        val parts = hostIconShapes[id] ?: return@getOrPut null
        ImageVector.Builder(
            name = id, defaultWidth = 24.dp, defaultHeight = 24.dp, viewportWidth = 24f, viewportHeight = 24f,
        ).apply {
            for (p in parts) {
                val nodes = PathParser().parsePathString(p.d).toNodes()
                if (p.stroke > 0f) {
                    addPath(
                        nodes, stroke = SolidColor(Color.Black), strokeLineWidth = p.stroke,
                        strokeLineCap = StrokeCap.Round, strokeLineJoin = StrokeJoin.Round,
                    )
                } else {
                    addPath(nodes, fill = SolidColor(Color.Black))
                }
            }
        }.build()
    }
}

/**
 * A host's tile, as the desktop's host list draws it: its icon, else its
 * initials, on its color if it has one; a mark keeps its own color where
 * that reads. Its sizes are those of a 36 tile, scaled: the letters do not
 * grow with the system's font size, which would not fit them.
 */
@Composable
fun HostTile(
    name: String,
    /** An id of [HostIcons]; null: the initials. */
    icon: String?,
    /** The host's color, else its group's: `0xrrggbb`. */
    color: UInt?,
    size: Dp = 36.dp,
    /** Chosen, in a picker. */
    ring: Boolean = false,
) {
    val scale = size.value / 36f
    val shape = RoundedCornerShape((10 * scale).roundToInt().dp)
    val fg = color?.let { rgb(it) } ?: Dusk.soft
    val row = icon?.let { HostIcons.byId[it] }
    val own = row?.color?.let { rgb(it) } ?: fg
    val density = LocalDensity.current
    fun fixed(points: Float) = with(density) { points.dp.toSp() }
    Box(
        Modifier.size(size).clip(shape)
            .background(color?.let { rgb(it).copy(alpha = 0.18f) } ?: Dusk.button)
            .then(if (ring) Modifier.border(2.dp, Dusk.accent, shape) else Modifier),
        contentAlignment = Alignment.Center,
    ) {
        val text = row?.text
        val vector = row?.let { HostIcons.vector(it.id) }
        when {
            // A provider's name, set in bold: two letters as large as
            // initials, three a little smaller.
            text != null -> Text(
                text, color = own, maxLines = 1, fontWeight = FontWeight.Bold,
                fontSize = fixed(max((if (text.length > 2) 12.5f else 14f) * scale, 7.5f)),
            )
            vector != null -> Icon(vector, null, tint = own, modifier = Modifier.size((24 * scale).roundToInt().dp))
            else -> Text(
                hostInitials(name), color = fg, maxLines = 1, fontWeight = FontWeight.SemiBold,
                fontSize = fixed(max(13f * scale, 9.5f)),
            )
        }
    }
}

/**
 * The host's icon in its editor: the one chosen, else the system it was
 * seen running ([seen]: null, not asked yet); a tap opens the app's set.
 */
@Composable
fun HostIconField(icon: String?, name: String, seen: SystemSeenRow?, color: UInt?, onChange: () -> Unit) {
    val seenIcon = seen?.system?.let { HostIcons.byId[it] }
    val chosen = icon?.let { HostIcons.byId[it] }
    val (title, note) = when {
        chosen != null -> chosen.label to tr("Chosen here: the host is not asked which system it runs.")
        seenIcon != null -> tr("Automatic: {system}", "system" to seenIcon.label) to
            tr("Seen on the host, which is asked again at most once a day.")
        seen != null -> tr("Automatic") to
            tr("The host would not say which system it runs. It is asked again at most once a day.")
        else -> tr("Automatic") to tr("Shows the system the host runs, once it has connected.")
    }
    Row(
        Modifier.fillMaxWidth().heightIn(min = 56.dp).clip(RoundedCornerShape(8.dp))
            .clickable(onClick = onChange).padding(vertical = 8.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        HostTile(name, chosen?.id ?: seenIcon?.id, color)
        Spacer(Modifier.width(12.dp))
        Column(Modifier.weight(1f)) {
            Text(tr("Icon"), fontSize = 16.sp)
            Text(title, fontSize = 14.sp, color = Dusk.soft)
            Text(note, fontSize = 13.sp, color = Dusk.muted)
        }
        Spacer(Modifier.width(8.dp))
        Text(tr("Change"), color = Dusk.accent, fontSize = 14.sp)
    }
}

/**
 * The app's icons, systems' then providers' then themes', narrowed by what
 * is typed; Automatic leaves the tile to the system the host runs. Takes
 * the screen, as the theme picker does.
 */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HostIconPicker(icon: String?, name: String, color: UInt?, onBack: () -> Unit, onPick: (String?) -> Unit) {
    var query by remember { mutableStateOf("") }
    val shown = HostIcons.matching(query)
    val sets = listOf(IconSet.SYSTEM to tr("Systems"), IconSet.CLOUD to tr("Cloud"), IconSet.THEME to tr("Themes"))
    Scaffold(
        topBar = {
            TopAppBar(
                navigationIcon = { IconButton(onClick = onBack) { Icon(Icons.AutoMirrored.Filled.ArrowBack, tr("Cancel")) } },
                title = { Text(tr("Icon")) },
            )
        },
    ) { pad ->
        LazyVerticalGrid(
            GridCells.Adaptive(76.dp),
            Modifier.fillMaxSize().padding(pad),
            contentPadding = PaddingValues(16.dp),
            verticalArrangement = Arrangement.spacedBy(6.dp),
            horizontalArrangement = Arrangement.spacedBy(4.dp),
        ) {
            item(span = { GridItemSpan(maxLineSpan) }) {
                OutlinedTextField(
                    value = query, onValueChange = { query = it },
                    placeholder = { Text(tr("Search icons")) },
                    leadingIcon = { Icon(Icons.Outlined.Search, null) },
                    singleLine = true,
                    keyboardOptions = KeyboardOptions(
                        capitalization = KeyboardCapitalization.None, autoCorrectEnabled = false,
                    ),
                    modifier = Modifier.fillMaxWidth(),
                )
            }
            item(span = { GridItemSpan(maxLineSpan) }) {
                Row(
                    Modifier.fillMaxWidth().padding(top = 8.dp).height(48.dp).clip(RoundedCornerShape(10.dp))
                        .background(if (icon == null) Dusk.accentContainer else Dusk.surface)
                        .clickable(role = Role.RadioButton) { onPick(null) }
                        .semantics { selected = icon == null }
                        .padding(horizontal = 14.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Text(tr("Automatic"), fontSize = 16.sp, modifier = Modifier.weight(1f))
                    if (icon == null) Icon(Icons.Filled.Check, null, tint = Dusk.accent)
                }
            }
            for ((set, title) in sets) {
                val icons = shown.filter { it.set == set }
                if (icons.isEmpty()) continue
                item(span = { GridItemSpan(maxLineSpan) }) {
                    Text(
                        title, fontSize = 12.sp, fontWeight = FontWeight.SemiBold, color = Dusk.muted,
                        modifier = Modifier.padding(top = 12.dp, bottom = 2.dp),
                    )
                }
                items(icons, key = { it.id }) { i -> IconCell(i, name, color, icon == i.id) { onPick(i.id) } }
            }
            if (shown.isEmpty()) {
                item(span = { GridItemSpan(maxLineSpan) }) {
                    Text(tr("No icon matches."), color = Dusk.muted, modifier = Modifier.padding(top = 12.dp))
                }
            }
        }
    }
}

@Composable
private fun IconCell(i: HostIconRow, name: String, color: UInt?, on: Boolean, onClick: () -> Unit) {
    Column(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(8.dp))
            .background(if (on) Dusk.accentContainer else Color.Transparent)
            .clickable(role = Role.RadioButton, onClick = onClick)
            .semantics {
                selected = on
                contentDescription = i.label
            }
            .padding(vertical = 6.dp, horizontal = 2.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(5.dp),
    ) {
        HostTile(name, i.id, color, ring = on)
        Text(i.label, fontSize = 11.sp, color = Dusk.soft, maxLines = 1, overflow = TextOverflow.Ellipsis)
    }
}
