import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'privacy_and_policy_widget.dart' show PrivacyAndPolicyWidget;
import 'package:flutter/material.dart';

class PrivacyAndPolicyModel extends FlutterFlowModel<PrivacyAndPolicyWidget> {
  /// Query cache managers for this widget.

  final _userPrivacyManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> userPrivacy({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _userPrivacyManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearUserPrivacyCache() => _userPrivacyManager.clear();
  void clearUserPrivacyCacheKey(String? uniqueKey) =>
      _userPrivacyManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearUserPrivacyCache();
  }
}
