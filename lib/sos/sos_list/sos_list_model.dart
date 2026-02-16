import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'sos_list_widget.dart' show SosListWidget;
import 'package:flutter/material.dart';

class SosListModel extends FlutterFlowModel<SosListWidget> {
  /// Query cache managers for this widget.

  final _sOSListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> sOSList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _sOSListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSOSListCache() => _sOSListManager.clear();
  void clearSOSListCacheKey(String? uniqueKey) =>
      _sOSListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearSOSListCache();
  }
}
