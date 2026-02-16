import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'faq_view_widget.dart' show FaqViewWidget;
import 'package:flutter/material.dart';

class FaqViewModel extends FlutterFlowModel<FaqViewWidget> {
  /// Query cache managers for this widget.

  final _fAQViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> fAQView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _fAQViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearFAQViewCache() => _fAQViewManager.clear();
  void clearFAQViewCacheKey(String? uniqueKey) =>
      _fAQViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearFAQViewCache();
  }
}
