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

import 'index.dart'; // Imports other custom actions

Future<bool> documentTypeValidation(
  String? value,
  String? type,
) async {
  // Add your function code here!
  if (type == 'vehiclenumber') {
    // regex for AA11AA111 or AA11A1111
    RegExp regex = new RegExp(r"^[A-Za-z]{2}\d{2}[A-Za-z]{1,2}\d{4}$");
    if (regex.hasMatch(value!)) {
      return true;
    } else {
      return false;
    }
  } else if (type == 'rcbook') {
    RegExp regex = new RegExp(r"^[A-Za-z]{2}\d{2}[A-Za-z]{1,2}\d{4}$");
    if (regex.hasMatch(value!)) {
      return true;
    } else {
      return false;
    }
  } else if (type == 'licence') {
    // validate licence number AA1111111111111
    //  RegExp regex = new RegExp(r"^[A-Za-z]{2}\d{13}$");
    // if (regex.hasMatch(value!)) {
    //   return true;
    // } else {
    //   return true;
    // }
    return true;
  } else if (type == 'pancard') {
    RegExp regex = new RegExp(r"^[A-Za-z]{5}\d{4}[A-Za-z]{1}$");
    if (regex.hasMatch(value!)) {
      return true;
    } else {
      return false;
    }
  } else if (type == 'gst') {
    // RegExp regex = new RegExp(r"^[A-Za-z]{5}\d{4}[A-Za-z]{1}$");
    // if (regex.hasMatch(value!)) {
    //   return true;
    // } else {
    //   return false;
    // }
    RegExp regex =
        RegExp(r"^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$");
    if (regex.hasMatch(value!)) {
      print('Valid input');
      return true;
    } else {
      print('Invalid input');
      return false;
    }
  }

  return true;
}
