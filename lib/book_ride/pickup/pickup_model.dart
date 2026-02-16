import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'pickup_widget.dart' show PickupWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class PickupModel extends FlutterFlowModel<PickupWidget> {
  ///  Local state fields for this page.

  String mapmode = 'route';

  String? checkbox = 'cash';

  ///  State fields for stateful widgets in this page.

  bool apiRequestCompleted2 = false;
  String? apiRequestLastUniqueKey2;
  bool apiRequestCompleted1 = false;
  String? apiRequestLastUniqueKey1;
  // Stores action output result for [Backend Call - API (SOS List)] action in Button widget.
  ApiCallResponse? soslist;
  // Stores action output result for [Backend Call - API (Phone Number Get)] action in Icon widget.
  ApiCallResponse? phoneNumberGet;
  // Stores action output result for [Backend Call - API (Get Chat Channel Id)] action in Container widget.
  ApiCallResponse? getChannelIdResult;
  // Stores action output result for [Backend Call - API (Check Destination)] action in Button widget.
  ApiCallResponse? checkDestination;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController;

  // Stores action output result for [Backend Call - API (Booking Payment Paid Change)] action in Button widget.
  ApiCallResponse? bookingCompleteResult;

  /// Query cache managers for this widget.

  final _bookingViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> bookingView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _bookingViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBookingViewCache() => _bookingViewManager.clear();
  void clearBookingViewCacheKey(String? uniqueKey) =>
      _bookingViewManager.clearRequest(uniqueKey);

  final _bookingConfirmViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> bookingConfirmView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _bookingConfirmViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBookingConfirmViewCache() => _bookingConfirmViewManager.clear();
  void clearBookingConfirmViewCacheKey(String? uniqueKey) =>
      _bookingConfirmViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    expandableExpandableController.dispose();

    /// Dispose query cache managers for this widget.

    clearBookingViewCache();

    clearBookingConfirmViewCache();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted2;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForApiRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted1;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
