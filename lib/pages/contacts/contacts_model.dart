import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'contacts_widget.dart' show ContactsWidget;
import 'package:flutter/material.dart';

class ContactsModel extends FlutterFlowModel<ContactsWidget> {
  /// Query cache managers for this widget.

  final _contactDetailsManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> contactDetails({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _contactDetailsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearContactDetailsCache() => _contactDetailsManager.clear();
  void clearContactDetailsCacheKey(String? uniqueKey) =>
      _contactDetailsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearContactDetailsCache();
  }
}
