import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'chat_component_cargo_widget.dart' show ChatComponentCargoWidget;
import 'package:flutter/material.dart';

class ChatComponentCargoModel
    extends FlutterFlowModel<ChatComponentCargoWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Chat Post)] action in Container widget.
  ApiCallResponse? chatPost;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Chat Post)] action in Icon widget.
  ApiCallResponse? apiResultdaz;

  /// Query cache managers for this widget.

  final _quickChatManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> quickChat({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _quickChatManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQuickChatCache() => _quickChatManager.clear();
  void clearQuickChatCacheKey(String? uniqueKey) =>
      _quickChatManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearQuickChatCache();
  }
}
