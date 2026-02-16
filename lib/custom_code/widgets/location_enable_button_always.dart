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

import 'index.dart'; // Imports other custom widgets

import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart'
    as permission_handler;
import '/custom_code/actions/index.dart' as actions;

class LocationEnableButtonAlways extends StatefulWidget {
  const LocationEnableButtonAlways({
    Key? key,
    this.width,
    this.height,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future Function()? refreshAction;

  @override
  _LocationEnableButtonAlwaysState createState() =>
      _LocationEnableButtonAlwaysState();
}

class _LocationEnableButtonAlwaysState
    extends State<LocationEnableButtonAlways> {
  _locationRequest() async {
    print('location request');
    try {
      await permission_handler.Permission.locationAlways.request();
      var status = await permission_handler.Permission.locationAlways.status;
      // if status not granted then show dialog
      print('location status $status');
      if (!status.isGranted) {
        // bottom sheet dismis
        var message =
            'Allow all the time Location permission is required to use this app';
        var type = 'success';
        await actions.showToastMessage(context, message, type, 5);
      }
    } catch (e) {
      var message =
          'Allow all the time Location permission is required to use this app';
      var type = 'success';
      await actions.showToastMessage(context, message, type, 5);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FFButtonWidget(
      onPressed: () async {
        Navigator.pop(context);
        await _locationRequest();
      },
      text: "Access permission",
      options: FFButtonOptions(
        width: MediaQuery.sizeOf(context).width,
        height: 51,
        padding: EdgeInsetsDirectional.fromSTEB(24, 0, 24, 0),
        iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
        color: FlutterFlowTheme.of(context).buttonGreen,
        textStyle: FlutterFlowTheme.of(context).titleSmall.override(
              fontFamily: 'Poppins',
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
        elevation: 0,
        borderSide: BorderSide(
          color: Colors.white,
          width: 0,
        ),
        borderRadius: BorderRadius.circular(11),
      ),
    );
  }
}
