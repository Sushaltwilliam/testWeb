// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:url_launcher/url_launcher.dart';

Future shareTowhatsApp(
  BuildContext context,
  String? number,
  String? content,
) async {
  // Add your function code here!
  final phone = Uri.encodeFull(number!);
  final text = Uri.encodeFull(content!);
  final url = 'whatsapp://send?phone=$phone&text=$text';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw Exception('Failed to launch WhatsApp');
  }
}
