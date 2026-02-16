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

import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'dart:async';

class DriverMap extends StatefulWidget {
  const DriverMap({
    Key? key,
    this.width,
    this.height,
    this.currentLocation,
  }) : super(key: key);

  final double? width;
  final double? height;
  final LatLng? currentLocation;

  @override
  _DriverMapState createState() => _DriverMapState();
}

class _DriverMapState extends State<DriverMap> {
  late double latitude; // Declare a variable to hold the latitude
  late double longitude; // Declare a variable to hold the longitude
  Set<maps.Marker> _markers = {};
  @override
  void initState() {
    super.initState();

    // Initialize the latitude with the value from widget's currentLocation
    latitude = widget.currentLocation?.latitude ?? 0.0;
    longitude = widget.currentLocation?.longitude ?? 0.0;
    print('Latitude: $latitude');
    print('Longitude: $longitude');
    setState(() {
      _markers.add(maps.Marker(
        markerId: maps.MarkerId('dynamicMarker'),
        position: maps.LatLng(latitude, longitude),
        infoWindow: maps.InfoWindow(title: 'Dynamic Marker'),
      ));
    });
    // Rest of your initState code
    lastCameraPosition = maps.CameraPosition(
      target: maps.LatLng(latitude, longitude),
      zoom: 8.0,
    );
  }

  late maps.GoogleMapController mapController;
  maps.CameraPosition? lastCameraPosition;

  _onCameraMove(maps.CameraPosition position) async {
    setState(() {
      _markers.clear(); // Clear the old marker
      _markers.add(maps.Marker(
        markerId: maps.MarkerId('dynamicMarker'),
        position: position.target,
        infoWindow: maps.InfoWindow(title: 'Dynamic Marker'),
      ));
      // get the address from the current position
    });
    lastCameraPosition = position;
  }

  void _onMapCreated(maps.GoogleMapController controller) {
    mapController = controller;
  }

  _onCameraIdle() async {
    maps.CameraPosition position = lastCameraPosition!;
    if (position.target.latitude != 'null' &&
        position.target.longitude != 'null') {
      try {
        FFAppState().update(() {
          FFAppState().mapInteraction = false;
        });
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return maps.GoogleMap(
      initialCameraPosition: maps.CameraPosition(
        target: maps.LatLng(latitude, longitude),
        zoom: 14.0,
      ),
      // myLocationEnabled: true,
      onMapCreated: _onMapCreated,

      onCameraMove: _onCameraMove,
      onCameraIdle: _onCameraIdle,

      onCameraMoveStarted: () {
        FFAppState().update(() {
          FFAppState().mapInteraction = true;
        });
      },
      markers: _markers,
    );
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
