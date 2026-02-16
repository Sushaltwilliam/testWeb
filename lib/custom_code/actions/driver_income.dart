// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:hasura_connect/hasura_connect.dart';
import 'dart:async';
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

Future<void> driverIncome(
  String? from,
  String? to,
) async {
  // print('----');

  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driver_id = FFAppState().DriverId;
  if (authtoken != "" && authtoken != 'null') {
    String url = 'https://$domainUrl/v1/graphql';
    HasuraConnect hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 50);
    // print('PPPPPPPP');
    Timer.periodic(Duration(minutes: 5), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        onDisconnected(from, to);
      }
    });

    String driverIncome = """
      subscription Subscriptioin {
        vb_book_master_aggregate(where: {driver_id: {_eq: $driver_id}, booking_status: {_eq: "done"}, create_date: {_gte: "${from}", _lte: "${to}"}}) {
          aggregate {
            sum {
              price
            }
            count
          }
        }
      }
    """;

    print(driverIncome);
    final bookingConversationsnapshot =
        await hasuraConnect.subscription(driverIncome);
    bookingConversationsnapshot.listen((data) {
      print('update Amount');
      print(data);
      if (data != null && data['data'] != null) {
        FFAppState().update(() {
          FFAppState().DriverIncome =
              data["data"]["vb_book_master_aggregate"]["aggregate"];
        });
        // play sound
      } else {}
    }).onError((err) {});
  }
}

onDisconnected(from, to) {
  print('Disconnected');
  driverIncome(from, to);
}
