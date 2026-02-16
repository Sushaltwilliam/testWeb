// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:location/location.dart';

Future<bool> checkAppLocationEnable() async {
  // Add your function code here!
  Location location = new Location();
  bool _serviceEnabled;

  _serviceEnabled = await location.serviceEnabled();
  return _serviceEnabled;
}
