import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'how_it_work_video_list_widget.dart' show HowItWorkVideoListWidget;
import 'package:flutter/material.dart';

class HowItWorkVideoListModel
    extends FlutterFlowModel<HowItWorkVideoListWidget> {
  /// Query cache managers for this widget.

  final _videolistManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> videolist({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _videolistManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearVideolistCache() => _videolistManager.clear();
  void clearVideolistCacheKey(String? uniqueKey) =>
      _videolistManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearVideolistCache();
  }
}
