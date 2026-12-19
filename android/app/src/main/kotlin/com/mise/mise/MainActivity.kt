package com.mise.mise

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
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
