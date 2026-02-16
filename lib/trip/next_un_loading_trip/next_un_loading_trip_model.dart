import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'next_un_loading_trip_widget.dart' show NextUnLoadingTripWidget;
import 'package:flutter/material.dart';

class NextUnLoadingTripModel extends FlutterFlowModel<NextUnLoadingTripWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for currenlocation widget.
  FocusNode? currenlocationFocusNode;
  TextEditingController? currenlocationTextController;
  String? Function(BuildContext, String?)?
      currenlocationTextControllerValidator;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Place Details)] action in Row widget.
  ApiCallResponse? placedetails;
  // Stores action output result for [Backend Call - API (Lat Lag to address)] action in Button widget.
  ApiCallResponse? fromCurrentAddress1;

  /// Query cache managers for this widget.

  final _nextLoadingTripManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> nextLoadingTrip({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _nextLoadingTripManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearNextLoadingTripCache() => _nextLoadingTripManager.clear();
  void clearNextLoadingTripCacheKey(String? uniqueKey) =>
      _nextLoadingTripManager.clearRequest(uniqueKey);

  final _lOADINGENDManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> lOADINGEND({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _lOADINGENDManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLOADINGENDCache() => _lOADINGENDManager.clear();
  void clearLOADINGENDCacheKey(String? uniqueKey) =>
      _lOADINGENDManager.clearRequest(uniqueKey);

  final _loadingInitialManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> loadingInitial({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _loadingInitialManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLoadingInitialCache() => _loadingInitialManager.clear();
  void clearLoadingInitialCacheKey(String? uniqueKey) =>
      _loadingInitialManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    currenlocationFocusNode?.dispose();
    currenlocationTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearNextLoadingTripCache();

    clearLOADINGENDCache();

    clearLoadingInitialCache();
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
