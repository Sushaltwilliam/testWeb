import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'help_and_support_tech_widget.dart' show HelpAndSupportTechWidget;
import 'package:flutter/material.dart';

class HelpAndSupportTechModel
    extends FlutterFlowModel<HelpAndSupportTechWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Mail Channel Partner Status Count)] action in Container widget.
  ApiCallResponse? mail;
  // Stores action output result for [Backend Call - API (Create Help Driver)] action in Container widget.
  ApiCallResponse? createHelpDriver;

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
