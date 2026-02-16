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
import 'package:just_audio/just_audio.dart';
import 'dart:async';

Future cargoDraftRequestListner() async {
  // late HasuraConnect hasuraConnect;
  // String domainUrl = FFAppConstants.graphqlurl;
  // bool firstTime = false;
  // String authtoken = FFAppState().authtoken;
  // int booktypeId = FFAppState().cargoVehicleType;
  // int driverId = FFAppState().DriverId;

  // String url = 'https://$domainUrl/v1/graphql';
  // hasuraConnect = HasuraConnect(url,
  //     headers: {
  //       "Authorization": "Bearer $authtoken",
  //       // Add any other headers if needed
  //     },
  //     reconnectionAttempt: 50);

  // Timer.periodic(Duration(minutes: 5), (timer) {
  //   bool isConnected = hasuraConnect.isConnected;

  //   if (isConnected == false) {
  //     onDisconnected();
  //   }
  // });

  // // check hasura connection

  // String cargoBookDraftSubscription = """
  //     subscription MySubscription {
  //       cargo_booking(where: { book_type_id: {_eq: $booktypeId}, booking_status: {_eq: "draft"}, _not: {cargo_bidding_prices: {driver_id: {_eq: $driverId}}}}, order_by: {id: desc}) {
  //         id
  //       }
  //     }

  //   """;

  // print(cargoBookDraftSubscription);
  // Snapshot cargoBookSnapshot =
  //     await hasuraConnect.subscription(cargoBookDraftSubscription);

  // cargoBookSnapshot.listen((data) {
  //   print("cargoBookSnapshot");
  //   print(data);

  //   if (firstTime) {
  //     _playSound();
  //   }
  //   if (!firstTime) {
  //     firstTime = true;
  //   }
  // }).onError(
  //   (error) => print("Error"),
  // );
}

_playSound() async {
  print('play sound1');
  final player = AudioPlayer();
  await player.setUrl('https://track.semja.in/ringtonecargo.mp3');
  player.play();
  await startVibration();
}

onDisconnected() {
  print('Disconnected');
  cargoDraftRequestListner();
}
