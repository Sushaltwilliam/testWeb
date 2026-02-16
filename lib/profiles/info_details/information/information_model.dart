import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'information_widget.dart' show InformationWidget;
import 'package:flutter/material.dart';

class InformationModel extends FlutterFlowModel<InformationWidget> {
  ///  Local state fields for this page.

  int? delete = 1;

  bool hide = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Driver Scratch)] action in Button widget.
  ApiCallResponse? driverScratch;
  // Stores action output result for [Backend Call - API (Scratch Active Driver)] action in Button widget.
  ApiCallResponse? activity123;
  // Stores action output result for [Custom Action - permissionAction] action in Container widget.
  bool? storage1Permission;
  // Stores action output result for [Custom Action - permissionAction] action in Container widget.
  bool? camera1Permission;

  /// Query cache managers for this widget.

  final _driverDashboardManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDashboard({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDashboardManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDashboardCache() => _driverDashboardManager.clear();
  void clearDriverDashboardCacheKey(String? uniqueKey) =>
      _driverDashboardManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverDashboardCache();
  }
}
