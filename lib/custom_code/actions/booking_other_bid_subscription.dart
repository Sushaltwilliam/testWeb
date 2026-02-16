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

Future bookingOtherBidSubscription(int? bookingId) async {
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
    Timer.periodic(Duration(minutes: 5), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        onDisconnected(bookingId);
      }
    });

    String bookingOtherBidSubscription = """
      subscription bookingOtherBids {
          vb_driver_transaction(where: {request_status: {_eq: "yes"},  vb_book_master: {id: {_eq: $bookingId}}}, order_by: {amount: asc}) {
            amount
            vb_driver_master {
              name
              id
              driver_seq
            }
          }
      }
    """;

    print(bookingOtherBidSubscription);
    final driverRequestsnapshot =
        await hasuraConnect.subscription(bookingOtherBidSubscription);
    driverRequestsnapshot.listen((data) {
      var authtoken = FFAppState().authtoken;

      if (data != null && authtoken != "" && authtoken != null) {
        FFAppState().update(() {
          FFAppState().OtherDriverBids = data["data"]["vb_driver_transaction"];
        });
      } else {}
    }).onError((err) {});
  }
}

onDisconnected(bookingId) {
  print('Disconnected');
  bookingOtherBidSubscription(bookingId);
}
