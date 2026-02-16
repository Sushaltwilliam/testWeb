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

class BookingNegotiationDriver extends StatefulWidget {
  const BookingNegotiationDriver({
    Key? key,
    this.width,
    this.height,
    this.bookingId,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? bookingId;
  final Future Function()? refreshAction;

  @override
  _BookingNegotiationDriverState createState() =>
      _BookingNegotiationDriverState();
}

class _BookingNegotiationDriverState extends State<BookingNegotiationDriver> {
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
      subscription bookingOtherBidsDriver {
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

    print(driverTranscationSubscription);
    final driverRequestsnapshot =
        await hasuraConnect.subscription(driverTranscationSubscription);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        var vb_driver_transaction = data["data"]["vb_driver_transaction"];

        print('vb_driver_transaction $vb_driver_transaction');

        if (vb_driver_transaction.length > 0) {
          widget.refreshAction!();
        }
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
