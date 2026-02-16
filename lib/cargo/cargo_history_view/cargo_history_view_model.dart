import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'cargo_history_view_widget.dart' show CargoHistoryViewWidget;
import 'package:flutter/material.dart';

class CargoHistoryViewModel extends FlutterFlowModel<CargoHistoryViewWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Driver Info New)] action in Button widget.
  ApiCallResponse? caroEmailCheck;
  // Stores action output result for [Backend Call - API (Invoice Email)] action in Button widget.
  ApiCallResponse? invoiceEmail;

  /// Query cache managers for this widget.

  final _cargoBookViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoBookView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoBookViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoBookViewCache() => _cargoBookViewManager.clear();
  void clearCargoBookViewCacheKey(String? uniqueKey) =>
      _cargoBookViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearCargoBookViewCache();
  }
}
