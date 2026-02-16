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

import 'dart:async';

import 'index.dart'; // Imports other custom widgets

import 'package:hasura_connect/hasura_connect.dart';
import '/custom_code/actions/index.dart' as actions;

class BookingNegotiation extends StatefulWidget {
  const BookingNegotiation({
    Key? key,
    this.width,
    this.height,
    this.bookingId,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? bookingId;
  final Future Function(String? transStatus)? refreshAction;

  @override
  _BookingNegotiationState createState() => _BookingNegotiationState();
}

class _BookingNegotiationState extends State<BookingNegotiation> {
  final _duration = 30;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  late HasuraConnect hasuraConnect;
  bool firstTime = true;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 2), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        _handleTimer(widget.bookingId, driverId);
      }
    });
    _handleTimer(widget.bookingId, driverId);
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
    String driverTranscationSubscription = """
   subscription MySubscription {
      vb_book_master(where: {id: {_eq: $bookingId}}) {
        id
        vb_driver_transactions(where: {driver_id: {_eq: $driverId}}) {
          id
          request_status
          amount
        }
      customer_offer
      driver_id
      booking_status
      }
    }

    """;
    final driverRequestsnapshot =
        await hasuraConnect.subscription(driverTranscationSubscription);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        var requestStatus = data["data"]["vb_book_master"][0]
            ["vb_driver_transactions"][0]["request_status"];
        var customer_offer =
            data["data"]["vb_book_master"][0]["customer_offer"];
        var booking_status =
            data["data"]["vb_book_master"][0]["booking_status"];
        var bookingId = data["data"]["vb_book_master"][0]["id"];
        var bookingdriver_id = data["data"]["vb_book_master"][0]["driver_id"];
        print('requestStatus $requestStatus');
        var oldbidingAmount = FFAppState().customerBidingOffer;
        FFAppState().update(() {
          FFAppState().customerBidingOffer = customer_offer;
        });
        if (customer_offer != null &&
            oldbidingAmount != customer_offer &&
            firstTime == false) {
          widget.refreshAction!(requestStatus);
          showErrorMessage('Customer Update Ride Price', 'success');
        }
        widget.refreshAction!(requestStatus);

        firstTime = false;

        // if value added in driver request list then play sound
      } else {}
    }).onError((err) {});
  }

  @override
  void dispose() {
    // _controller.dispose();
    hasuraConnect.dispose(); // Safe call if hasuraConnect could be null
    _timer.cancel();
    super.dispose();
    // stop hasura subscription
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  showErrorMessage(String message, String type) async {
    await actions.showToastMessage(context, message, type, 1);
  }
}
