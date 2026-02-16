import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'referal_list_widget.dart' show ReferalListWidget;
import 'package:flutter/material.dart';

class ReferalListModel extends FlutterFlowModel<ReferalListWidget> {
  /// Query cache managers for this widget.

  final _driverReferalCountManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverReferalCount({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverReferalCountManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverReferalCountCache() => _driverReferalCountManager.clear();
  void clearDriverReferalCountCacheKey(String? uniqueKey) =>
      _driverReferalCountManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverReferalCountCache();
  }
}
