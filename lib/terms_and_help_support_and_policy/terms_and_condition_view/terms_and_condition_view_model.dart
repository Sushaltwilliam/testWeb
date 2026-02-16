import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'terms_and_condition_view_widget.dart' show TermsAndConditionViewWidget;
import 'package:flutter/material.dart';

class TermsAndConditionViewModel
    extends FlutterFlowModel<TermsAndConditionViewWidget> {
  /// Query cache managers for this widget.

  final _termsConditionsVIewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> termsConditionsVIew({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _termsConditionsVIewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearTermsConditionsVIewCache() => _termsConditionsVIewManager.clear();
  void clearTermsConditionsVIewCacheKey(String? uniqueKey) =>
      _termsConditionsVIewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearTermsConditionsVIewCache();
  }
}
