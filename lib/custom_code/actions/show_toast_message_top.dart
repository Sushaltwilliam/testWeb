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

// import 'package:fl_toast/fl_toast.dart';
import 'package:fluttertoast/fluttertoast.dart';

Future showToastMessageTop(
  BuildContext context,
  String? message,
  String? type,
  int? duration,
) async {
  FToast fToast;
  fToast = FToast();
  fToast.init(context);
  String webUrl = FFAppConstants.weburl;
  // Add your function code here!
  Widget toast = Container(
    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade400,
          blurRadius: 5.0,
          spreadRadius: 2.0,
        ),
      ],
      borderRadius: BorderRadius.circular(12.0),
      color: type == "success" ? Colors.white : Colors.red,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.network(
          "https://$webUrl/web/binary/company_logo",
          height: 25.0,
          width: 25.0,
        ),
        SizedBox(
          width: 12.0,
        ),
        // break the text into multiple lines
        Flexible(
          child: Text(
            message!,
            style: TextStyle(
              color: type == "success" ? Colors.black : Colors.white,
            ),
          ),
        ),
      ],
    ),
  );

  // toast message with logo
  fToast.showToast(
    child: toast,
    gravity: ToastGravity.BOTTOM,
    toastDuration: Duration(seconds: duration!),
  );
}
