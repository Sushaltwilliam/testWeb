import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'membership_check_widget.dart' show MembershipCheckWidget;
import 'package:flutter/material.dart';

class MembershipCheckModel extends FlutterFlowModel<MembershipCheckWidget> {
  /// Query cache managers for this widget.

  final _driverMemberShipExpiryCheckManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverMemberShipExpiryCheck({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverMemberShipExpiryCheckManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverMemberShipExpiryCheckCache() =>
      _driverMemberShipExpiryCheckManager.clear();
  void clearDriverMemberShipExpiryCheckCacheKey(String? uniqueKey) =>
      _driverMemberShipExpiryCheckManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverMemberShipExpiryCheckCache();
  }
}
