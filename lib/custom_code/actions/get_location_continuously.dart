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
import '/flutter_flow/custom_functions.dart' as functions;

import 'index.dart'; // Imports other custom actions

import 'dart:convert';

import 'index.dart'; // Imports other custom actions

import 'package:location/location.dart';
// http package
import 'package:http/http.dart' as http;
// GeolocatorPlatform
import 'dart:math';
import 'dart:async';

import '/backend/api_requests/api_calls.dart';
import '/custom_code/actions/index.dart' as actions;

import 'package:hasura_connect/hasura_connect.dart';
import 'package:just_audio/just_audio.dart';
import 'package:get_it/get_it.dart';

double lastLat = 0.0;
double lastLng = 0.0;

class CargoBookingService {
  HasuraConnect? hasuraConnectCargo;

  startCargoBookingSubscription() async {
    if (hasuraConnectCargo != null) {
      hasuraConnectCargo!.dispose();
    }

    String domainUrl = FFAppConstants.bookgraphqlurl;
    String url = 'https://$domainUrl/v1/graphql';
    String authtoken = FFAppState().authtoken;

    hasuraConnectCargo = HasuraConnect(
      url,
      headers: {
        "Authorization": "Bearer $authtoken",
        // Add any other headers if needed
      },
      reconnectionAttempt: 100,
    );
    await cargobookingrequstList(hasuraConnectCargo!);
  }

  checkCargoBookingSubscription() async {
    if (hasuraConnectCargo!.isConnected == false) {
      String domainUrl = FFAppConstants.bookgraphqlurl;
      String url = 'https://$domainUrl/v1/graphql';
      String authtoken = FFAppState().authtoken;

      hasuraConnectCargo = HasuraConnect(
        url,
        headers: {
          "Authorization": "Bearer $authtoken",
          // Add any other headers if needed
        },
        reconnectionAttempt: 100,
      );
      await cargobookingrequstList(hasuraConnectCargo!);
    }
  }

  void stopCargoBookingSubscription() {
    hasuraConnectCargo?.dispose();
  }
}

// HasuraConnect? hasuraConnectCargo;
StreamSubscription<LocationData>? _locationSubscription;
final player = AudioPlayer();

Future getLocationContinuously() async {
  // Add your function code here!
  if (!GetIt.instance.isRegistered<CargoBookingService>()) {
    GetIt.instance
        .registerSingleton<CargoBookingService>(CargoBookingService());
    print('CargoBookingService registered successfully.');
  }
  Location location = new Location();

  bool _serviceEnabled;
  PermissionStatus _permissionGranted;
  LocationData _locationData;
  String domainUrl = FFAppConstants.bookgraphqlurl;
  String url = 'https://$domainUrl/v1/graphql';
  String authtoken = FFAppState().authtoken;

  if (FFAppState().drivercargostatus) {
    LatLng? currentUserLocationValue;
    currentUserLocationValue =
        await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
    var driverTrackUpdate =
        await DriverAPIGroup.driverTrackValueUpdateCall.call(
      authToken: FFAppState().authtoken,
      trackLatitude: getJsonField(
        functions.getLatLngByLocation(currentUserLocationValue),
        r'''$.lat''',
      ).toString(),
      trackLongitude: getJsonField(
        functions.getLatLngByLocation(currentUserLocationValue),
        r'''$.lng''',
      ).toString(),
      driverId: FFAppState().DriverId,
      trackRotation: 0.0,
      graphurl: FFAppConstants.bookgraphqlurl,
    );
    if ((driverTrackUpdate?.succeeded ?? true)) {
      print("CargoTrack Updated");
    }
  }
  // HasuraConnect hasuraConnect = HasuraConnect(url,
  //     headers: {
  //       "Authorization": "Bearer $authtoken",
  //       // Add any other headers if needed
  //     },
  //     reconnectionAttempt: 50);

  // hasuraConnectCargo = HasuraConnect(
  //   url,
  //   headers: {
  //     "Authorization": "Bearer $authtoken",
  //     // Add any other headers if needed
  //   },
  //   reconnectionAttempt: 100,
  // );
  final CargoBookingService cargoBookingService =
      GetIt.instance<CargoBookingService>();

  // call hasura connection
  // ridebookingrequstList(context, hasuraConnect);
  cargoBookingService.startCargoBookingSubscription();

  // check sevice enabled or not
  _serviceEnabled = await location.serviceEnabled();
  if (!_serviceEnabled) {
    _serviceEnabled = await location.requestService();
  }
  // check permission granted or not
  _permissionGranted = await location.hasPermission();
  if (_permissionGranted == PermissionStatus.denied) {
    _permissionGranted = await location.requestPermission();
  }
  // Location location = new Location();
  // enable background mode
  location.enableBackgroundMode(enable: true);
  DateTime? _lastApiCallTime = DateTime.now();

  // find background location enable or not
  bool _backgroundModeEnabled = await location.isBackgroundModeEnabled();
  if (_backgroundModeEnabled) {
    _locationData = await location.getLocation();
    if (_locationSubscription != null) {
      _locationSubscription!.cancel();
    }
    _locationSubscription =
        location.onLocationChanged.listen((LocationData currentLocation) async {
      // Use current location

      DateTime currentTime = DateTime.now();
      // int duration = FFAppState().drivertrackduration;
      // var time = currentTime.difference(_lastApiCallTime!).inSeconds ?? 0;
      if (_lastApiCallTime == null ||
          currentTime.difference(_lastApiCallTime!).inSeconds >= 120) {
        _lastApiCallTime = currentTime;
        _locationData = currentLocation;
        double? lat = _locationData.latitude;
        double? long = _locationData.longitude;
        // get camera position
        double? bearing = _locationData.heading;

        if (FFAppState().drivercargostatus) {
          var driverTrackUpdate =
              await DriverAPIGroup.driverTrackValueUpdateCall.call(
            authToken: FFAppState().authtoken,
            trackLatitude: '$lat',
            trackLongitude: '$long',
            driverId: FFAppState().DriverId,
            trackRotation: bearing,
            graphurl: FFAppConstants.bookgraphqlurl,
          );
          if ((driverTrackUpdate?.succeeded ?? true)) {
            print("CargoTrack Updated");
          }
        }
        // bool connectionStatus = hasuraConnect.isConnected;

        // if (connectionStatus == false) {
        //   // connect hasura again
        //   await getLocationContinuously(context);
        // }
        // bool connectionStatusCargo = hasuraConnectCargo!.isConnected;
        // print("connectionStatusCargo: $connectionStatusCargo");
        // if (connectionStatusCargo == false) {
        //   print("connectionStatusCargo disconnected: $connectionStatusCargo");

        //   await getLocationContinuously();
        // }
        cargoBookingService.checkCargoBookingSubscription();
      }
    });
  }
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

onNewLocation(double newLat, double newLng) {
  double bearing = calculateBearing(lastLat, lastLng, newLat, newLng);
  // Update last known location
  lastLat = newLat;
  lastLng = newLng;
  print("bearing: $bearing");
  return bearing;
  // Use the bearing as needed
}

double calculateBearing(double lat1, double lon1, double lat2, double lon2) {
  var lat1Rad = _degreesToRadians(lat1);
  var lat2Rad = _degreesToRadians(lat2);
  var deltaLonRad = _degreesToRadians(lon2 - lon1);

  var y = sin(deltaLonRad) * cos(lat2Rad);
  var x = cos(lat1Rad) * sin(lat2Rad) -
      sin(lat1Rad) * cos(lat2Rad) * cos(deltaLonRad);
  var bearing = atan2(y, x);

  return (_radiansToDegrees(bearing) + 360) % 360; // Normalize to 0-360
}

double _degreesToRadians(double degrees) {
  return degrees * pi / 180;
}

double _radiansToDegrees(double radians) {
  return radians * 180 / pi;
}

// cargo booking request subscription

cargobookingrequstList(hasuraConnectCargo) async {
  bool firstTime = false;
  int driverId = FFAppState().DriverId;
  var authtoken = FFAppState().authtoken;

  // check hasura connection

  String cargoBookDraftSubscription = """
      subscription MySubscription {
        cargo_booking(where: {booking_status: {_eq: "draft"}, cargo_bidding_prices: {driver_id: {_eq: $driverId}}}, order_by: {id: desc}) {
          id
          customer_offer_price  
          cargo_bidding_prices(where: {driver_id: {_eq: $driverId}}) {        
          amount
          request_status
          }   
        }
      }

    """;

  print(cargoBookDraftSubscription);
  Snapshot cargoBookSnapshot =
      await hasuraConnectCargo.subscription(cargoBookDraftSubscription);

  cargoBookSnapshot.listen((data) async {
    print("cargoBookSnapshot");
    print(data);
    if (data != null &&
        authtoken != "" &&
        authtoken != null &&
        FFAppState().drivercargostatus == true) {
      if (data["data"]["cargo_booking"].length > 0) {
        List newCargoList = data["data"]["cargo_booking"];
        List existingCargoList = FFAppState().cargoRequestList;

        // Extract IDs from new and existing cargo lists
        List newCargoIds =
            newCargoList.map((booking) => booking['id']).toList();
        List existingCargoIds =
            existingCargoList.map((booking) => booking['id']).toList();
        // Determine IDs to add and remove
        List idsToAdd =
            newCargoIds.where((id) => !existingCargoIds.contains(id)).toList();
        List idsToRemove =
            existingCargoIds.where((id) => !newCargoIds.contains(id)).toList();
        // Remove bookings not present in the new data
        existingCargoList
            .removeWhere((booking) => idsToRemove.contains(booking['id']));
        print("id to remove");
        print(idsToRemove);
        if (idsToRemove.length > 0) {
          await actions.audioControl(
            'stop',
          );
        }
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
              await actions.audioControl(
                'play',
              );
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
        FFAppState().update(() {
          FFAppState().cargoRequestList = existingCargoList;
        });

        return data;
      } else {
        await actions.audioControl(
          'stop',
        );
        FFAppState().update(() {
          FFAppState().cargoRequestList = [];
        });
      }

      if (!firstTime) {
        firstTime = true;
      }
    }
  }).onError(
    (error) => print("Error"),
  );
}

_playSoundCargo() async {
  await player.setUrl('https://track.semja.in/ringtone.mp3');
  // await startVibration();

  player.setVolume(1.0);
  if (player.playing) {
    await player.stop();
  }
  player.play();
}
