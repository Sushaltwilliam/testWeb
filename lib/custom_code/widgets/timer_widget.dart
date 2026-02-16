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
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import '/custom_code/actions/index.dart' as actions;
import 'dart:async';

class TimerWidget extends StatefulWidget {
  const TimerWidget({
    Key? key,
    this.width,
    this.height,
    this.bookingId,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? bookingId;

  @override
  _TimerWidgetState createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget> {
  final _duration = 30;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int driverId = FFAppState().DriverId;
  final CountDownController _controller = CountDownController();
  late HasuraConnect hasuraConnect;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 5), (timer) {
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
        vb_driver_transactions(where: {driver_id: {_eq: $driverId}}) {
          id
          request_status
          amount
        }
      customer_offer
      driver_id
      booking_status
      }
    }

    """;
    final driverRequestsnapshot =
        await hasuraConnect.subscription(driverTranscationSubscription);
    driverRequestsnapshot.listen((data) {
      if (data != null) {
        FFAppState().update(() {
          // if value added in driver request list then play sound
          var requestStatus = data["data"]["vb_book_master"][0]
              ["vb_driver_transactions"][0]["request_status"];
          var customer_offer =
              data["data"]["vb_book_master"][0]["customer_offer"];
          var booking_status =
              data["data"]["vb_book_master"][0]["booking_status"];
          var bookingId = data["data"]["vb_book_master"][0]["id"];
          var bookingdriver_id = data["data"]["vb_book_master"][0]["driver_id"];
          print('requestStatus $requestStatus');
          if (requestStatus == 'no') {
            _controller.reset();
            FFAppState().canSendRideOfferAgain = true;
          } else if (requestStatus == 'yes') {
            _controller.reset();
            _controller.start();

            FFAppState().canSendRideOfferAgain = false;
          }

          if (customer_offer != null) {
            FFAppState().update(() {
              FFAppState().customerBidingOffer = customer_offer;
            });
          }

          if (booking_status == 'cancel') {
            //close bottom sheet
            Navigator.pop(context);
            showErrorMessage('Ride has been cancelled by customer', 'error');
          }

          if (booking_status == 'confirm' && bookingdriver_id == driverId) {
            //close bottom sheet
            print('bookingId $bookingId');
            FFAppState().update(() {
              FFAppState().ifDriverEngaged = true;
            });
            Navigator.pop(context);
            context.pushNamed(
              'Pickup',
              queryParameters: {
                'bookingId': serializeParam(bookingId, ParamType.int),
              }.withoutNulls,
            );
            showErrorMessage('Ride has been confirmed by customer', 'success');
          }

          if (booking_status == 'confirm' && bookingdriver_id != driverId) {
            //close bottom sheet
            Navigator.pop(context);
            showErrorMessage(
                'Ride has been confirmed by other driver', 'error');
          }

          // if value added in driver request list then play sound
        });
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
    return CircularCountDownTimer(
      duration: _duration,
      initialDuration: 0,
      controller: _controller,
      width: MediaQuery.of(context).size.width / 12,
      height: MediaQuery.of(context).size.height / 12,
      ringColor: Colors.grey[300]!,
      ringGradient: null,
      fillColor: Color.fromARGB(255, 51, 163, 23),
      fillGradient: null,
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      backgroundGradient: null,
      strokeWidth: 5.0,
      strokeCap: StrokeCap.round,
      textStyle: TextStyle(
          fontSize: 12.0, color: Colors.white, fontWeight: FontWeight.bold),
      textFormat: CountdownTextFormat.S,
      isReverse: true,
      isReverseAnimation: true,
      isTimerTextShown: true,
      autoStart: false,
      onStart: () {
        debugPrint('Countdown Started');
      },
      onComplete: () {
        debugPrint('Countdown Ended');
      },
      onChange: (String timeStamp) {
        debugPrint('Countdown Changed $timeStamp');
      },
      timeFormatterFunction: (defaultFormatterFunction, duration) {
        if (duration.inSeconds == 0) {
          return "0";
        } else {
          return Function.apply(defaultFormatterFunction, [duration]);
        }
      },
    );
  }

  showErrorMessage(String message, String type) async {
    // await actions.showToastMessage(context, message, type);
  }
}
