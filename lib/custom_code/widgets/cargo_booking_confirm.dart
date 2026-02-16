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

import 'dart:async';

import 'index.dart'; // Imports other custom widgets

import 'package:hasura_connect/hasura_connect.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:just_audio/just_audio.dart';

class CargoBookingConfirm extends StatefulWidget {
  const CargoBookingConfirm({
    Key? key,
    this.width,
    this.height,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future Function(int? bookingId) refreshAction;

  @override
  _CargoBookingConfirmState createState() => _CargoBookingConfirmState();
}

class _CargoBookingConfirmState extends State<CargoBookingConfirm> {
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  late HasuraConnect hasuraConnect;
  bool firstTime = false;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    print('driverId1' + driverId.toString());
    _timer = Timer.periodic(Duration(seconds: 30), (timer) {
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
    String cargoBookingConfirmSub = """
      subscription MySubscription {
          cargo_booking(where: {driver_id: {_eq: $driverId}, booking_status: {_eq: "confirm"}}) {
              id
              driver_id
              booking_status
            }
        }

    """;
    final cargoBookingConfirmsnap =
        await hasuraConnect.subscription(cargoBookingConfirmSub);
    cargoBookingConfirmsnap.listen((data) {
      if (data != null) {
        // if value added in driver request list then play sound
        if (data['data']['cargo_booking'].length > 0) {
          var cargo_booking_id =
              data['data']['cargo_booking'][0]['id']; // get current booking id
          print(cargo_booking_id);

          if (cargo_booking_id != null &&
              cargo_booking_id != '' &&
              cargo_booking_id != 'null') {
            if (firstTime) {
              print("playing confitm audio");
              _playSound();
            }
            widget.refreshAction!(cargo_booking_id);
          }
        }
        setState(() {
          firstTime = true;
        });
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

  _playSound() async {
    // print('play sound1');
    // final player = AudioPlayer();
    // await player.setUrl('https://track.semja.in/confirmbooking.mp3');
    // player.play();
    await actions.audioControl(
      'booking',
    );
    await startVibration();
  }
}
