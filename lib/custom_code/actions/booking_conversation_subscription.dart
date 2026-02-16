// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions

import 'package:hasura_connect/hasura_connect.dart';
import 'dart:async';

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

Future bookingConversationSubscription(int? bookingid) async {
  // print('----');

  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  int DriverId = FFAppState().DriverId;
  if (authtoken != "" && authtoken != 'null') {
    String url = 'https://$domainUrl/v1/graphql';
    HasuraConnect hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);
    // print('PPPPPPPP');
    Timer.periodic(Duration(minutes: 5), (timer) {
      bool isConnected = hasuraConnect.isConnected;

      if (isConnected == false) {
        onDisconnected(bookingid);
      }
    });

    String bookingConversationSubscription = """
      subscription driverSubscription {
        mail_channel(where: {booking_id: {_eq: $bookingid}}) {
        id
          chat_header: name
          mail_channel_partners {
            res_partner {
              name
              email
              id
              user_masters {
                partner_id
                id
              }
              vb_driver_masters {
                partner_id
                id
              }
            }
          }
          mail_message_mail_channel_rels {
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
                }
                vb_driver_masters {
                  id
                  name
                  partner_id
                }
              }
            }
          }
        }
      }
    """;

    print(bookingConversationSubscription);
    final bookingConversationsnapshot =
        await hasuraConnect.subscription(bookingConversationSubscription);
    bookingConversationsnapshot.listen((data) {
      var authtoken = FFAppState().authtoken;
      print('playing');
      if (data != null && authtoken != "" && authtoken != null) {
        FFAppState().update(() {
          FFAppState().bookingConversationSubscription =
              data["data"]["mail_channel"][0]["mail_message_mail_channel_rels"];
        });
        // play sound
      } else {}
    }).onError((err) {});
  }
}

onDisconnected(bookingId) {
  print('Disconnected');
  bookingConversationSubscription(bookingId);
}
