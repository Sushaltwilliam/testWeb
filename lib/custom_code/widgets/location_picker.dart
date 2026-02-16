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

import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

class LocationPicker extends StatefulWidget {
  const LocationPicker({
    super.key,
    this.width,
    this.height,
    this.currentLocation,
    this.refreshAction,
  });

  final double? width;
  final double? height;
  final LatLng? currentLocation;
  final Future Function(bool? isstarted)? refreshAction;

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  late double latitude; // Declare a variable to hold the latitude
  late double longitude; // Declare a variable to hold the longitude
  Timer? _debounce;
  Set<maps.Marker> _markers = {};
  Uint8List bytesImage = const Base64Decoder().convert(
      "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");
  @override
  void initState() {
    super.initState();

    // Initialize the latitude with the value from widget's currentLocation
    latitude = widget.currentLocation?.latitude ?? 0.0;
    longitude = widget.currentLocation?.longitude ?? 0.0;

    setState(() {
      // _markers.add(maps.Marker(
      //   markerId: maps.MarkerId('dynamicMarker'),
      //   position: maps.LatLng(latitude, longitude),
      //   infoWindow:
      //       maps.InfoWindow(title: FFAppState().currentAddressSelection),
      //   icon: maps.BitmapDescriptor.fromBytes(bytesImage, size: Size(60, 60)),
      // ));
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
    // if (_debounce?.isActive ?? false) _debounce?.cancel();
    // _debounce = Timer(const Duration(milliseconds: 500), () {
    // Update your marker here
    // setState(() {
    // _markers.clear(); // Clear the old marker
    // _markers.add(maps.Marker(
    //   markerId: maps.MarkerId('dynamicMarker'),
    //   position: position.target,
    //   infoWindow:
    //       maps.InfoWindow(title: FFAppState().currentAddressSelection),
    //   icon: maps.BitmapDescriptor.fromBytes(bytesImage, size: Size(60, 60)),
    // ));
    // });
    // });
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
        // List<Placemark> placemarks = await placemarkFromCoordinates(
        var lat = position.target.latitude;
        var lng = position.target.longitude;
        // );
        // if (placemarks.isNotEmpty) {
        //   Placemark placemark = placemarks.first;
        String url =
            'https://location.semja.in/lat_to_ad?latitude=$lat&longitude=$lng';
        print('url: $url');
        var response = await http.get(Uri.parse(url));
        print(response.body);
        var data = jsonDecode(response.body);
        print(data);
        // "${placemark.name}, ${placemark.subLocality}, ${placemark.locality}, ${placemark.administrativeArea} ${placemark.postalCode}, ${placemark.country}";
        if (data['status'] == 200) {
          FFAppState().update(() {
            FFAppState().currentAddressSelection = data['full_address'];
            FFAppState().currentLocationSelection = LatLng(
              position.target.latitude,
              position.target.longitude,
            );
          });
          widget.refreshAction!(false);
        }
        // }
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Stack(
        children: [
          maps.GoogleMap(
            initialCameraPosition: maps.CameraPosition(
              target: maps.LatLng(latitude, longitude),
              zoom: 16.0,
            ),
            // myLocationEnabled: true,
            mapType: maps.MapType.terrain,
            onMapCreated: _onMapCreated,
            zoomControlsEnabled: false,
            myLocationEnabled: true,
            onCameraMoveStarted: () {
              widget.refreshAction!(true);
            },
            onCameraMove: _onCameraMove,
            onCameraIdle: _onCameraIdle,
            markers: _markers,
          ),
          Align(
            alignment: AlignmentDirectional(0, -0.12),
            child: Image.asset(
              'assets/images/marker.png', // Replace with your image asset path
              height: 38.0,
              width: 38.0,
            ),
          ),
        ],
      ),
    ]);
  }

  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
