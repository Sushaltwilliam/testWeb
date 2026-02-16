import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'notifications_alerts_widget.dart' show NotificationsAlertsWidget;
import 'package:flutter/material.dart';

class NotificationsAlertsModel
    extends FlutterFlowModel<NotificationsAlertsWidget> {
  ///  State fields for stateful widgets in this page.

  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Notification Read Update)] action in Container widget.
  ApiCallResponse? notification;

  /// Query cache managers for this widget.

  final _driverNotificationAlertManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverNotificationAlert({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverNotificationAlertManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverNotificationAlertCache() =>
      _driverNotificationAlertManager.clear();
  void clearDriverNotificationAlertCacheKey(String? uniqueKey) =>
      _driverNotificationAlertManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverNotificationAlertCache();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
