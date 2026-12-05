package com.hivepaas.shellwing

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import com.hivepaas.shellwing.core.DocumentTrees
import com.hivepaas.shellwing.core.MobileException
import java.io.FileNotFoundException

/**
 * Folders the system lends the app (the Storage Access Framework): one is
 * chosen in the system's folder picker, which gives its address
 * (`content://…/tree/…`) and lets the app keep using it. The core syncs in
 * one through here, as in a folder on disk: `shellwing/format.json` and
 * `shellwing/records/…`, which another app (Syncthing, Nextcloud) keeps in
 * step with the other devices.
 *
 * A provider finds a file only among its folder's children, so what each
 * folder held when last listed is kept: the core lists `records` at each
 * sync, then reads the ones that changed.
 */
class Folders(context: Context) : DocumentTrees {
    private val resolver = context.applicationContext.contentResolver

    /** Each folder's children as last seen, by `tree|path`: name to document id. */
    private val seen = HashMap<String, MutableMap<String, String>>()

    @Synchronized
    override fun list(tree: String, path: String): List<String> = reaching {
        val t = Uri.parse(tree)
        val dir = folder(t, tree, path.segments(), make = false) ?: return@reaching emptyList()
        children(t, tree, path, dir, fresh = true).keys.toList()
    }

    @Synchronized
    override fun read(tree: String, path: String): ByteArray? = reaching {
        val t = Uri.parse(tree)
        val (dirPath, name) = path.dirAndName()
        val dir = folder(t, tree, dirPath.segments(), make = false) ?: return@reaching null
        for (fresh in listOf(false, true)) {
            val id = child(t, tree, dirPath, dir, name, fresh) ?: continue
            try {
                return@reaching resolver.openInputStream(DocumentsContract.buildDocumentUriUsingTree(t, id))?.use { it.readBytes() }
            } catch (_: FileNotFoundException) {
                // Replaced by the sync app since it was seen: look again.
            }
        }
        null
    }

    @Synchronized
    override fun write(tree: String, path: String, data: ByteArray) = reaching {
        val t = Uri.parse(tree)
        val (dirPath, name) = path.dirAndName()
        val dir = folder(t, tree, dirPath.segments(), make = true)!!
        // Written aside, then renamed into place, so the sync app never
        // copies half of one (names starting with a dot are not the vault's).
        val aside = ".$name.tmp"
        child(t, tree, dirPath, dir, aside, fresh = false)?.let { delete(t, it) }
        val tmp = DocumentsContract.createDocument(resolver, doc(t, dir), "application/octet-stream", aside)
            ?: throw MobileException.Failed(tr("shellwing may not use that folder."))
        resolver.openOutputStream(tmp, "wt")?.use { it.write(data) }
            ?: throw MobileException.Failed(tr("shellwing may not use that folder."))
        // A rename does not replace: the old one goes first. One the sync
        // app made since the last listing makes the rename take another
        // name (`x (1)`): that one goes, and it is renamed again.
        child(t, tree, dirPath, dir, name, fresh = false)?.let { delete(t, it) }
        var placed = DocumentsContract.renameDocument(resolver, tmp, name) ?: tmp
        if (nameOf(placed) != name) {
            child(t, tree, dirPath, dir, name, fresh = true)?.let { delete(t, it) }
            placed = DocumentsContract.renameDocument(resolver, placed, name) ?: placed
        }
        children(t, tree, dirPath, dir, fresh = false).apply {
            remove(aside)
            put(name, DocumentsContract.getDocumentId(placed))
        }
        Unit
    }

    @Synchronized
    override fun remove(tree: String, path: String) = reaching {
        val t = Uri.parse(tree)
        val (dirPath, name) = path.dirAndName()
        val dir = folder(t, tree, dirPath.segments(), make = false) ?: return@reaching
        (child(t, tree, dirPath, dir, name, fresh = false) ?: child(t, tree, dirPath, dir, name, fresh = true))
            ?.let { delete(t, it) }
        children(t, tree, dirPath, dir, fresh = false).remove(name)
        Unit
    }

    private fun nameOf(d: Uri): String? =
        resolver.query(d, arrayOf(Document.COLUMN_DISPLAY_NAME), null, null, null)?.use { c ->
            if (c.moveToFirst()) c.getString(0) else null
        }

    /** The folder at `segments` under the tree's own, made on the way if `make`; null: not there. */
    private fun folder(t: Uri, tree: String, segments: List<String>, make: Boolean): String? {
        var id = DocumentsContract.getTreeDocumentId(t)
        var path = ""
        for (s in segments) {
            id = child(t, tree, path, id, s, fresh = false)
                ?: child(t, tree, path, id, s, fresh = true)
                ?: if (make) {
                    val made = DocumentsContract.createDocument(resolver, doc(t, id), Document.MIME_TYPE_DIR, s)
                        ?: throw MobileException.Failed(tr("shellwing may not use that folder."))
                    DocumentsContract.getDocumentId(made).also { children(t, tree, path, id, fresh = false)[s] = it }
                } else {
                    return null
                }
            path = if (path.isEmpty()) s else "$path/$s"
        }
        return id
    }

    /** `name`'s id in the folder at `path` (document `dir`): as last seen, or listed again if `fresh`. */
    private fun child(t: Uri, tree: String, path: String, dir: String, name: String, fresh: Boolean): String? {
        val kids = children(t, tree, path, dir, fresh = false)
        if (!fresh) return kids[name]
        return children(t, tree, path, dir, fresh = true)[name]
    }

    /** The folder's children, listed again if `fresh` or never seen. */
    private fun children(t: Uri, tree: String, path: String, dir: String, fresh: Boolean): MutableMap<String, String> {
        val key = "$tree|$path"
        if (!fresh) seen[key]?.let { return it }
        val kids = HashMap<String, String>()
        resolver.query(
            DocumentsContract.buildChildDocumentsUriUsingTree(t, dir),
            arrayOf(Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME), null, null, null,
        )?.use { c ->
            while (c.moveToNext()) kids[c.getString(1)] = c.getString(0)
        }
        seen[key] = kids
        return kids
    }

    private fun delete(t: Uri, id: String) {
        try {
            DocumentsContract.deleteDocument(resolver, doc(t, id))
        } catch (_: FileNotFoundException) {
            // Gone already.
        }
    }

    private fun doc(t: Uri, id: String) = DocumentsContract.buildDocumentUriUsingTree(t, id)

    /** `work`, its failures as the core takes them. */
    private inline fun <T> reaching(work: () -> T): T = try {
        work()
    } catch (e: MobileException) {
        throw e
    } catch (_: SecurityException) {
        // Taken back (in the system's settings, or the folder is gone).
        seen.clear()
        throw MobileException.Failed(tr("shellwing may not use that folder."))
    } catch (e: Exception) {
        seen.clear()
        throw MobileException.Failed(e.said())
    }

    companion object {
        private const val ACCESS = Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION

        /** Whether the place's folder is one the system lent, not a path. */
        fun lent(path: String) = path.startsWith("content://")

        /** Keeps the access the picker gave to `uri` past this run of the app. */
        fun keep(context: Context, uri: Uri) {
            context.contentResolver.takePersistableUriPermission(uri, ACCESS)
        }

        /** Gives the access to the folder at `path` back, once nothing syncs there. */
        fun giveBack(context: Context, path: String) {
            if (!lent(path)) return
            try {
                context.contentResolver.releasePersistableUriPermission(Uri.parse(path), ACCESS)
            } catch (_: SecurityException) {
                // Not held any more.
            }
        }

        /** How the folder at `path` is named: `primary:Documents/Sync` gives `Documents/Sync`. */
        fun name(path: String): String {
            if (!lent(path)) return path
            val id = try {
                DocumentsContract.getTreeDocumentId(Uri.parse(path))
            } catch (_: IllegalArgumentException) {
                return path
            }
            return id.substringAfter(':').ifEmpty { id }
        }
    }
}

/** `a/b/c` as `a/b` and `c`. */
private fun String.dirAndName(): Pair<String, String> {
    val at = lastIndexOf('/')
    return if (at < 0) "" to this else substring(0, at) to substring(at + 1)
}

private fun String.segments(): List<String> = split('/').filter { it.isNotEmpty() }
