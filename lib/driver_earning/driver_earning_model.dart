import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'driver_earning_widget.dart' show DriverEarningWidget;
import 'package:flutter/material.dart';

class DriverEarningModel extends FlutterFlowModel<DriverEarningWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  bool apiRequestCompleted1 = false;
  String? apiRequestLastUniqueKey1;
  bool apiRequestCompleted2 = false;
  String? apiRequestLastUniqueKey2;
  bool apiRequestCompleted3 = false;
  String? apiRequestLastUniqueKey3;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  /// Query cache managers for this widget.

  final _driverRideEarningManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverRideEarning({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverRideEarningManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverRideEarningCache() => _driverRideEarningManager.clear();
  void clearDriverRideEarningCacheKey(String? uniqueKey) =>
      _driverRideEarningManager.clearRequest(uniqueKey);

  final _quatationDailyEarningManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> quatationDailyEarning({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _quatationDailyEarningManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearQuatationDailyEarningCache() =>
      _quatationDailyEarningManager.clear();
  void clearQuatationDailyEarningCacheKey(String? uniqueKey) =>
      _quatationDailyEarningManager.clearRequest(uniqueKey);

  final _drivercargodailyearningManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> drivercargodailyearning({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _drivercargodailyearningManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDrivercargodailyearningCache() =>
      _drivercargodailyearningManager.clear();
  void clearDrivercargodailyearningCacheKey(String? uniqueKey) =>
      _drivercargodailyearningManager.clearRequest(uniqueKey);

  final _divercargodailyearningnewManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> divercargodailyearningnew({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _divercargodailyearningnewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDivercargodailyearningnewCache() =>
      _divercargodailyearningnewManager.clear();
  void clearDivercargodailyearningnewCacheKey(String? uniqueKey) =>
      _divercargodailyearningnewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    tabBarController?.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverRideEarningCache();

    clearQuatationDailyEarningCache();

    clearDrivercargodailyearningCache();

    clearDivercargodailyearningnewCache();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted1;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForApiRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted2;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForApiRequestCompleted3({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted3;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
