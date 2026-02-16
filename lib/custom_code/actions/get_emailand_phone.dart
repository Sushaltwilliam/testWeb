// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:account_picker/account_picker.dart';
import 'dart:async';

Future<String> getEmailandPhone(
  BuildContext context,
  String type,
) async {
  // Add your function code here!
  if (type == "email") {
    final EmailResult? emailResult = await AccountPicker.emailHint();
    if (emailResult != null) {
      return emailResult.email;
    } else {
      return "";
    }
  } else {
    final String? phone = await AccountPicker.phoneHint();
    if (phone != null) {
      return phone;
    } else {
      return "";
    }
  }
}
