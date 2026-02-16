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

class ReasonForRejectListner extends StatefulWidget {
  const ReasonForRejectListner({
    Key? key,
    this.width,
    this.height,
    this.driverId,
    this.type,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? driverId;
  final String? type;
  final Future Function() refreshAction;

  @override
  _ReasonForRejectListnerState createState() => _ReasonForRejectListnerState();
}

class _ReasonForRejectListnerState extends State<ReasonForRejectListner> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 5), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        _checkBookStatus(widget.driverId, widget.type);
      }
    });
    _checkBookStatus(widget.driverId, widget.type);
  }

  @override
  void dispose() {
    _timer.cancel();
    hasuraConnect.dispose();
    super.dispose();
  }

  _checkBookStatus(driverId, type) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String reasonForRejectSubscription = """
      subscription MySubscription {
      driver_attachment(where: {driver_id: {_eq: $driverId}, reason: {_is_null: false}, vehicle_ride_type: {_eq: $type}}) {
      reason
      id
      name
    }
}

    """;

    print(reasonForRejectSubscription);
    Snapshot reasonForRejectSnapshot =
        await hasuraConnect.subscription(reasonForRejectSubscription);

    reasonForRejectSnapshot.listen((data) {
      print("ReasonForRejectSnapshot");
      print(data);
      widget.refreshAction!();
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
