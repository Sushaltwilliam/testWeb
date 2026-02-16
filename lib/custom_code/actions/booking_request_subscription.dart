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

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'package:hasura_connect/hasura_connect.dart';
import 'package:just_audio/just_audio.dart';
import '/custom_code/actions/index.dart' as actions;
import 'dart:async';

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

Future bookingRequestSubscription(BuildContext context) async {
  // print('----');

  // String domainUrl = FFAppConstants.graphqlurl;
  // String authtoken = FFAppState().authtoken;
  // int driverId = FFAppState().DriverId;
  // if (authtoken != "" && authtoken != 'null') {
  //   String url = 'https://$domainUrl/v1/graphql';
  //   HasuraConnect hasuraConnect = HasuraConnect(
  //     url,
  //     headers: {
  //       "Authorization": "Bearer $authtoken",
  //       // Add any other headers if needed
  //     },
  //     reconnectionAttempt: 100,
  //   );
  //   // print('PPPPPPPP');
  //   Timer.periodic(Duration(minutes: 3), (timer) {
  //     bool isConnected = hasuraConnect.isConnected;

  //     if (isConnected == false) {
  //       onDisconnected(context);
  //     }
  //   });

  //   String bookingRequestSubscription = """
  //       subscription bookingRequest {
  //         vb_driver_transaction(where: {driver_id: {_eq: $driverId}, vb_book_master: {booking_status: {_eq: "draft"}}}, order_by: {id: desc}) {
  //           id
  //           date
  //           vb_driver_master {
  //             id
  //             name
  //           }
  //           vb_book_master {
  //             special_booking
  //             pickup_location
  //             drop_location
  //             user_master {
  //               name
  //               id
  //               user_seq
  //             }
  //             fair_price
  //             customer_offer
  //             price
  //             id
  //             km
  //           }
  //           amount
  //           user_type
  //           driver_status
  //           booking_id
  //           request_status
  //           km
  //           eta
  //         }
  //       }
  //   """;

  //   print(bookingRequestSubscription);
  //   final driverRequestsnapshot =
  //       await hasuraConnect.subscription(bookingRequestSubscription);
  //   driverRequestsnapshot.listen((data) {
  //     var authtoken = FFAppState().authtoken;
  //     int driverId = FFAppState().DriverId;

  //     if (data != null && authtoken != "" && authtoken != null) {
  //       FFAppState().update(() {
  //         if (FFAppState().bookingRequestList.length <
  //             data["data"]["vb_driver_transaction"].length) {
  //           print('play sound');
  //           var driver_id_new = data["data"]["vb_driver_transaction"][0]
  //               ["vb_driver_master"]["id"];
  //           if (driverId == driver_id_new) {
  //             _playSound(context);
  //           }
  //         }
  //         if (data["data"]["vb_driver_transaction"].length > 0) {
  //           var driver_id_new = data["data"]["vb_driver_transaction"][0]
  //                   ["vb_driver_master"]["id"] ??
  //               0;
  //           if (driverId == driver_id_new) {
  //             FFAppState().bookingRequestList =
  //                 data["data"]["vb_driver_transaction"];
  //           }
  //         } else {
  //           print('clear list');
  //           FFAppState().bookingRequestList = [];
  //         }
  //       });
  //       print(data["data"]["vb_driver_transaction"]);
  //     } else {}
  //   }).onError((err) {});
  // }
}

onDisconnected(context) {
  print('Disconnected');
  bookingRequestSubscription(context);
}

onConnected(HasuraConnect connect) {
  print('Connected to websocket');
  // bookingRequestSubscription();
}

_playSound(context) async {
  var currentRoute = '${GoRouterState.of(context).uri.toString()}';
  var url = 'https://track.semja.in/ringtone.mp3';
  if (FFAppState().backgroundSTS == 'foreground' &&
      currentRoute == '/dashboard') {
    url = 'https://track.semja.in/ringtonecargo.mp3';
  }
  print('play sound1');
  final player = AudioPlayer();
  await player.setUrl(url);
  player.play();
  await actions.startVibration();
}
