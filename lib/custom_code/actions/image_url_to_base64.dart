// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:http/http.dart' as http;
import 'dart:convert';

Future imageUrlToBase64() async {
  // Add your function code here!
  final id = FFAppState().DriverId;
  final model = 'driver.master';
  final String imageUrl =
      'https://erp.semja.in/web/image?model=${model}&id=${id}&field=image';
  final response = await http.get(Uri.parse(imageUrl));
  if (response.statusCode == 200) {
    FFAppState().update(() {
      FFAppState().profileBase64 = base64Encode(response.bodyBytes);
    });
  } else {}
}
