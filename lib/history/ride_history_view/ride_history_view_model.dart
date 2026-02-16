import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'ride_history_view_widget.dart' show RideHistoryViewWidget;
import 'package:flutter/material.dart';

class RideHistoryViewModel extends FlutterFlowModel<RideHistoryViewWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Driver Info New)] action in Button widget.
  ApiCallResponse? verificationEmail;
  // Stores action output result for [Backend Call - API (Invoice Email)] action in Button widget.
  ApiCallResponse? invoiceEmail;

  /// Query cache managers for this widget.

  final _rideHistoryViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> rideHistoryView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _rideHistoryViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearRideHistoryViewCache() => _rideHistoryViewManager.clear();
  void clearRideHistoryViewCacheKey(String? uniqueKey) =>
      _rideHistoryViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearRideHistoryViewCache();
  }
}
