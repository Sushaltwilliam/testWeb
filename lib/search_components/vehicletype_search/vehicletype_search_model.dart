import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'vehicletype_search_widget.dart' show VehicletypeSearchWidget;
import 'package:flutter/material.dart';

class VehicletypeSearchModel extends FlutterFlowModel<VehicletypeSearchWidget> {
  ///  Local state fields for this component.

  String? search = '';

  /// Query cache managers for this widget.

  final _choosevehicletypeManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> choosevehicletype({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _choosevehicletypeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearChoosevehicletypeCache() => _choosevehicletypeManager.clear();
  void clearChoosevehicletypeCacheKey(String? uniqueKey) =>
      _choosevehicletypeManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearChoosevehicletypeCache();
  }
}
