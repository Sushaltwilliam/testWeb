import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'refer_friends_widget.dart' show ReferFriendsWidget;
import 'package:flutter/material.dart';

class ReferFriendsModel extends FlutterFlowModel<ReferFriendsWidget> {
  ///  Local state fields for this page.

  bool copyvalue = false;

  /// Query cache managers for this widget.

  final _driverReferralNUmberManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverReferralNUmber({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverReferralNUmberManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverReferralNUmberCache() => _driverReferralNUmberManager.clear();
  void clearDriverReferralNUmberCacheKey(String? uniqueKey) =>
      _driverReferralNUmberManager.clearRequest(uniqueKey);

  final _shareLinkManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> shareLink({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _shareLinkManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearShareLinkCache() => _shareLinkManager.clear();
  void clearShareLinkCacheKey(String? uniqueKey) =>
      _shareLinkManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverReferralNUmberCache();

    clearShareLinkCache();
  }
}
