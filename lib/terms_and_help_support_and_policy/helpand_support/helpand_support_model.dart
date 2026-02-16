import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'helpand_support_widget.dart' show HelpandSupportWidget;
import 'package:flutter/material.dart';

class HelpandSupportModel extends FlutterFlowModel<HelpandSupportWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  /// Query cache managers for this widget.

  final _fAQLIstManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> fAQLIst({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _fAQLIstManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearFAQLIstCache() => _fAQLIstManager.clear();
  void clearFAQLIstCacheKey(String? uniqueKey) =>
      _fAQLIstManager.clearRequest(uniqueKey);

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
    tabBarController?.dispose();

    /// Dispose query cache managers for this widget.

    clearFAQLIstCache();

    clearQuickChatBookingTypeCache();
  }
}
