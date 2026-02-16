import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'cargo_reason_fro_completed_widget.dart'
    show CargoReasonFroCompletedWidget;
import 'package:flutter/material.dart';

class CargoReasonFroCompletedModel
    extends FlutterFlowModel<CargoReasonFroCompletedWidget> {
  ///  Local state fields for this component.

  int? selectedId;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Update Predest Reason Cargo)] action in Button widget.
  ApiCallResponse? distanceUpdate;

  /// Query cache managers for this widget.

  final _reasonForCompleteManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> reasonForComplete({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _reasonForCompleteManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearReasonForCompleteCache() => _reasonForCompleteManager.clear();
  void clearReasonForCompleteCacheKey(String? uniqueKey) =>
      _reasonForCompleteManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearReasonForCompleteCache();
  }
}
