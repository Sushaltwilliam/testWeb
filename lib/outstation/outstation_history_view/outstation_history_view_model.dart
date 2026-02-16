import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'outstation_history_view_widget.dart' show OutstationHistoryViewWidget;
import 'package:flutter/material.dart';

class OutstationHistoryViewModel
    extends FlutterFlowModel<OutstationHistoryViewWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Driver Info New)] action in Button widget.
  ApiCallResponse? outstationEmailUpdate;
  // Stores action output result for [Backend Call - API (Invoice Email)] action in Button widget.
  ApiCallResponse? invoiceEmailOutstation;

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
    /// Dispose query cache managers for this widget.

    clearOutstationViewCache();
  }
}
