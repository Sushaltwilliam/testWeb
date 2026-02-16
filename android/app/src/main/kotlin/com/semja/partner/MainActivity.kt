package com.semja.partner

import android.app.ActivityManager
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import android.util.Log
import androidx.annotation.RequiresApi
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.semja.partner/overlay"
    private val EVENT_CHANNEL = "com.semja.partner/overlay_events"
    private var eventSink: EventChannel.EventSink? = null
    private val TAG = "MainActivity"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Method channel for overlay control
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isServiceRunning" -> {
                    result.success(isServiceRunning(OverlayBackgroundService::class.java))
                }
                "openOverlaySettings" -> {
                    try {
                        val intent = Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION)
                        intent.data = Uri.parse("package:$packageName")
                        startActivity(intent)
                        result.success(true)
                    } catch (e: Exception) {
                        Log.e(TAG, "Error opening overlay settings", e)
                        result.error("SETTINGS_ERROR", "Failed to open overlay settings", e.message)
                    }
                }
                "startBackgroundService" -> {
                    try {
                        val intent = Intent(this, OverlayBackgroundService::class.java).apply {
                            action = "RESTART_OVERLAY"
                        }
                        
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            startForegroundService(intent)
                        } else {
                            startService(intent)
                        }
                        result.success(true)
                    } catch (e: Exception) {
                        Log.e(TAG, "Error starting service", e)
                        result.error("SERVICE_ERROR", "Failed to start service", e.message)
                    }
                }
                "requestIgnoreBatteryOptimization" -> {
                    try {
                        val packageName = packageName
                        val pm = getSystemService(POWER_SERVICE) as PowerManager
                        if (!pm.isIgnoringBatteryOptimizations(packageName)) {
                            val intent = Intent().apply {
                                action = Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS
                                data = Uri.parse("package:$packageName")
                            }
                            startActivity(intent)
                        }
                        result.success(null)
                    } catch (e: Exception) {
                        Log.e(TAG, "Error requesting battery optimization", e)
                        result.error("BATTERY_OPT_ERROR", "Failed to request battery optimization", e.message)
                    }
                }
                else -> result.notImplemented()
            }
        }

        // Event channel for overlay events
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                    Log.d(TAG, "EventChannel listener registered")
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                    Log.d(TAG, "EventChannel listener unregistered")
                }
            }
        )

        // Broadcast receiver for overlay restart events
        val filter = android.content.IntentFilter("com.semja.partner.RESTART_OVERLAY")
        val receiver = object : android.content.BroadcastReceiver() {
            override fun onReceive(context: android.content.Context?, intent: android.content.Intent?) {
                if (intent?.action == "com.semja.partner.RESTART_OVERLAY") {
                    Log.d(TAG, "Received RESTART_OVERLAY broadcast")
                    eventSink?.success("RESTART_OVERLAY")
                }
            }
        }
        
        // Register the receiver with a high priority
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(receiver, filter, ContextCompat.RECEIVER_NOT_EXPORTED)
        } else {
            registerReceiver(receiver, filter)
        }
        
        // Start the service when the app launches
        startService(Intent(this, OverlayBackgroundService::class.java).apply {
            action = "RESTART_OVERLAY"
        })
    }
    
    override fun onResume() {
        super.onResume()
        // Ensure service is running when app comes to foreground
        startService(Intent(this, OverlayBackgroundService::class.java).apply {
            action = "RESTART_OVERLAY"
        })
    }
    
    private fun isServiceRunning(serviceClass: Class<*>): Boolean {
        val activityManager = getSystemService(ACTIVITY_SERVICE) as ActivityManager
        @Suppress("DEPRECATION")
        return activityManager.getRunningServices(Integer.MAX_VALUE).any { 
            it.service.className == serviceClass.name 
        }
    }
}