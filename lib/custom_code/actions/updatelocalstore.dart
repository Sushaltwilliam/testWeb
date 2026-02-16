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

import 'package:localstore/localstore.dart';

Future updatelocalstore(
  String? authtoken,
  int? driverid,
  String? language,
) async {
  // Add your function code here!
  final db = Localstore.instance;
  await db.collection('your_collection').doc("driver").set({
    'authtoken': authtoken,
    'id': driverid,
    'language': language,
    "status": "onResume"
  });
  final item = await db.collection('your_collection').doc('driver').get();
  print("Bookingdata data1" + item.toString());
}
