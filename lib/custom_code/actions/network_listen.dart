// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;

import 'dart:core';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';

Future networkListen(BuildContext context) async {
  // final listener =
  //     InternetConnection().onStatusChange.listen((InternetStatus status) {
  //   print("status");
  //   print(status);
  //   if (status == InternetStatus.disconnected) {
  //     context.pushNamed('NoInterNet');
  //   }
  // });
  // StreamSubscription<List<ConnectivityResult>> subscription = Connectivity()
  //     .onConnectivityChanged
  //     .listen((List<ConnectivityResult> result) {
  //   // Received changes in available connectivity types!
  //   if (result == ConnectivityResult.none) {
  //     // Handle cellular data connectivity
  //     context.pushNamed('NoInterNet');
  //     print("NNNN");
  //   } else if (result == ConnectivityResult.wifi) {
  //     // Handle Wi-Fi connectivity
  //   } else {
  //     // Handle no connection
  //   }
  // });
  // StreamSubscription<List<ConnectivityResult>> subscription = Connectivity()
  //     .onConnectivityChanged
  //     .listen((List<ConnectivityResult> result) {
  //   print(result[0]);

  //   // Received changes in available connectivity types!
  //   if (result[0] == ConnectivityResult.none) {
  //     // Handle cellular data connectivity
  //     context.pushNamed('NoInterNet');
  //     print("NNNN");
  //   } else if (result[0] == ConnectivityResult.wifi) {
  //     // Handle Wi-Fi connectivity
  //   } else {
  //     // Handle no connection
  //   }
  // });
}
