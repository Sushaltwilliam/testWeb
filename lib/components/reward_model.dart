import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'reward_widget.dart' show RewardWidget;
import 'package:flutter/material.dart';

class RewardModel extends FlutterFlowModel<RewardWidget> {
  /// Query cache managers for this widget.

  final _presentImageBoolManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> presentImageBool({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _presentImageBoolManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearPresentImageBoolCache() => _presentImageBoolManager.clear();
  void clearPresentImageBoolCacheKey(String? uniqueKey) =>
      _presentImageBoolManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearPresentImageBoolCache();
  }
}
