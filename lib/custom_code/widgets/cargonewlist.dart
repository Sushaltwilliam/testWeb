// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets
import 'package:hasura_connect/hasura_connect.dart';
import '/custom_code/actions/index.dart' as actions;
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '/backend/api_requests/api_calls.dart';

class Cargonewlist extends StatefulWidget {
  const Cargonewlist({
    Key? key,
    this.width,
    this.height,
    this.driverId,
    required this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final int? driverId;
  final Future Function() refreshAction;

  @override
  _CargonewlistState createState() => _CargonewlistState();
}

class _CargonewlistState extends State<Cargonewlist> {
  late HasuraConnect hasuraConnect;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String authtoken = FFAppState().authtoken;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    print('driverId' + widget.driverId.toString());
    _checkBookStatus(widget.driverId);

    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
      bool isConnected = hasuraConnect.isConnected;
      if (isConnected == false) {
        _checkBookStatus(widget.driverId);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();

    hasuraConnect.dispose();
    super.dispose();
  }

  _checkBookStatus(driverId) async {
    int driverId = FFAppState().DriverId;

    String url = 'https://$domainUrl/v1/graphql';
    hasuraConnect = HasuraConnect(url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 5);

    // check hasura connection

    String cargoBookdraftSubscription = """
      subscription MySubscription {
        cargo_booking(where: {booking_status: {_eq: "draft"}, cargo_bidding_prices: {driver_id: {_eq: $driverId}}}, order_by: {id: desc}) {
          id
          cargo_seq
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

    print('cargo new list' + cargoBookdraftSubscription);
    Snapshot cargoBookdraftSnapshot =
        await hasuraConnect.subscription(cargoBookdraftSubscription);

    cargoBookdraftSnapshot.listen((data) async {
      print('cargoBookdraftSnapshot' + data.toString());
      if (data["data"]["cargo_booking"].length > 0) {
        List newCargoList = data["data"]["cargo_booking"];
        List existingCargoList = FFAppState().cargoRequestList;
        print("newCargoList" + newCargoList.toString());
        // Extract IDs from new and existing cargo lists
        List newCargoIds =
            newCargoList.map((booking) => booking['id']).toList();
        List existingCargoIds =
            existingCargoList.map((booking) => booking['id']).toList();
        // Determine IDs to add and remove
        List idsToAdd =
            newCargoIds.where((id) => !existingCargoIds.contains(id)).toList();
        print('idsToAdd' + idsToAdd.toString());
        List idsToRemove =
            existingCargoIds.where((id) => !newCargoIds.contains(id)).toList();
        // Remove bookings not present in the new data
        existingCargoList
            .removeWhere((booking) => idsToRemove.contains(booking['id']));
        print("id to remove");
        print(idsToRemove);

        // Add new bookings
        for (var newBooking in newCargoList) {
          var existingBooking = existingCargoList.firstWhere(
            (booking) => booking['id'] == newBooking['id'],
            orElse: () => null,
          );

          if (existingBooking != null) {
            // Update customer_offer_price for existing booking
            existingBooking['customer_offer_price'] =
                newBooking['customer_offer_price'];
          } else if (idsToAdd.contains(newBooking['id'])) {
            // Add new booking to the list
            var getCargoResult =
                await NewCargoBookingGroup.getCargoBookingWithIdCall.call(
              authToken: FFAppState().authtoken,
              cargoBookingId: newBooking['id'],
              driverId: FFAppState().DriverId,
              graphurl: FFAppConstants.bookgraphqlurl,
            );
            if ((getCargoResult?.succeeded ?? true)) {
              var booking =
                  NewCargoBookingGroup.getCargoBookingWithIdCall.cargoBooking(
                (getCargoResult?.jsonBody ?? ''),
              );
              if (FFAppState().language == "tamil") {
                final pickupLocation = booking['pickup_location'];
                final dropLocation = booking['drop_location'];

                var translatedPickup = await _translateText(pickupLocation);
                var translatedDrop = await _translateText(dropLocation);

                booking['pickup_location'] = translatedPickup;
                booking['drop_location'] = translatedDrop;
              }
              existingCargoList.add(booking);
              final bookingId = booking['id'];
              final transId = booking['cargo_bidding_prices'][0]['id'];

              await NewCargoBookingGroup.updateCargoRingStatsCall.call(
                authToken: FFAppState().authtoken,
                transId: transId,
                bookingId: bookingId,
                graphurl: FFAppConstants.bookgraphqlurl,
              );
            }
          }
        }
        // Update the state with the modified list
        print("existingCargoList" + existingCargoList.toString());
        FFAppState().update(() {
          FFAppState().cargoRequestList = existingCargoList;
        });

        return data;
      } else {
        FFAppState().update(() {
          FFAppState().cargoRequestList = [];
        });
      }
    }).onError(
      (error) => print("Error"),
    );
  }

  Future<String> _translateText(String text) async {
    final response = await http.get(
      Uri.parse(
        'https://translation.googleapis.com/language/translate/v2?q=$text&source=en&target=ta&key=AIzaSyDyN6xCNA_t1eFVCrCHHSA5wlFcaPWqTzw',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      print(data['data']['translations'][0]['translatedText']);
      return data['data']['translations'][0]['translatedText'];
    } else {
      return "";
    }
  }

  showErrorMessage(String message, String type) async {
    // await actions.showToastMessage(context, message, type);
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
