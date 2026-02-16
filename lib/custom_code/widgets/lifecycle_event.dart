// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import 'package:flutter/services.dart';
import 'package:localstore/localstore.dart';
import '/custom_code/actions/index.dart' as actions;

class LifecycleEvent extends StatefulWidget {
  const LifecycleEvent({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<LifecycleEvent> createState() => _LifecycleEventState();
}

class _LifecycleEventState extends State<LifecycleEvent> {
  static const eventChannel = EventChannel('app.lifecycle');
  void _onEvent(dynamic event) async {
    print('Received event: $event');
    final db = Localstore.instance;
    await db
        .collection('your_collection')
        .doc("lifecycle")
        .set({"status": event.toString()});
    if (event.toString() == "onPause") {
      if (FFAppState().drivercargostatus) {
        // await actions.showOverlay(context);
      }
    } else if (event.toString() == "onStop") {
      if (FFAppState().drivercargostatus) {
        // await actions.showOverlay(context);
      }
    } else if (event.toString() == "onResume") {
      if (FFAppState().drivercargostatus) {
        // await actions.closeOverlay();
      }
    } else if (event.toString() == "onDestroy") {
      if (FFAppState().drivercargostatus) {
        // await actions.showOverlay(context);
      }
    }
  }

  void _onError(Object error) {
    print('Received error: ${error.toString()}');
  }

  void setdefault() async {
    final db = Localstore.instance;
    await db
        .collection('your_collection')
        .doc("lifecycle")
        .set({"status": "onResume"});
    await actions.closeOverlay();
  }

  @override
  void initState() {
    super.initState();
    eventChannel.receiveBroadcastStream().listen(_onEvent, onError: _onError);
    setdefault();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
