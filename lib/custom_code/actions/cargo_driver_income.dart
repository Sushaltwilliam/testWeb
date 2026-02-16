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

import 'package:hasura_connect/hasura_connect.dart';
import 'dart:async';
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

Future<void> cargoDriverIncome(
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
        reconnectionAttempt: 5);
    Timer.periodic(Duration(minutes: 10), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        onDisconnected(from, to);
      }
    });
    // print('PPPPPPPP');

    String cargoDriverIncome = """
      subscription Subscriptioin {
     cargo_booking_aggregate(where: {driver_id: {_eq: $driver_id}, booking_status: {_eq: "done"}, create_date: {_gte: "${from}", _lte: "${to}"}}) {
          aggregate {
            count
            sum {
              price
            }
          }
        }
      }
    """;

    print(cargoDriverIncome);
    final bookingConversationsnapshot =
        await hasuraConnect.subscription(cargoDriverIncome);
    bookingConversationsnapshot.listen((data) {
      print('cargo driver income');
      print(data);
      if (data != null && data["data"] != null) {
        FFAppState().update(() {
          FFAppState().CargoIncome =
              data["data"]["cargo_booking_aggregate"]["aggregate"];
        });
        // play sound
      } else {}
    }).onError((err) {});
  }
}

onDisconnected(from, to) {
  print('Disconnected');
  cargoDriverIncome(from, to);
}
