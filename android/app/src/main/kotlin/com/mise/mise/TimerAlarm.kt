package com.mise.mise

import android.content.Context
import android.media.Ringtone
import android.media.RingtoneManager
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager

/** The sound and vibration when a cooking step's time is up. */
class TimerAlarm(private val context: Context) {
    // Kept, so the sound isn't cleaned up while it plays.
    private var sound: Ringtone? = null

    /** Plays the phone's notification sound, which is quiet in silent mode, and vibrates. */
    fun ring() {
        sound?.stop()
        val uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
        sound = RingtoneManager.getRingtone(context, uri)?.also { it.play() }

        vibrate()
    }

    private fun vibrate() {
        val vibrator = findVibrator()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vibrator.vibrate(VibrationEffect.createWaveform(PATTERN, NO_REPEAT))
        } else {
            @Suppress("DEPRECATION")
            vibrator.vibrate(PATTERN, NO_REPEAT)
        }
    }

    private fun findVibrator(): Vibrator {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            return context.getSystemService(VibratorManager::class.java).defaultVibrator
        }

        @Suppress("DEPRECATION")
        return context.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
    }

    private companion object {
        /** Milliseconds: wait, buzz, pause, buzz, pause, buzz. */
        val PATTERN = longArrayOf(0, 500, 250, 500, 250, 500)
        const val NO_REPEAT = -1
    }
}
