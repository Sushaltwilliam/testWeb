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

class CargoBookingbeforeCompleteDest extends StatefulWidget {
  const CargoBookingbeforeCompleteDest({
    Key? key,
    this.width,
    this.height,
    required this.refreshAction,
    this.bookingId,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future Function(String? status) refreshAction;
  final int? bookingId;

  @override
  _CargoBookingbeforeCompleteDestState createState() =>
      _CargoBookingbeforeCompleteDestState();
}

class _CargoBookingbeforeCompleteDestState
    extends State<CargoBookingbeforeCompleteDest> {
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  late HasuraConnect hasuraConnect;
  bool firstTime = true;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        _handleTimer(widget.bookingId);
      }
    });
    _handleTimer(widget.bookingId);
  }

  _handleTimer(bookingId) async {
    if (authtoken != "" && authtoken != 'null') {
      String url = 'https://$domainUrl/v1/graphql';
      hasuraConnect = HasuraConnect(url,
          headers: {
            "Authorization": "Bearer $authtoken",
            // Add any other headers if needed
          },
          reconnectionAttempt: 5);
    }
    String booking_before_complete = """
   subscription booking_before_complete {
        cargo_booking(where: {id: {_eq: $bookingId}}) {
          pre_dest_status
          pre_destination_reason {
            name
            id
          }
        }
    }

    """;
    final driverRequestsnapshot =
        await hasuraConnect.subscription(booking_before_complete);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        var pre_dest_status = data['data']['cargo_booking'][0]
            ['pre_dest_status']; // get current booking id

        if (pre_dest_status == 'yes' ||
            pre_dest_status == 'reject' ||
            pre_dest_status == 'accept') {
          widget.refreshAction!(pre_dest_status);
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
