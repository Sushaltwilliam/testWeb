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
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;

class OutstationBookingCancelUser extends StatefulWidget {
  const OutstationBookingCancelUser({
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
  _OutstationBookingCancelUserState createState() =>
      _OutstationBookingCancelUserState();
}

class _OutstationBookingCancelUserState
    extends State<OutstationBookingCancelUser> {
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
      out_station_booking(where: {id: {_eq: $bookingId}}) {
        id
        out_station_prices(where: {driver_id: {_eq: $driverId}}) {
          id
          request_status
          amount
        }
      cancel_by
      booking_status
      }
    }


    """;
    final driverRequestsnapshot =
        await hasuraConnect.subscription(driverTranscationSubscription);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        var requestStatus = data["data"]["out_station_booking"][0]
            ["out_station_prices"][0]["request_status"];
        var booking_status =
            data["data"]["out_station_booking"][0]["booking_status"];
        print('requestStatus $requestStatus');
        var cancel_by = data["data"]["out_station_booking"][0]["cancel_by"];
        if (booking_status == 'cancel' && cancel_by == "passenger") {
          //close bottom sheet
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
    // await actions.showToastMessage(context, message, type);
  }
}
