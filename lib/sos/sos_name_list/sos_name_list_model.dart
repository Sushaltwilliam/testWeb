import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'sos_name_list_widget.dart' show SosNameListWidget;
import 'package:flutter/material.dart';

class SosNameListModel extends FlutterFlowModel<SosNameListWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (SOS Content type get)] action in Container widget.
  ApiCallResponse? content123;

  /// Query cache managers for this widget.

  final _sOSlistManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> sOSlist({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _sOSlistManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSOSlistCache() => _sOSlistManager.clear();
  void clearSOSlistCacheKey(String? uniqueKey) =>
      _sOSlistManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearSOSlistCache();
  }
}
