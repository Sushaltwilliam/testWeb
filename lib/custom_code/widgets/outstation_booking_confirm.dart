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

class OutstationBookingConfirm extends StatefulWidget {
  const OutstationBookingConfirm({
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
  _OutstationBookingConfirmState createState() =>
      _OutstationBookingConfirmState();
}

class _OutstationBookingConfirmState extends State<OutstationBookingConfirm> {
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
        _handleTimer(driverId, widget.bookingId);
      }
    });
    _handleTimer(driverId, widget.bookingId);
  }

  _handleTimer(driverId, bookingId) async {
    if (authtoken != "" && authtoken != 'null') {
      String url = 'https://$domainUrl/v1/graphql';
      hasuraConnect = HasuraConnect(url,
          headers: {
            "Authorization": "Bearer $authtoken",
            // Add any other headers if needed
          },
          reconnectionAttempt: 5);
    }
    String check_driver_available = """

subscription MySubscription {
  out_station_booking(where: {id: {_eq: $bookingId}, driver_id: {_eq: $driverId}}) {
    driver_id
    id
  }
}


    """;
    final driverRequestsnapshot =
        await hasuraConnect.subscription(check_driver_available);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        var current_driver_id = data['data']['out_station_booking'][0]
            ['driver_id']; // get current booking id

        if (current_driver_id == driverId) {
          widget.refreshAction!();
        }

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
}
