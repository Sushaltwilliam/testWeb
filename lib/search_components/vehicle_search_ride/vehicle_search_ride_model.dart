import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'vehicle_search_ride_widget.dart' show VehicleSearchRideWidget;
import 'package:flutter/material.dart';

class VehicleSearchRideModel extends FlutterFlowModel<VehicleSearchRideWidget> {
  ///  Local state fields for this component.

  List<String> rideList = ['Bike', 'Auto', 'Ride'];
  void addToRideList(String item) => rideList.add(item);
  void removeFromRideList(String item) => rideList.remove(item);
  void removeAtIndexFromRideList(int index) => rideList.removeAt(index);
  void insertAtIndexInRideList(int index, String item) =>
      rideList.insert(index, item);
  void updateRideListAtIndex(int index, Function(String) updateFn) =>
      rideList[index] = updateFn(rideList[index]);

  List<String> outstationLIst = ['Ride', 'Outstation'];
  void addToOutstationLIst(String item) => outstationLIst.add(item);
  void removeFromOutstationLIst(String item) => outstationLIst.remove(item);
  void removeAtIndexFromOutstationLIst(int index) =>
      outstationLIst.removeAt(index);
  void insertAtIndexInOutstationLIst(int index, String item) =>
      outstationLIst.insert(index, item);
  void updateOutstationLIstAtIndex(int index, Function(String) updateFn) =>
      outstationLIst[index] = updateFn(outstationLIst[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Vehicle Type Get Through Vehicle Category)] action in Column widget.
  ApiCallResponse? typeGet;

  /// Query cache managers for this widget.

  final _vehiclesearchManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> vehiclesearch({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _vehiclesearchManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearVehiclesearchCache() => _vehiclesearchManager.clear();
  void clearVehiclesearchCacheKey(String? uniqueKey) =>
      _vehiclesearchManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearVehiclesearchCache();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
