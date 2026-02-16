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

import 'package:hasura_connect/hasura_connect.dart';
import 'dart:async';

import '/custom_code/actions/index.dart' as actions;

class BookingMessageListen extends StatefulWidget {
  const BookingMessageListen({
    super.key,
    this.width,
    this.height,
    this.bookingId,
  });

  final double? width;
  final double? height;
  final int? bookingId;

  @override
  State<BookingMessageListen> createState() => _BookingMessageListenState();
}

class _BookingMessageListenState extends State<BookingMessageListen> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;

  String authtoken = FFAppState().authtoken;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 2), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        _listenCarcelRequest(widget.bookingId);
      }
    });
    _listenCarcelRequest(widget.bookingId);
  }

  @override
  void dispose() {
    hasuraConnect.dispose();
    _timer.cancel();
    super.dispose();
  }

  _listenCarcelRequest(bookingId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(
      url,
      headers: {
        "Authorization": "Bearer $authtoken",
        // Add any other headers if needed
      },
      reconnectionAttempt: 5,
    );

    // check hasura connection

    String bookingMessageListen = """
  
      subscription bookingMessageListen {
  mail_channel(where: {booking_id: {_eq: $bookingId}}) {
    id
    mail_message_mail_channel_rels(order_by: {mail_message_id: desc}) {
      mail_message {
        body
        email_from
      }
    }
  }
}
    """;
    print(bookingMessageListen);
    Snapshot bookingMessageListensnapshot =
        await hasuraConnect.subscription(bookingMessageListen);
    print('cargoCancelsnapshot $bookingMessageListensnapshot');
    bookingMessageListensnapshot.listen((data) {
      if (data['data']['mail_channel'][0]['mail_message_mail_channel_rels']
              .length >
          0) {
        var email_from = data['data']['mail_channel'][0]
            ['mail_message_mail_channel_rels'][0]['mail_message']['email_from'];
        var message = data['data']['mail_channel'][0]
            ['mail_message_mail_channel_rels'][0]['mail_message']['body'];
        var mail = FFAppState().email;

        print('email_from $email_from');
        if (email_from != mail) {
          toaster(message);
        }
      }
    }).onError((err) {
      print('suberr $err');
    });
  }

  toaster(message) async {
    await actions.showToastMessage(
      context,
      message,
      'success',
      3,
    );
    await actions.startVibration();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
