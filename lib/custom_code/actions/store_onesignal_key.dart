// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:onesignal_flutter/onesignal_flutter.dart';

Future storeOnesignalKey(String? appId) async {
  // Add your function code here!
  print('Executing onesignalAction...\n');
  OneSignal.initialize(appId!);
  print('OneSignal initialized...\n');
  OneSignal.User.pushSubscription.addObserver((state) {
    print(OneSignal.User.pushSubscription.optedIn);
    print(OneSignal.User.pushSubscription.id);
    print(OneSignal.User.pushSubscription.token);
    print(state.current.jsonRepresentation());
    FFAppState().update(() {
      FFAppState().OnesignalAppId = OneSignal.User.pushSubscription.id ?? '';
    });
  });
  print(OneSignal.User.pushSubscription.id);
}
