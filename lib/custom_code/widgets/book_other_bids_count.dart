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

class BookOtherBidsCount extends StatefulWidget {
  const BookOtherBidsCount({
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
  _BookOtherBidsCountState createState() => _BookOtherBidsCountState();
}

class _BookOtherBidsCountState extends State<BookOtherBidsCount> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int count = 0;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 3), (timer) {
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
    Snapshot bookingBidsCount =
        await hasuraConnect.subscription(bookingOtherBidSubscription);

    bookingBidsCount.listen((data) {
      print("bookingsnapshot");
      print(data);
      if (data != null) {
        setState(() {
          count = data["data"]["vb_driver_transaction"].length;
        });
      }
    }).onError(
      (error) => print("Error"),
    );
  }

  showErrorMessage(String message, String type) async {
    // await actions.showToastMessage(context, message, type);
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0, 0),
      child: Text(
        count.toString(),
        style: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'Readex Pro',
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}
