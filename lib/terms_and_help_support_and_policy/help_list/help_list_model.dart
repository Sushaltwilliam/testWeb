import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'help_list_widget.dart' show HelpListWidget;
import 'package:flutter/material.dart';

class HelpListModel extends FlutterFlowModel<HelpListWidget> {
  /// Query cache managers for this widget.

  final _quickChatBookingTypeManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> quickChatBookingType({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _quickChatBookingTypeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQuickChatBookingTypeCache() => _quickChatBookingTypeManager.clear();
  void clearQuickChatBookingTypeCacheKey(String? uniqueKey) =>
      _quickChatBookingTypeManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearQuickChatBookingTypeCache();
  }
}
