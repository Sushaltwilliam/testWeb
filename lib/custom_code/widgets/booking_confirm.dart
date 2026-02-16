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

class BookingConfirm extends StatefulWidget {
  const BookingConfirm({
    Key? key,
    this.width,
    this.height,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future Function() refreshAction;

  @override
  _BookingConfirmState createState() => _BookingConfirmState();
}

class _BookingConfirmState extends State<BookingConfirm> {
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
        _handleTimer(driverId);
      }
    });
    _handleTimer(driverId);
  }

  _handleTimer(driverId) async {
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
       vb_driver_master(where: {id: {_eq: $driverId}}) {
          current_booking_id
        }
    }

    """;
    final driverRequestsnapshot =
        await hasuraConnect.subscription(check_driver_available);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        var current_booking_id = data['data']['vb_driver_master'][0]
            ['current_booking_id']; // get current booking id

        if (current_booking_id != null &&
            current_booking_id != '' &&
            current_booking_id != 'null') {
          FFAppState().update(() {
            FFAppState().currBookingId = current_booking_id;
          });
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
