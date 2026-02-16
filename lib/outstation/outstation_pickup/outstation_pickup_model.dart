import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'outstation_pickup_widget.dart' show OutstationPickupWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class OutstationPickupModel extends FlutterFlowModel<OutstationPickupWidget> {
  ///  Local state fields for this page.

  String mapmode = 'route';

  String? checkbox = 'cash';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Phone Number Get)] action in Icon widget.
  ApiCallResponse? phoneNumberGet;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController;

  // Stores action output result for [Backend Call - API (Outstation Status Paid Change)] action in Button widget.
  ApiCallResponse? bookingCompleteResult;

  /// Query cache managers for this widget.

  final _outstationViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> outstationView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _outstationViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOutstationViewCache() => _outstationViewManager.clear();
  void clearOutstationViewCacheKey(String? uniqueKey) =>
      _outstationViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    expandableExpandableController.dispose();

    /// Dispose query cache managers for this widget.

    clearOutstationViewCache();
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
