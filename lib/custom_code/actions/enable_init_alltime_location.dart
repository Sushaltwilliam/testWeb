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
import 'package:permission_handler/permission_handler.dart';
import 'package:semja_partner/book_ride/location_always_on/location_always_on_widget.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

Future enableInitAlltimeLocation(BuildContext context) async {
  // Add your function code here!
  bool alltimePermission = await checkAlltimeLocation();
  if (!alltimePermission) {
    await showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      enableDrag: false,
      useSafeArea: true,
      context: context,
      builder: (context) {
        return WebViewAware(
          child: GestureDetector(
            child: Padding(
              padding: MediaQuery.viewInsetsOf(context),
              child: LocationAlwaysOnWidget(),
            ),
          ),
        );
      },
    );
  }
}

Future<bool> checkAlltimeLocation() async {
  if (!isWeb) {
    Location location = new Location();
    bool _serviceEnabled;

    _serviceEnabled = await location.serviceEnabled();
    print('Service enabled: $_serviceEnabled');
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        return false;
      } else {
        var status = await Permission.locationAlways.status;
        print('Location status: $status');
        if (status.isDenied) {
          return false;
        } else if (status.isPermanentlyDenied) {
          return false;
        } else {
          return true;
        }
      }
    } else {
      var status = await Permission.locationAlways.status;
      print('Location status: $status');
      if (status.isDenied) {
        return false;
      } else if (status.isPermanentlyDenied) {
        return false;
      } else {
        return true;
      }
    }
  } else {
    return true;
  }
}
