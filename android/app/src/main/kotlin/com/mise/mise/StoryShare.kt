package com.mise.mise

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.ContentValues
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import androidx.core.content.FileProvider
import java.io.File
import java.io.IOException

/** Sends a story card (a PNG) to Instagram, or saves it in the phone's photos. */
class StoryShare(private val activity: Activity) {
    /**
     * Opens Instagram's story editor, with [sticker] on the picture if there is
     * one. Gives false when Instagram isn't installed.
     */
    fun toInstagram(picture: ByteArray, sticker: ByteArray?, appId: String): Boolean {
        val intent = Intent("com.instagram.share.ADD_TO_STORY").apply {
            setPackage(INSTAGRAM)
            setDataAndType(keepForSharing(picture, "story.png"), PNG)
            putExtra("source_application", appId)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        if (sticker != null) {
            val place = keepForSharing(sticker, "sticker.png")
            intent.putExtra("interactive_asset_uri", place)
            // The intent's own flag covers only the background.
            activity.grantUriPermission(
                INSTAGRAM, place, Intent.FLAG_GRANT_READ_URI_PERMISSION
            )
        }

        return try {
            activity.startActivity(intent)
            true
        } catch (_: ActivityNotFoundException) {
            false
        }
    }

    /**
     * Saves into Pictures/Nush. Before Android 10 this needs a permission we
     * don't ask for, so it gives false there.
     */
    fun save(picture: ByteArray): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) return false

        val details = ContentValues().apply {
            put(MediaStore.Images.Media.DISPLAY_NAME, "nush-${System.currentTimeMillis()}.png")
            put(MediaStore.Images.Media.MIME_TYPE, PNG)
            put(MediaStore.Images.Media.RELATIVE_PATH, "${Environment.DIRECTORY_PICTURES}/Nush")
        }
        val photos = activity.contentResolver
        val place = photos.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, details)
            ?: return false

        return try {
            val file = photos.openOutputStream(place) ?: throw IOException("No stream for $place")
            file.use { it.write(picture) }
            true
        } catch (_: IOException) {
            // Don't leave an empty picture behind.
            photos.delete(place, null, null)
            false
        }
    }

    /** The same files are written over each time, so shared cards don't pile up. */
    private fun keepForSharing(picture: ByteArray, name: String): Uri {
        // The same folder as in res/xml/story_paths.xml.
        val folder = File(activity.cacheDir, "stories").apply { mkdirs() }
        val file = File(folder, name).apply { writeBytes(picture) }

        return FileProvider.getUriForFile(activity, "${activity.packageName}.stories", file)
    }

    private companion object {
        const val INSTAGRAM = "com.instagram.android"
        const val PNG = "image/png"
    }
}
