// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:geolocator/geolocator.dart';
import 'dart:io';

Future<bool> checkGBSEnabledorNot(BuildContext context) async {
  // check the GPS is enable or not when is unenable show the alert dialogue
  if (Platform.isAndroid || Platform.isIOS) {
    bool isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isLocationServiceEnabled) {
      showDialog(
          builder: (context) => AlertDialog(
                title: Text('GPS is disabled'),
                content: Text(
                    'Your GPS seems to be disabled, do you want to enable it?'),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cancel')),
                  TextButton(
                      // on pressed open the gps setting add the lisioner
                      onPressed: () => Geolocator.openLocationSettings(),
                      child: Text('Open Settings')),
                ],
              ),
          context: context);

      return false;
    }
    return true;
  } else {
    return true;
  }
}
