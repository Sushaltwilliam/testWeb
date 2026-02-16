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

import 'index.dart'; // Imports other custom actions

import 'package:hasura_connect/hasura_connect.dart';
import '/custom_code/actions/index.dart' as actions;
import '/authentication/other_device_logoutpage/other_device_logoutpage_widget.dart';
import 'dart:async';

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

Future otherdevicelogin(BuildContext context) async {
  // print('----');

  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  if (authtoken != "" && authtoken != 'null') {
    String url = 'https://$domainUrl/v1/graphql';
    HasuraConnect hasuraConnect = HasuraConnect(url,
        headers: {
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);
    // print('PPPPPPPP');
    Timer.periodic(Duration(minutes: 20), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        onDisconnected(context);
      }
    });

    String otherdevicelogin = """
        subscription MySubscription {
  jwt_provider_access_token_aggregate(where: {token: {_eq: "$authtoken"}}) {
    aggregate {
      count(columns: id)
    }
  }
}
    """;

    print(otherdevicelogin);
    final notificationsnapshot =
        await hasuraConnect.subscription(otherdevicelogin);
    notificationsnapshot.listen((data) {
      if (data != null) {
        var count = data["data"]["jwt_provider_access_token_aggregate"]
            ["aggregate"]["count"];
        print('count $count');
        if (count == 0) {
          hasuraConnect.dispose();
          openpopup(context);
        }
      } else {}
    }).onError((err) {
      print('err $err');
    });
  }
}

openpopup(context) async {
  await Future.delayed(Duration(seconds: 2));
  await actions.closeOverlay();
  await actions.disableBackendLocation();
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => OtherDeviceLogoutpageWidget(),
    ),
  );
}

onDisconnected(context) {
  print('Disconnected');
  otherdevicelogin(context);
}
