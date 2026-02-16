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

class Bookpaymentwidget extends StatefulWidget {
  const Bookpaymentwidget({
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
  _BookpaymentwidgetState createState() => _BookpaymentwidgetState();
}

class _BookpaymentwidgetState extends State<Bookpaymentwidget> {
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
          vb_book_master(where: {id: {_eq: ${bookingId}}}) {
             id
             payment_status
          }
        }
    """;

    print(bookingStatusSubscription);
    Snapshot bookingPaymentsnapshot =
        await hasuraConnect.subscription(bookingStatusSubscription);

    bookingPaymentsnapshot.listen((data) {
      print(data);
      if (data["data"]["vb_book_master"].length > 0) {
        var payment_status =
            data["data"]["vb_book_master"][0]["payment_status"];
        if (payment_status == "process" || payment_status == "pending") {
          print("bookingPaymentsnapshot");

          widget.refreshAction!();
        }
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
    return Container();
  }
}
