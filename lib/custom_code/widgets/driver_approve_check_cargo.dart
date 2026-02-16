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

class DriverApproveCheckCargo extends StatefulWidget {
  const DriverApproveCheckCargo({
    Key? key,
    this.width,
    this.height,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future Function()? refreshAction;

  @override
  _DriverApproveCheckCargoState createState() =>
      _DriverApproveCheckCargoState();
}

class _DriverApproveCheckCargoState extends State<DriverApproveCheckCargo> {
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  late HasuraConnect hasuraConnect;
  bool firstTime = true;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 5), (timer) {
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
          id
          cargo_state
        }
      }
    """;
    final driverRequestsnapshot =
        await hasuraConnect.subscription(check_driver_available);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        var status = data['data']['vb_driver_master'][0]
            ['cargo_state']; // get current booking id

        FFAppState().update(() {
          FFAppState().DriverStateCheckCargoNew = status;
        });

        if (status == "approved") {
          showErrorMessage(
              'Driver Request approved!.Lets pick cargo', 'success');
          FFAppState().update(() {
            FFAppState().drivercargoapprove = true;
          });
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

  showErrorMessage(String message, String type) async {
    await actions.showToastMessage(context, message, type, 5);
  }
}
