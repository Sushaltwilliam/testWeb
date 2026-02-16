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

class BookingCancelUser extends StatefulWidget {
  const BookingCancelUser({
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
  _BookingCancelUserState createState() => _BookingCancelUserState();
}

class _BookingCancelUserState extends State<BookingCancelUser> {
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
      vb_book_master(where: {id: {_eq: $bookingId}}) {
        id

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

        var booking_status =
            data["data"]["vb_book_master"][0]["booking_status"];
        var cancel_by = data["data"]["vb_book_master"][0]["cancel_by"];
        if (booking_status == 'cancel' && cancel_by == "passenger") {
          //close bottom sheet
          widget.refreshAction!();
        }

        // if (booking_status == 'confirm' && bookingdriver_id == driverId) {
        //   //close bottom sheet
        //   print('bookingId $bookingId');
        //   FFAppState().update(() {
        //     FFAppState().ifDriverEngaged = true;
        //   });
        //   Navigator.pop(context);
        //   context.pushNamed(
        //     'Pickup',
        //     queryParameters: {
        //       'bookingId': serializeParam(bookingId, ParamType.int),
        //     }.withoutNulls,
        //   );
        //   showErrorMessage('Ride has been confirmed by customer', 'success');
        // }

        // if (booking_status == 'confirm' && bookingdriver_id != driverId) {
        //   //close bottom sheet
        //   Navigator.pop(context);
        //   showErrorMessage('Ride has been confirmed by other driver', 'error');
        // }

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

  showErrorMessage(String message, String type) async {
    // await actions.showToastMessage(context, message, type);
  }
}
