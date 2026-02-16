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
import 'package:hasura_connect/hasura_connect.dart';
import '/custom_code/actions/index.dart' as actions;
import 'dart:async';

class OutstaionCancelListner extends StatefulWidget {
  const OutstaionCancelListner({
    Key? key,
    this.width,
    this.height,
    this.bookingId,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? bookingId;
  final Future Function() refreshAction;

  @override
  _OutstaionCancelListnerState createState() => _OutstaionCancelListnerState();
}

class _OutstaionCancelListnerState extends State<OutstaionCancelListner> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 2), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        _checkBookStatus(widget.bookingId);
      }
    });
    _checkBookStatus(widget.bookingId);
  }

  @override
  void dispose() {
    _timer.cancel();
    hasuraConnect.dispose();
    super.dispose();
  }

  _checkBookStatus(bookingId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String bookingStatusSubscription = """
        subscription bookingStatusSubscription {
          out_station_booking(where: {id: {_eq: ${bookingId}}}) {
            cancel_by
            booking_status
          }
        }
    """;

    print(bookingStatusSubscription);
    Snapshot bookingPaymentsnapshot =
        await hasuraConnect.subscription(bookingStatusSubscription);

    bookingPaymentsnapshot.listen((data) {
      print("bookingsnapshot");
      print(data);
      if (data["data"]["out_station_booking"].length > 0) {
        if (data["data"]["out_station_booking"][0]["booking_status"] ==
                "cancel" &&
            data["data"]["out_station_booking"][0]["cancel_by"] ==
                'passenger') {
          widget.refreshAction!();
        }
      }
    }).onError(
      (error) => print("Error"),
    );
  }

  showErrorMessage(String message, String type) async {}

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
