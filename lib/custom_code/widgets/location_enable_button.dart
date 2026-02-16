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

import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart'
    as permission_handler;

class LocationEnableButton extends StatefulWidget {
  const LocationEnableButton({
    Key? key,
    this.width,
    this.height,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future<dynamic> Function()? refreshAction;

  @override
  _LocationEnableButtonState createState() => _LocationEnableButtonState();
}

class _LocationEnableButtonState extends State<LocationEnableButton> {
  _locationRequest() async {
    Location location = new Location();
    bool _serviceEnabled;
    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();

      if (_serviceEnabled) {
        widget.refreshAction!();
      }
    } else {
      widget.refreshAction!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FFButtonWidget(
      onPressed: () async {
        _locationRequest();
      },
      text: "Enable Location",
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
