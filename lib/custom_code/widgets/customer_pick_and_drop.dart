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

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;
import 'package:http/http.dart' as http;
import 'dart:async';
import 'package:hasura_connect/hasura_connect.dart';
import 'dart:convert';
import 'dart:math';

import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:zoom_value_calculator/zoom_value_calculator.dart';

class CustomerPickAndDrop extends StatefulWidget {
  const CustomerPickAndDrop({
    Key? key,
    this.width,
    this.height,
    this.currentLocationParam,
    this.destinationLocationParam,
  }) : super(key: key);

  final double? width;
  final double? height;
  final LatLng? currentLocationParam;
  final LatLng? destinationLocationParam;

  @override
  _CustomerPickAndDropState createState() => _CustomerPickAndDropState();
}

class _CustomerPickAndDropState extends State<CustomerPickAndDrop> {
  maps.GoogleMapController? mapController; //contrller for Google map
  maps.CameraPosition? cameraPosition;
  var idealZoomValue = 0.0;
  Set<maps.Polyline> _polylines = Set<maps.Polyline>();

  late maps.LatLng startPoint = maps.LatLng(
      widget.currentLocationParam!.latitude,
      widget.currentLocationParam!.longitude);
  late maps.LatLng endPoint = maps.LatLng(
      widget.destinationLocationParam!.latitude,
      widget.destinationLocationParam!.longitude);

  Set<maps.Marker> markers = {};
  List<maps.Marker> listmarkers = [];

  List<maps.LatLng> routeCoords = [];
  List<maps.LatLng> animatedPoints = [];
  List<maps.LatLng> routeCoordsFitmap = [];

  Uint8List fromLocationImage = const Base64Decoder().convert(
      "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");
  Uint8List toLocationImage = const Base64Decoder().convert(
      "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");
  maps.BitmapDescriptor fromLocationIcon = maps.BitmapDescriptor.defaultMarker;
  maps.BitmapDescriptor toLocationIcon = maps.BitmapDescriptor.defaultMarker;
  String geoApiKey = FFAppConstants.geoiApiKey;

  Timer? animationTimer;

  @override
  void initState() {
    print('currentLocationParam ${widget.currentLocationParam}');
    super.initState();
    var ZoomValue = MapsCalculator.getZoomForGoogleMaps({
      'lat_a': widget.currentLocationParam!.latitude,
      'lat_b': widget.destinationLocationParam!.latitude,
      'lng_a': widget.currentLocationParam!.longitude,
      'lng_b': widget.destinationLocationParam!.longitude,
    });
    setState(() {
      idealZoomValue = ZoomValue - 1;
    });
    print('idealZoomValue $idealZoomValue');
    routeCoords = [];
    _addmarker();
  }

  @override
  void dispose() {
    mapController?.dispose();
    animationTimer?.cancel();

    super.dispose();
  }

  void _onMapCreated(maps.GoogleMapController controller) {
    mapController = controller;
  }

  maps.LatLng findMidpoint(maps.LatLng point1, maps.LatLng point2) {
    // Convert latitude and longitude from degrees to radians
    double lat1 = point1.latitude * pi / 180;
    double lon1 = point1.longitude * pi / 180;
    double lat2 = point2.latitude * pi / 180;
    double lon2 = point2.longitude * pi / 180;

    // Calculate the midpoint
    double dLon = lon2 - lon1;

    double Bx = cos(lat2) * cos(dLon);
    double By = cos(lat2) * sin(dLon);

    double midLat = atan2(sin(lat1) + sin(lat2),
        sqrt((cos(lat1) + Bx) * (cos(lat1) + Bx) + By * By));
    double midLon = lon1 + atan2(By, cos(lat1) + Bx);

    // Convert midpoint from radians to degrees
    midLat = midLat * 180 / pi;
    midLon = midLon * 180 / pi;
    print('midLat $midLat');
    print('midLon $midLon');
    return maps.LatLng(midLat, midLon);
  }

  @override
  Widget build(BuildContext context) {
    return maps.GoogleMap(
      initialCameraPosition: maps.CameraPosition(
          target: findMidpoint(startPoint, endPoint), zoom: idealZoomValue),
      onMapCreated: _onMapCreated,
      myLocationEnabled: false,
      polylines: _polylines,
      markers: markers,
      zoomControlsEnabled: true,
      zoomGesturesEnabled: true,
      rotateGesturesEnabled: false,
      scrollGesturesEnabled: false,
      myLocationButtonEnabled: false,
    );
  }

  _addmarker() async {
    markers.add(maps.Marker(
      markerId: maps.MarkerId('start'),
      position: startPoint,
      icon: maps.BitmapDescriptor.fromBytes(fromLocationImage,
          size: Size(60, 60)),
    ));
    listmarkers.add(maps.Marker(
      markerId: maps.MarkerId('start'),
      position: startPoint,
      icon: maps.BitmapDescriptor.fromBytes(fromLocationImage,
          size: Size(60, 60)),
    ));
    print(startPoint);
    print(endPoint);
    // get the route from start to end points

    markers.add(maps.Marker(
      markerId: maps.MarkerId('end'),
      position: endPoint,
      icon:
          maps.BitmapDescriptor.fromBytes(toLocationImage, size: Size(60, 60)),
    ));
    listmarkers.add(maps.Marker(
      markerId: maps.MarkerId('end'),
      position: endPoint,
      icon:
          maps.BitmapDescriptor.fromBytes(toLocationImage, size: Size(60, 60)),
    ));
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
