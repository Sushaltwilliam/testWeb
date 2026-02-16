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
import '/custom_code/actions/index.dart' as actions;
import 'dart:async';

class HelpAndSupportChat extends StatefulWidget {
  const HelpAndSupportChat({
    Key? key,
    this.width,
    this.height,
    this.bookingId,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? bookingId;
  final Future<dynamic> Function() refreshAction;

  @override
  _HelpAndSupportChatState createState() => _HelpAndSupportChatState();
}

class _HelpAndSupportChatState extends State<HelpAndSupportChat> {
  late HasuraConnect hasuraConnect;
  late HasuraConnect hasuraConnectnew;

  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  late Timer _timer;

  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(minutes: 2), (timer) {
      bool isConnected = hasuraConnect.isConnected;
      bool isConnectednew = hasuraConnectnew.isConnected;

      if (isConnected == false) {
        helpandchat(widget.bookingId);
      }
      if (isConnectednew == false) {
        helpandchatstatus(widget.bookingId);
      }
    });
    helpandchat(widget.bookingId);
    helpandchatstatus(widget.bookingId);
  }

  helpandchat(bookingId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String helpandsupportsubscription = """
        subscription HelpdeskSubscription {
  mail_channel(where: {ticket_id: {_eq: $bookingId}}, limit: 1) {
    id
    chat_header: name
    status
    mail_channel_partners {
      res_partner {
        name
        email
        id
        user_masters {
          partner_id
          id
          user_type
        }
        vb_driver_masters {
          partner_id
          id
          user_type
        }
      }
    }
    mail_message_mail_channel_rels(order_by: {mail_message_id: asc}) {
      mail_message {
        body
        email_from
        message_id: id
        partner_id: author_id
        date
        res_id
        res_partner {
          id
          name
          user_masters {
            id
            name
            partner_id
            user_type
          }
          vb_driver_masters {
            id
            name
            partner_id
            user_type
          }
        }
      }
    }
  }
}
    """;

    print(helpandsupportsubscription);
    Snapshot helpandsupportsnapshot =
        await hasuraConnect.subscription(helpandsupportsubscription);

    helpandsupportsnapshot.listen((data) {
      print("helpandsupportsnapshot");
      print(data);
      if (data != null) {
        FFAppState().update(() {
          FFAppState().helpandsupportsubscription =
              data["data"]["mail_channel"][0]["mail_message_mail_channel_rels"];
        });
      }
    }).onError(
      (error) => print("Error"),
    );
  }

  helpandchatstatus(bookingId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnectnew = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String helpandsupportstatussubscription = """
        subscription HelpdeskSubscription {
      mail_channel(where: {ticket_id: {_eq: $bookingId}}, limit: 1) {
        id      
        status    

      }
    }
    """;

    print(helpandsupportstatussubscription);
    Snapshot helpstatussnapshot =
        await hasuraConnect.subscription(helpandsupportstatussubscription);

    helpstatussnapshot.listen((data) {
      print("helpstatussnapshot");
      print(data);
      if (data != null) {
        if (data["data"]["mail_channel"][0]["status"] == "assigned") {
          showmessage();
        }
        if (data["data"]["mail_channel"][0]["status"] == "closed") {
          widget.refreshAction!();
        }
      }
    }).onError(
      (error) => print("Error"),
    );
  }

  showmessage() async {
    await actions.showToastMessage(
      context,
      'Agent assigned for your help..',
      'success',
      5,
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    hasuraConnect.dispose(); // Safe call if hasuraConnect could be null

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
