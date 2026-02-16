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

import '/custom_code/actions/index.dart'; // Imports custom actions
// Begin custom widget code

import 'index.dart'; // Imports other custom widgets

// ignore: implementation_imports

// import 'package:http/http.dart' as http;
import 'dart:async';

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:ui';

Future alltimeLocationTrack(BuildContext context) async {
  var prefs = await SharedPreferences.getInstance();

  var driver_id = prefs.getInt('ff_DriverId') ?? 0;
  bool cargoStatus = prefs.getBool('ff_drivercargostatus') ?? false;
  var authToken = prefs.getString('ff_authtoken') ?? "";

  if (cargoStatus) {
    LatLng? currentUserLocationValue;
    currentUserLocationValue =
        await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
    var driverTrackUpdate =
        await DriverAPIGroup.driverTrackValueUpdateCall.call(
      authToken: authToken,
      trackLatitude: getJsonField(
        functions.getLatLngByLocation(currentUserLocationValue),
        r'''$.lat''',
      ).toString(),
      trackLongitude: getJsonField(
        functions.getLatLngByLocation(currentUserLocationValue),
        r'''$.lng''',
      ).toString(),
      driverId: driver_id,
      trackRotation: 0.0,
      graphurl: FFAppConstants.bookgraphqlurl,
    );
    if ((driverTrackUpdate?.succeeded ?? true)) {
      print("CargoTrack Updated");
    }
  }
  initPlatformState();
  // Add your function code here!
}

@pragma('vm:entry-point')
Future<void> onStart(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });

    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }

  service.on('stopService').listen((event) {
    service.stopSelf();
  });

  // Periodic task for face detection with location
  Timer.periodic(const Duration(seconds: 5), (timer) async {
    try {
      Position position = await getCurrentLocation();
      double lat = position.latitude;
      double lng = position.longitude;
      print('Location: $lat, $lng'); // Print location
      var prefs = await SharedPreferences.getInstance();

      // await setLogPosition(_count, locationDto);
      // Perform custom action based on the app state
      var driver_id = prefs.getInt('ff_DriverId') ?? 0;
      var driverTrackUpdate =
          await DriverAPIGroup.driverTrackValueUpdateCall.call(
        trackLatitude: lat.toString(),
        trackLongitude: lng.toString(),
        driverId: driver_id,
        trackRotation: 0.0,
        authToken: prefs.getString('ff_authtoken') ?? "",
        graphurl: FFAppConstants.bookgraphqlurl,
      );
      print('Responce: ${driver_id}');
      print('Responce: ${FFAppConstants.bookgraphqlurl}');

      if ((driverTrackUpdate?.succeeded ?? true)) {
        print("Location Updated");
      } else {
        // responce error
        print(driverTrackUpdate.jsonBody);
      }
    } catch (e) {
      print('Error getting location: $e');
      if (service is AndroidServiceInstance) {
        if (await service.isForegroundService()) {
          service.setForegroundNotificationInfo(
            title: "Face Detection Running",
            content: "Last check: ${DateTime.now()} - Location unavailable",
          );
        }
      }
    }
  });
}

// -------------------------------------------------------------------------------------------------------------------
Future<void> initPlatformState() async {
  final service = FlutterBackgroundService();

  // Configure notifications
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'location_tracking_service',
    'Alltime Location Tracking',
    description: 'Running in the background',
    importance: Importance.high,
  );

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await service.configure(
    iosConfiguration: IosConfiguration(
      autoStart: true,
      onForeground: onStart,
      onBackground: onIosBackground,
    ),
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      autoStart: true,
      isForegroundMode: true,
      notificationChannelId: 'location_tracking_service',
      initialNotificationTitle: 'Alltime Location Tracking',
      initialNotificationContent: 'Running in the background',
      foregroundServiceNotificationId: 888,
    ),
  );
}

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  return true;
}

// Function to get current location
Future<Position> getCurrentLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception('Location permissions are denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception('Location permissions are permanently denied');
  }

  // Get the current position with high accuracy
  return await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );
}
