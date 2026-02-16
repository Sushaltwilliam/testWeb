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

import 'package:hasura_connect/hasura_connect.dart';

class BookingNegotiationChat extends StatefulWidget {
  const BookingNegotiationChat({
    Key? key,
    this.width,
    this.height,
    this.transId,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? transId;
  final Future<dynamic> Function() refreshAction;

  @override
  _BookingNegotiationChatState createState() => _BookingNegotiationChatState();
}

class _BookingNegotiationChatState extends State<BookingNegotiationChat> {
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
        _checkNegotiation(widget.transId);
      }
    });
    _checkNegotiation(widget.transId);
  }

  _checkNegotiation(transId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String bookingNegotiatesubscription = """
      subscription Negotiatesubscription {
        chat_negotiation(where: {bid_line_id: {_eq: $transId}}) {
          bid_line_id
          id
          driver_id
          booking_id
          message
          user_type
        }
      }
    """;

    print(bookingNegotiatesubscription);
    Snapshot bookingPaymentsnapshot =
        await hasuraConnect.subscription(bookingNegotiatesubscription);

    bookingPaymentsnapshot.listen((data) {
      print("bookingPaymentsnapshot");
      print(data);
      if (data != null) {
        FFAppState().update(() {
          FFAppState().bookingNegotiationSubscription =
              data["data"]["chat_negotiation"];
        });
      }
    }).onError(
      (error) => print("Error"),
    );
  }

  @override
  void dispose() {
    hasuraConnect.dispose(); // Safe call if hasuraConnect could be null

    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
