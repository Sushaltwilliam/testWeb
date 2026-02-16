import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'terms_of_use_widget.dart' show TermsOfUseWidget;
import 'package:flutter/material.dart';

class TermsOfUseModel extends FlutterFlowModel<TermsOfUseWidget> {
  /// Query cache managers for this widget.

  final _termsConditionsViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> termsConditionsView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _termsConditionsViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearTermsConditionsViewCache() => _termsConditionsViewManager.clear();
  void clearTermsConditionsViewCacheKey(String? uniqueKey) =>
      _termsConditionsViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearTermsConditionsViewCache();
  }
}
