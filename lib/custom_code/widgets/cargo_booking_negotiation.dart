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

import 'index.dart'; // Imports other custom widgets

import 'dart:async';

import 'index.dart'; // Imports other custom widgets

import 'package:hasura_connect/hasura_connect.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:just_audio/just_audio.dart';

class CargoBookingNegotiation extends StatefulWidget {
  const CargoBookingNegotiation({
    Key? key,
    this.width,
    this.height,
    this.bookingId,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? bookingId;
  final Future Function(String? type)? refreshAction;

  @override
  _CargoBookingNegotiationState createState() =>
      _CargoBookingNegotiationState();
}

class _CargoBookingNegotiationState extends State<CargoBookingNegotiation> {
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  late HasuraConnect hasuraConnect;
  late HasuraConnect hasuraConnectnew;

  bool firstTime = true;
  late Timer _timer;
  bool firstTimenew = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
      bool isConnected = hasuraConnect.isConnected;
      bool isConnectednew = hasuraConnectnew.isConnected;

      if (isConnected == false) {
        _handleTimer(widget.bookingId, driverId);
      }
      if (isConnectednew == false) {
        _checkBookingStatus(widget.bookingId, driverId);
      }
    });
    _handleTimer(widget.bookingId, driverId);
    _checkBookingStatus(widget.bookingId, driverId);
  }

  _handleTimer(bookingId, driverId) async {
    if (authtoken != "" && authtoken != 'null') {
      String url = 'https://$domainUrl/v1/graphql';
      hasuraConnect = HasuraConnect(url,
          headers: {
            "Authorization": "Bearer $authtoken",
            // Add any other headers if needed
          },
          reconnectionAttempt: 5);
    }
    String cargobooknegotions = """

    subscription cargoNegotions {
        cargo_booking(where: {id: {_eq: $bookingId}}) {
          id
          customer_offer_price
        }
      }

    """;
    print("cargo Book Negotions");
    print(cargobooknegotions);
    final driverRequestsnapshot =
        await hasuraConnect.subscription(cargobooknegotions);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        if (firstTime == false) {
          widget.refreshAction!("update");
          showinfoMessage('Customer Update Cargo Request Price', 'success');
        }
        widget.refreshAction!("first");

        setState(() {
          firstTime = false;
        });

        // if value added in driver request list then play sound
      } else {}
    }).onError((err) {});
  }

  _checkBookingStatus(bookingId, driverId) async {
    if (authtoken != "" && authtoken != 'null') {
      String url = 'https://$domainUrl/v1/graphql';
      hasuraConnectnew = HasuraConnect(url,
          headers: {
            "Authorization": "Bearer $authtoken",
            // Add any other headers if needed
          },
          reconnectionAttempt: 5);
    }
    String cargobooknegotionsStatus = """

    subscription cargoNegotions {
        cargo_bidding_price(where: {cargo_booking_id: {_eq: $bookingId}, driver_id: {_eq: $driverId}}) {
          request_status
          id
      }
      }

    """;
    print("cargo Book Negotions statud");
    print(cargobooknegotionsStatus);
    final cargobooknegotionsStatussnapshot =
        await hasuraConnectnew.subscription(cargobooknegotionsStatus);
    cargobooknegotionsStatussnapshot.listen((data) {
      if (data != null) {
        if (firstTimenew == false &&
            data['data']['cargo_bidding_price'].length > 0) {
          var requestStatus =
              data['data']['cargo_bidding_price'][0]['request_status'] ?? "";
          if (requestStatus == 'no') {
            widget.refreshAction!("decline");
            showErrorMessage('Customer Decline Your Cargo Request', 'success');
          }
        }
        widget.refreshAction!("decline");
        setState(() {
          firstTimenew = false;
        });

        // if value added in driver request list then play sound
      } else {}
    }).onError((err) {});
  }

  @override
  void dispose() {
    // _controller.dispose();
    hasuraConnect.dispose(); // Safe call if hasuraConnect could be null
    hasuraConnectnew.dispose(); // Safe call if hasuraConnect could be null
    _timer.cancel();
    super.dispose();
    // stop hasura subscription
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  showinfoMessage(String message, String type) async {
    final player = AudioPlayer();

    await player.setUrl('https://track.semja.in/ringtonecargo.mp3');
    await startVibration();

    player.setVolume(1.0);
    if (player.playing) {
      await player.stop();
    }
    player.play();
    await actions.showToastMessage(context, message, type, 3);
    await actions.startVibration();
  }

  showErrorMessage(String message, String type) async {
    await actions.showToastMessage(context, message, type, 3);
    await actions.startVibration();
  }
}
