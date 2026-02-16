// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;

import 'dart:core';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkListenWidget extends StatefulWidget {
  const NetworkListenWidget({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<NetworkListenWidget> createState() => _NetworkListenWidgetState();
}

class _NetworkListenWidgetState extends State<NetworkListenWidget> {
  // late StreamSubscription<List<ConnectivityResult>> subscription;

  @override
  void initState() {
    super.initState();
    // subscription = Connectivity()
    //     .onConnectivityChanged
    //     .listen((List<ConnectivityResult> result) {
    //   // Received changes in available connectivity types!
    //   print("mat $result");
    //   if (result[0] != ConnectivityResult.none) {
    //     // restart();
    //   }
    // });
  }

  @override
  void dispose() {
    super.dispose();
    // subscription.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  restart() async {
    await actions.restartApp();
  }
}
