package com.semja.partner

import android.app.*
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.IBinder
import android.util.Log
import androidx.core.app.NotificationCompat
import java.util.concurrent.Executors

class OverlayBackgroundService : Service() {
    private val CHANNEL_ID = "OverlayServiceChannel"
    private val NOTIFICATION_ID = 12345
    private val executor = Executors.newSingleThreadExecutor()
    private var isServiceStarted = false

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        Log.d("OverlayBackgroundService", "Service created")
        startForegroundService()
    }

    private fun startForegroundService() {
        createNotificationChannel()
        
        val notificationIntent = packageManager.getLaunchIntentForPackage(packageName)?.apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_NEW_TASK
        }
        
        val pendingIntent = PendingIntent.getActivity(
            this,
            0,
            notificationIntent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        
        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("Semja Partner")
            .setContentText("Running in background")
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentIntent(pendingIntent)
            .setOngoing(true)
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setCategory(Notification.CATEGORY_SERVICE)
            .build()
        
        startForeground(NOTIFICATION_ID, notification)
    }
    
    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val serviceChannel = NotificationChannel(
                CHANNEL_ID,
                "Overlay Service Channel",
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = "Channel for Overlay Service"
                setShowBadge(false)
                lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            }
            
            val manager = getSystemService(NotificationManager::class.java)
            manager.createNotificationChannel(serviceChannel)
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        Log.d("OverlayBackgroundService", "Service started")
        
        if (!isServiceStarted) {
            isServiceStarted = true
            startForegroundService()
        }
        
        // Restart the overlay if needed
        if (intent?.action == "RESTART_OVERLAY") {
            // Send broadcast to Flutter to recreate overlay
            val restartIntent = Intent("com.semja.partner.RESTART_OVERLAY")
            sendBroadcast(restartIntent)
            
            // Schedule a restart in case the broadcast wasn't received
            scheduleRestart()
        }
        
        // Return START_STICKY to ensure the service restarts if killed
        return START_STICKY
    }
    
    private fun scheduleRestart() {
        executor.execute {
            try {
                Thread.sleep(1000) // Wait for 1 second
                val restartIntent = Intent(applicationContext, OverlayBackgroundService::class.java).apply {
                    action = "RESTART_OVERLAY"
                }
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    startForegroundService(restartIntent)
                } else {
                    startService(restartIntent)
                }
            } catch (e: Exception) {
                Log.e("OverlayBackgroundService", "Error in scheduleRestart", e)
            }
        }
    }

    override fun onTaskRemoved(rootIntent: Intent?) {
        super.onTaskRemoved(rootIntent)
        Log.d("OverlayBackgroundService", "Task removed")
        
        // Restart the service if it's removed from recent tasks
        val restartServiceIntent = Intent(applicationContext, OverlayBackgroundService::class.java).apply {
            action = "RESTART_OVERLAY"
        }
        
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startForegroundService(restartServiceIntent)
        } else {
            startService(restartServiceIntent)
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        Log.d("OverlayBackgroundService", "Service destroyed")
        
        // Restart the service if it's destroyed
        val restartServiceIntent = Intent(applicationContext, OverlayBackgroundService::class.java).apply {
            action = "RESTART_OVERLAY"
        }
        
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startForegroundService(restartServiceIntent)
        } else {
            startService(restartServiceIntent)
        }
    }
}