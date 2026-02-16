import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'dart:async';
import 'recharge_balance_widget.dart' show RechargeBalanceWidget;
import 'package:flutter/material.dart';

class RechargeBalanceModel extends FlutterFlowModel<RechargeBalanceWidget> {
  ///  Local state fields for this page.

  bool hide = true;

  ///  State fields for stateful widgets in this page.

  bool apiRequestCompleted2 = false;
  String? apiRequestLastUniqueKey2;
  Completer<ApiCallResponse>? apiRequestCompleter1;
  bool apiRequestCompleted3 = false;
  String? apiRequestLastUniqueKey3;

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

  final _wallertTransactionGetManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> wallertTransactionGet({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _wallertTransactionGetManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearWallertTransactionGetCache() =>
      _wallertTransactionGetManager.clear();
  void clearWallertTransactionGetCacheKey(String? uniqueKey) =>
      _wallertTransactionGetManager.clearRequest(uniqueKey);

  final _walletListDriverManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> walletListDriver({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _walletListDriverManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearWalletListDriverCache() => _walletListDriverManager.clear();
  void clearWalletListDriverCacheKey(String? uniqueKey) =>
      _walletListDriverManager.clearRequest(uniqueKey);

  final _withdrawManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> withdraw({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _withdrawManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearWithdrawCache() => _withdrawManager.clear();
  void clearWithdrawCacheKey(String? uniqueKey) =>
      _withdrawManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverDashboardCache();

    clearWallertTransactionGetCache();

    clearWalletListDriverCache();

    clearWithdrawCache();
  }

  /// Additional helper methods.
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

  Future waitForApiRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter1?.isCompleted ?? false;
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
