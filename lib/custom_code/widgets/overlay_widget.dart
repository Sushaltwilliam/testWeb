// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
import 'dart:async';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class OverlayWidget extends StatefulWidget {
  const OverlayWidget({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<OverlayWidget> createState() => _OverlayWidgetState();
}

class _OverlayWidgetState extends State<OverlayWidget> {
  double _currentSize = 40.0;
  Timer? _shrinkTimer;

  @override
  void initState() {
    super.initState();
    _currentSize = widget.width ?? widget.height ?? 40.0;
  }

  // Call this method to temporarily enlarge the overlay (e.g., on notification)
  void showLargeOverlay(
      {double largeSize = 120.0,
      Duration duration = const Duration(seconds: 30)}) {
    setState(() {
      _currentSize = largeSize;
    });
    _shrinkTimer?.cancel();
    _shrinkTimer = Timer(duration, () {
      setState(() {
        _currentSize = widget.width ?? widget.height ?? 40.0;
      });
    });
  }

  @override
  void dispose() {
    _shrinkTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _currentSize,
      height: _currentSize,
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.8),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(Icons.notifications, color: Colors.white),
    );
  }
}


// --- Overlay Persistence Guidance ---
// To ensure the overlay remains after the app is closed from recent tabs, you must:
// 1. Use the flutter_overlay_window plugin (https://pub.dev/packages/flutter_overlay_window)
// 2. Start the overlay as a foreground service (Android):
//    - In your Dart code, use FlutterOverlayWindow.showOverlay() from a background isolate or service.
//    - In AndroidManifest.xml, add:
//         <service android:name="dev.iglu.flutter_overlay_window.OverlayService"
//                  android:exported="false"
//                  android:stopWithTask="false" />
//    - Ensure you request SYSTEM_ALERT_WINDOW and FOREGROUND_SERVICE permissions.
//    - Call FlutterOverlayWindow.showOverlay() from a background/foreground service or after detecting app close.
// 3. For iOS, overlays cannot persist after app kill due to OS restrictions.
// 4. If you want the overlay to relaunch after app kill, consider using a native background service or broadcast receiver to restart the overlay.
//
// Example Dart usage (main.dart or relevant logic):
//   import 'package:flutter_overlay_window/flutter_overlay_window.dart';
//   ...
//   await FlutterOverlayWindow.showOverlay(
//     height: 40,
//     width: 40,
//     alignment: OverlayAlignment.centerLeft,
//     enableDrag: true,
//     flag: OverlayFlag.defaultFlag,
//     overlayTitle: "Overlay",
//     overlayContent: "Overlay is running",
//   );
//
// For advanced persistence, you may need to write custom Android native code to restart the overlay service if the app is killed.
// See flutter_overlay_window documentation and Android service docs for more.

