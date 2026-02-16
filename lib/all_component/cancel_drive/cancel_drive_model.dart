import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'cancel_drive_widget.dart' show CancelDriveWidget;
import 'package:flutter/material.dart';

class CancelDriveModel extends FlutterFlowModel<CancelDriveWidget> {
  ///  Local state fields for this component.

  int? selectedid;

  dynamic selectedJson;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Cancel Booking Driver)] action in Button widget.
  ApiCallResponse? cancelBooking12;

  /// Query cache managers for this widget.

  final _cancelRideManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cancelRide({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cancelRideManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCancelRideCache() => _cancelRideManager.clear();
  void clearCancelRideCacheKey(String? uniqueKey) =>
      _cancelRideManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearCancelRideCache();
  }
}
