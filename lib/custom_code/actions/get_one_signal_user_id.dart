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

Future<String?> getOneSignalUserId(String appId) async {
  OneSignal.initialize(appId);
  print(OneSignal.User.pushSubscription.id);

  // if null call function to get user id
  // if not null return user id
  if (OneSignal.User.pushSubscription.id == null) {
    getOneSignalUserId(appId);
  } else {
    return OneSignal.User.pushSubscription.id!;
  }
}
