import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'help_tech_widget.dart' show HelpTechWidget;
import 'package:flutter/material.dart';

class HelpTechModel extends FlutterFlowModel<HelpTechWidget> {
  /// Query cache managers for this widget.

  final _quickChatViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> quickChatView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _quickChatViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQuickChatViewCache() => _quickChatViewManager.clear();
  void clearQuickChatViewCacheKey(String? uniqueKey) =>
      _quickChatViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearQuickChatViewCache();
  }
}
