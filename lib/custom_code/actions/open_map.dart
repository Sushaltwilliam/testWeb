// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:url_launcher/url_launcher_string.dart';

import 'package:url_launcher/url_launcher.dart' as url_launcher;

Future openMap(String url) async {
  // Add your function code here!
  await url_launcher.launchUrl(Uri.parse(url),
      mode: url_launcher.LaunchMode.inAppWebView);
}
