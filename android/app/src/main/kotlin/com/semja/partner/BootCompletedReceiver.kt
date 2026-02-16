package com.semja.partner

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log

class BootCompletedReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        if (intent?.action == Intent.ACTION_BOOT_COMPLETED || 
            intent?.action == "android.intent.action.QUICKBOOT_POWERON" ||
            intent?.action == "com.htc.intent.action.QUICKBOOT_POWERON") {
            
            Log.d("BootCompletedReceiver", "Device booted, starting overlay service")
            
            // Start the overlay service with a delay to ensure system is ready
            android.os.Handler().postDelayed({
                try {
                    val serviceIntent = Intent(context, OverlayBackgroundService::class.java).apply {
                        action = "RESTART_OVERLAY"
                        // Add any necessary extras here
                    }
                    
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        context.startForegroundService(serviceIntent)
                    } else {
                        context.startService(serviceIntent)
                    }
                    
                    Log.d("BootCompletedReceiver", "Service start command sent")
                } catch (e: Exception) {
                    Log.e("BootCompletedReceiver", "Error starting service", e)
                    // Try again after a delay if first attempt fails
                    android.os.Handler().postDelayed({
                        try {
                            val retryIntent = Intent(context, OverlayBackgroundService::class.java).apply {
                                action = "RESTART_OVERLAY"
                            }
                            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                context.startForegroundService(retryIntent)
                            } else {
                                context.startService(retryIntent)
                            }
                        } catch (e2: Exception) {
                            Log.e("BootCompletedReceiver", "Retry failed", e2)
                        }
                    }, 10000) // Retry after 10 seconds
                }
            }, 5000) // Initial delay of 5 seconds
        }
    }
}