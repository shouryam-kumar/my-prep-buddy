package com.exam_prep.my_prep_buddy

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.content.Context
import android.media.AudioManager
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager

class MainActivity : FlutterActivity() {
    // Device feedback for the app: vibration and the ringer mode.
    private val CHANNEL = "exam_prep_os/device"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                // A short tap from the vibration motor (answer feedback). Flutter's
                // haptics follow the phone's touch-feedback setting, often off.
                "vibrate" -> {
                    val strong = call.argument<Boolean>("strong") ?: false
                    val vibrator = if (Build.VERSION.SDK_INT >= 31) {
                        (getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager).defaultVibrator
                    } else {
                        @Suppress("DEPRECATION")
                        getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
                    }
                    if (vibrator.hasVibrator()) {
                        if (Build.VERSION.SDK_INT >= 29) {
                            vibrator.vibrate(VibrationEffect.createPredefined(
                                if (strong) VibrationEffect.EFFECT_HEAVY_CLICK else VibrationEffect.EFFECT_CLICK))
                        } else if (Build.VERSION.SDK_INT >= 26) {
                            vibrator.vibrate(VibrationEffect.createOneShot(if (strong) 40L else 20L, VibrationEffect.DEFAULT_AMPLITUDE))
                        } else {
                            @Suppress("DEPRECATION")
                            vibrator.vibrate(if (strong) 40L else 20L)
                        }
                    }
                    result.success(true)
                }
                // 0 silent, 1 vibrate, 2 normal: feedback sounds play only on normal.
                "ringerMode" -> {
                    val audio = getSystemService(Context.AUDIO_SERVICE) as AudioManager
                    result.success(audio.ringerMode)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }
}
