package com.exam_prep.my_prep_buddy

import android.accessibilityservice.AccessibilityService
import android.content.Intent
import android.view.accessibility.AccessibilityEvent
import android.util.Log

class FocusAccessibilityService : AccessibilityService() {

    companion object {
        private const val TAG = "FocusAccessibilitySvc"
        var isStrictFocusActive: Boolean = false
        var blockedPackages: Set<String> = emptySet()
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (!isStrictFocusActive || event == null) return

        if (event.eventType == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
            val packageName = event.packageName?.toString()
            if (packageName != null && blockedPackages.contains(packageName)) {
                Log.d(TAG, "Blocked package launched: $packageName, redirecting back to app.")
                
                // Redirect back to our app
                val intent = packageManager.getLaunchIntentForPackage(this.packageName)
                if (intent != null) {
                    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    intent.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP)
                    intent.putExtra("blocked_app", packageName)
                    startActivity(intent)
                }
            }
        }
    }

    override fun onInterrupt() {
        Log.d(TAG, "Accessibility Service Interrupted")
    }
}
