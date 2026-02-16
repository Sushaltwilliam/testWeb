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

import 'package:flutter_fgbg/flutter_fgbg.dart';
import 'package:localstore/localstore.dart';

Future background() async {
  final db = Localstore.instance;
  await db
      .collection('your_collection')
      .doc("driver")
      .set({'authtoken': "", 'id': 0, 'language': "", "status": "onStop"});
  final item = await db.collection('your_collection').doc('driver').get();
  print("driver id Bookingdata data1" + item.toString());
  // Add your function code here!
  // FFAppState().update(() {
  //   FFAppState().backgroundSTS = "foreground";
  // });
  // FGBGEvents.stream.listen((event) {
  //   print('nav $event'); // FGBGType.foreground or FGBGType.background
  //   FFAppState().update(() {
  //     FFAppState().backgroundSTS =
  //         event == FGBGType.foreground ? "foreground" : "background";
  //   });
  //   print(FFAppState().backgroundSTS);
  // });
}
