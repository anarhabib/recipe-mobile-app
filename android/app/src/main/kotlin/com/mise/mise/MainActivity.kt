package com.mise.mise

import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // Android 12 and newer fade their start screen out, so the logo would
        // blink. The first Flutter frame shows the same picture: just swap.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            splashScreen.setOnExitAnimationListener { it.remove() }
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val alarm = TimerAlarm(applicationContext)
        // The same name as in lib/features/cooking/data/timer_alarm.dart.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "nush/timer_alarm")
            .setMethodCallHandler { call, result ->
                if (call.method == "ring") {
                    alarm.ring()
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }
}
