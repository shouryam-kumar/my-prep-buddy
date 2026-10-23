package com.exam_prep.my_prep_buddy

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.content.Intent
import android.provider.Settings
import android.text.TextUtils
import android.content.Context
import android.media.AudioManager

class MainActivity : FlutterActivity() {
    private val CHANNEL = "exam_prep_os/focus_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "checkAccessibilityPermission" -> {
                    result.success(isAccessibilityServiceEnabled(context))
                }
                "openAccessibilitySettings" -> {
                    val intent = Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS)
                    startActivity(intent)
                    result.success(true)
                }
                "startStrictFocus" -> {
                    val apps = call.argument<List<String>>("blockedApps") ?: emptyList()
                    FocusAccessibilityService.blockedPackages = apps.toSet()
                    FocusAccessibilityService.isStrictFocusActive = true
                    result.success(true)
                }
                "stopStrictFocus" -> {
                    FocusAccessibilityService.isStrictFocusActive = false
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
        
        handleIntent(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        this.intent = intent
        handleIntent(intent)
    }

    private fun handleIntent(intent: Intent?) {
        val blockedApp = intent?.getStringExtra("blocked_app")
        if (blockedApp != null) {
            intent.removeExtra("blocked_app")
            flutterEngine?.dartExecutor?.binaryMessenger?.let { messenger ->
                MethodChannel(messenger, CHANNEL).invokeMethod("onAppBlocked", blockedApp)
            }
        }
    }

    private fun isAccessibilityServiceEnabled(context: Context): Boolean {
        var accessibilityEnabled = 0
        val service = "${context.packageName}/${FocusAccessibilityService::class.java.canonicalName}"
        
        try {
            accessibilityEnabled = Settings.Secure.getInt(
                context.applicationContext.contentResolver,
                android.provider.Settings.Secure.ACCESSIBILITY_ENABLED
            )
        } catch (e: Settings.SettingNotFoundException) {
            return false
        }
        
        if (accessibilityEnabled == 1) {
            val settingValue = Settings.Secure.getString(
                context.applicationContext.contentResolver,
                Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES
            )
            if (settingValue != null) {
                val split = TextUtils.SimpleStringSplitter(':')
                split.setString(settingValue)
                while (split.hasNext()) {
                    val accessibilityService = split.next()
                    if (accessibilityService.equals(service, ignoreCase = true)) {
                        return true
                    }
                }
            }
        }
        return false
    }
}
