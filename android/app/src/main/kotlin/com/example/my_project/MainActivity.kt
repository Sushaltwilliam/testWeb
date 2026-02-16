package com.semja.partner

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel

class MainDriverActivity: FlutterActivity() {
    private val CHANNEL = "app.lifecycle"
    private var eventSink: EventChannel.EventSink? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                }
            }
        )
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        eventSink?.success("onCreate")
    }

    override fun onStart() {
        super.onStart()
        eventSink?.success("onStart")
    }

    override fun onResume() {
        super.onResume()
        eventSink?.success("onResume")
    }

    override fun onPause() {
        eventSink?.success("onPause")
        super.onPause()
    }

    override fun onStop() {
        eventSink?.success("onStop")
        super.onStop()
    }

    override fun onRestart() {
        super.onRestart()
        eventSink?.success("onRestart")
    }

    override fun onDestroy() {
        eventSink?.success("onDestroy")
        super.onDestroy()
    }
}
