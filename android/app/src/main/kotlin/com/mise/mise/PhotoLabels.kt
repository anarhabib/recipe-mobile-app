package com.mise.mise

import android.graphics.BitmapFactory
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.label.ImageLabeling
import com.google.mlkit.vision.label.defaults.ImageLabelerOptions

/**
 * Names what is in a photo with Google's ML Kit, on the phone itself. The model
 * is a part of Google Play services, so it adds almost nothing to the app.
 */
object PhotoLabels {
    /** The app decides itself how sure is sure enough (food_labels.dart). */
    private const val LEAST_SURE = 0.2f

    /**
     * Gives the names with how sure ML Kit is, or null when it can't tell, such as
     * on a phone without Google services.
     */
    fun of(jpeg: ByteArray, answer: (Map<String, Double>?) -> Unit) {
        val photo = BitmapFactory.decodeByteArray(jpeg, 0, jpeg.size) ?: return answer(null)
        val options = ImageLabelerOptions.Builder().setConfidenceThreshold(LEAST_SURE).build()
        val labeler = ImageLabeling.getClient(options)

        labeler.process(InputImage.fromBitmap(photo, 0))
            .addOnSuccessListener { labels ->
                answer(labels.associate { it.text to it.confidence.toDouble() })
            }
            .addOnFailureListener { answer(null) }
            .addOnCompleteListener { labeler.close() }
    }
}
