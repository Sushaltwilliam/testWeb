import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'no_booking_widget.dart' show NoBookingWidget;
import 'package:flutter/material.dart';

class NoBookingModel extends FlutterFlowModel<NoBookingWidget> {
  ///  Local state fields for this page.

  bool copyValue = false;

  /// Query cache managers for this widget.

  final _driverRefERRALManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverRefERRAL({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverRefERRALManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverRefERRALCache() => _driverRefERRALManager.clear();
  void clearDriverRefERRALCacheKey(String? uniqueKey) =>
      _driverRefERRALManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverRefERRALCache();
  }
}
