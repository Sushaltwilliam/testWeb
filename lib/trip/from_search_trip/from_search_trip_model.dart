import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'from_search_trip_widget.dart' show FromSearchTripWidget;
import 'package:flutter/material.dart';

class FromSearchTripModel extends FlutterFlowModel<FromSearchTripWidget> {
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

  final _fromSearchHistoryManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> fromSearchHistory({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _fromSearchHistoryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearFromSearchHistoryCache() => _fromSearchHistoryManager.clear();
  void clearFromSearchHistoryCacheKey(String? uniqueKey) =>
      _fromSearchHistoryManager.clearRequest(uniqueKey);

  final _fromHistoryUnitManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> fromHistoryUnit({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _fromHistoryUnitManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearFromHistoryUnitCache() => _fromHistoryUnitManager.clear();
  void clearFromHistoryUnitCacheKey(String? uniqueKey) =>
      _fromHistoryUnitManager.clearRequest(uniqueKey);

  final _fromInitialCallManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> fromInitialCall({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _fromInitialCallManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearFromInitialCallCache() => _fromInitialCallManager.clear();
  void clearFromInitialCallCacheKey(String? uniqueKey) =>
      _fromInitialCallManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    currenlocationFocusNode?.dispose();
    currenlocationTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearFromSearchHistoryCache();

    clearFromHistoryUnitCache();

    clearFromInitialCallCache();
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
