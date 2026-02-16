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

import 'package:hasura_connect/hasura_connect.dart';
import '/custom_code/actions/index.dart' as actions;
import 'dart:async';

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

Future<void> notificationSubscription() async {
  // print('----');

  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  if (authtoken != "" && authtoken != 'null') {
    String url = 'https://$domainUrl/v1/graphql';
    HasuraConnect hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);
    // print('PPPPPPPP');
    Timer.periodic(Duration(minutes: 30), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        onDisconnected();
      }
    });

    String notificationSubscription = """
        subscription notificationSubscription {
        notification_list_aggregate(where: {read_status: {_eq: "un_read"}}) {
          aggregate {
            count(columns: read_status)
          }
        }
      }
    """;

    print(notificationSubscription);
    final notificationsnapshot =
        await hasuraConnect.subscription(notificationSubscription);
    notificationsnapshot.listen((data) {
      if (data != null && data["data"] != null) {
        FFAppState().update(() {
          FFAppState().notificationCount = data["data"]
                  ["notification_list_aggregate"]["aggregate"]["count"] ??
              0;
        });
        print(FFAppState().notificationCount);
      } else {}
    }).onError((err) {});
  }
}

onDisconnected() {
  print('Disconnected');
  notificationSubscription();
}
