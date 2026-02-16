import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'scratch_view_widget.dart' show ScratchViewWidget;
import 'package:flutter/material.dart';

class ScratchViewModel extends FlutterFlowModel<ScratchViewWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Scratch Active Driver)] action in Button widget.
  ApiCallResponse? activity;

  /// Query cache managers for this widget.

  final _scratchcardlinesviewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> scratchcardlinesview({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _scratchcardlinesviewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearScratchcardlinesviewCache() => _scratchcardlinesviewManager.clear();
  void clearScratchcardlinesviewCacheKey(String? uniqueKey) =>
      _scratchcardlinesviewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearScratchcardlinesviewCache();
  }
}
