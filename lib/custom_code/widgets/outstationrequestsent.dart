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

class Outstationrequestsent extends StatefulWidget {
  const Outstationrequestsent({
    Key? key,
    this.width,
    this.height,
    this.driverId,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? driverId;
  final Future Function() refreshAction;

  @override
  _OutstationrequestsentState createState() => _OutstationrequestsentState();
}

class _OutstationrequestsentState extends State<Outstationrequestsent> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _checkBookStatus(widget.driverId);

    Timer.periodic(Duration(minutes: 5), (timer) {
      bool isConnected = hasuraConnect.isConnected;
      if (isConnected == false) {
        _checkBookStatus(widget.driverId);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    hasuraConnect.dispose();
    super.dispose();
  }

  _checkBookStatus(driverId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String OutstationRequestSentSubscription = """


subscription MySubscription {
  out_station_booking(where: {booking_status: {_eq: "draft"}, out_station_prices: {driver_id: {_eq: ${driverId}}}}, order_by: {id: desc}) {
    id
    user_master {
      user_seq
      id
    }
    customer_offer_price
  }
} 
""";
    print(OutstationRequestSentSubscription);
    Snapshot cargoBookCancelSnapshot =
        await hasuraConnect.subscription(OutstationRequestSentSubscription);

    cargoBookCancelSnapshot.listen((data) {
      print("cargoBookCancelSnapshot");
      print(data);

      widget.refreshAction();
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
