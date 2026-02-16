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

class Outstationlist extends StatefulWidget {
  const Outstationlist({
    Key? key,
    this.width,
    this.height,
    this.driverId,
    this.cityId,
    this.booktypeId,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? driverId;
  final int? cityId;
  final int? booktypeId;

  final Future Function() refreshAction;

  @override
  _OutstationlistState createState() => _OutstationlistState();
}

class _OutstationlistState extends State<Outstationlist> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  late Timer _timer;
  @override
  void initState() {
    super.initState();
    _checkBookStatus(widget.driverId, widget.cityId, widget.booktypeId);

    Timer.periodic(Duration(minutes: 5), (timer) {
      bool isConnected = hasuraConnect.isConnected;
      if (isConnected == false) {
        _checkBookStatus(widget.driverId, widget.cityId, widget.booktypeId);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    hasuraConnect.dispose();
    super.dispose();
  }

  _checkBookStatus(driverId, cityId, booktypeId) async {
    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String outstaionNewListSubscription = """
        subscription MySubscription {
          out_station_booking(where: { booking_status: {_eq: "draft"}, _not: {out_station_prices: {driver_id: {_eq: ${driverId}}}}}, order_by: {id: desc}) {
            id
            out_seq
            base_fare
            duration
            customer_offer_price
            user_master {
              id
              name
              user_seq
            }
          }
        }

    """;

    print(outstaionNewListSubscription);
    Snapshot outstationNewSnapshot =
        await hasuraConnect.subscription(outstaionNewListSubscription);

    outstationNewSnapshot.listen((data) {
      print("outstationNewSnapshot");
      print(data);
      Future.delayed(const Duration(seconds: 5), () {
        widget.refreshAction();
      });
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
