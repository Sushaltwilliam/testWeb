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

class CargoConfirmOtherDriverListner extends StatefulWidget {
  const CargoConfirmOtherDriverListner({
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
  _CargoConfirmOtherDriverListnerState createState() =>
      _CargoConfirmOtherDriverListnerState();
}

class _CargoConfirmOtherDriverListnerState
    extends State<CargoConfirmOtherDriverListner> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driver_id = FFAppState().DriverId;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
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

    String cargoBookConfirmOtherSubscription = """
      subscription caroBookCancel {
        cargo_booking(where: {id: {_eq: $bookingId}}) {
          booking_status
          id
          driver_id
        }
      }

    """;

    print(cargoBookConfirmOtherSubscription);
    Snapshot cargoBookconfirmOtherSnapshot =
        await hasuraConnect.subscription(cargoBookConfirmOtherSubscription);

    cargoBookconfirmOtherSnapshot.listen((data) {
      print("cargoBookconfirmOtherSnapshot");
      print(data);
      if (data["data"]["cargo_booking"].length > 0) {
        if (data["data"]["cargo_booking"][0]["booking_status"] == "confirm" &&
            data["data"]["cargo_booking"][0]["driver_id"] != driver_id) {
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
