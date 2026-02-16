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

import 'package:hasura_connect/hasura_connect.dart';

import 'dart:async';

class RidePaymentProcess extends StatefulWidget {
  const RidePaymentProcess({
    Key? key,
    this.width,
    this.height,
    this.bookingId,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? bookingId;
  final Future<dynamic> Function() refreshAction;

  @override
  _RidePaymentProcessState createState() => _RidePaymentProcessState();
}

class _RidePaymentProcessState extends State<RidePaymentProcess> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  late Timer _timer;

  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 2), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        _checkPaymentStatus(widget.bookingId);
      }
    });
    _checkPaymentStatus(widget.bookingId);
  }

  _checkPaymentStatus(bookingId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String bookingPaymentSubscription = """
        subscription bookingPaymentSubscription {
          vb_book_master(where: {id: {_eq: ${bookingId}}}) {
            booking_status
            payment_status
          }
        }
    """;

    print(bookingPaymentSubscription);
    Snapshot bookingPaymentsnapshot =
        await hasuraConnect.subscription(bookingPaymentSubscription);

    bookingPaymentsnapshot.listen((data) {
      print("bookingPaymentsnapshot");
      print(data);
      if (data["data"]["vb_book_master"].length > 0) {
        if (data["data"]["vb_book_master"][0]["payment_status"] == "process") {
          print("payment done");
          widget.refreshAction();
        }

        if (data["data"]["vb_book_master"][0]["booking_status"] ==
            "before_cancel") {
          print("Before cancel");
          widget.refreshAction();
        }
      }
    }).onError(
      (error) => print("Error"),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    hasuraConnect.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
