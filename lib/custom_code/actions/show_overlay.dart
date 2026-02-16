// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

import 'package:flutter_overlay_window/flutter_overlay_window.dart';

Future showOverlay(BuildContext context) async {
  // print('showing overlay');
  // print(await FlutterOverlayWindow.isActive());
  if (await FlutterOverlayWindow.isActive()) return;
  // print('showing overlay1');
  await FlutterOverlayWindow.showOverlay(
    enableDrag: true,
    overlayTitle: "",
    overlayContent: 'Waiting For Orders...',
    alignment: OverlayAlignment.topLeft,
    flag: OverlayFlag.defaultFlag,
    visibility: NotificationVisibility.visibilityPublic,
    positionGravity: PositionGravity.none,
    height: 180,
    width: 180,
    startPosition: const OverlayPosition(0, 20),
  );
}
