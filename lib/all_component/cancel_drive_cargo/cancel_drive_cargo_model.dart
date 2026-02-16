import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'cancel_drive_cargo_widget.dart' show CancelDriveCargoWidget;
import 'package:flutter/material.dart';

class CancelDriveCargoModel extends FlutterFlowModel<CancelDriveCargoWidget> {
  ///  Local state fields for this component.

  int? selectedid;

  dynamic selectedJson;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Cargo Booking View Confirm)] action in Button widget.
  ApiCallResponse? cargobookView;
  // Stores action output result for [Backend Call - API (Cancel Location Update)] action in Button widget.
  ApiCallResponse? cancelLoactionUpdate;
  // Stores action output result for [Backend Call - API (Cargo Rechange To Draft)] action in Button widget.
  ApiCallResponse? canceldraft;
  // Stores action output result for [Backend Call - API (First Cancel Reason Update)] action in Button widget.
  ApiCallResponse? firstCancelReasonUpdate;
  // Stores action output result for [Backend Call - API (Cargo Cancel Reason)] action in Button widget.
  ApiCallResponse? cancelBooking121;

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
