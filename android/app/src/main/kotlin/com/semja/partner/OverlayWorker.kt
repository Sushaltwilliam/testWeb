// package com.semja.partner

// import android.content.Context
// import android.content.Intent
// import androidx.work.Worker
// import androidx.work.WorkerParameters
// import flutter.overlay.window.flutter_overlay_window.OverlayService

// class OverlayWorker(
//     context: Context,
//     params: WorkerParameters
// ) : Worker(context, params) {
    
//     override fun doWork(): Result {
//         // Start or ensure overlay service is running
//         val intent = Intent(applicationContext, OverlayService::class.java)
//         applicationContext.startService(intent)
        
//         return Result.success()
//     }
// }
