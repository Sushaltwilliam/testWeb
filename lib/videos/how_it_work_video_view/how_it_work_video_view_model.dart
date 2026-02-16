import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'how_it_work_video_view_widget.dart' show HowItWorkVideoViewWidget;
import 'package:flutter/material.dart';

class HowItWorkVideoViewModel
    extends FlutterFlowModel<HowItWorkVideoViewWidget> {
  /// Query cache managers for this widget.

  final _videoviewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> videoview({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _videoviewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearVideoviewCache() => _videoviewManager.clear();
  void clearVideoviewCacheKey(String? uniqueKey) =>
      _videoviewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearVideoviewCache();
  }
}
