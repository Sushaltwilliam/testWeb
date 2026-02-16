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
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart'
    as permission_handler;

Future enableLocationRequest() async {
  print("print checkLocationAlwaysEnable");
  Location location = new Location();
  bool returnvalue = true;
  bool _serviceEnabled;
  LocationData _locationData;
  _serviceEnabled = await location.serviceEnabled();
  print("print _serviceEnabled: $_serviceEnabled");
  if (!_serviceEnabled) {
    _serviceEnabled = await location.requestService();

    if (!_serviceEnabled) {
      print("print false _serviceEnabled: $_serviceEnabled");
      returnvalue = false;
    }
  } else {
    // check location permission always enable
    PermissionStatus _permissionGranted;
    _permissionGranted = await location.hasPermission();
    print("print _permissionGranted: $_permissionGranted");
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
    }
    print("print _permissionGranted: $_permissionGranted");

    // allow location permission always check

    returnvalue = true;
  }
  print("print true _serviceEnabled: $_serviceEnabled");
}
