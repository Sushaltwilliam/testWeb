import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'documents_info_widget.dart' show DocumentsInfoWidget;
import 'package:flutter/material.dart';

class DocumentsInfoModel extends FlutterFlowModel<DocumentsInfoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  bool apiRequestCompleted2 = false;
  String? apiRequestLastUniqueKey2;
  bool apiRequestCompleted3 = false;
  String? apiRequestLastUniqueKey3;
  bool apiRequestCompleted1 = false;
  String? apiRequestLastUniqueKey1;
  bool apiRequestCompleted4 = false;
  String? apiRequestLastUniqueKey4;

  /// Query cache managers for this widget.

  final _driverDocumentsInfosManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentsInfos({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentsInfosManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentsInfosCache() => _driverDocumentsInfosManager.clear();
  void clearDriverDocumentsInfosCacheKey(String? uniqueKey) =>
      _driverDocumentsInfosManager.clearRequest(uniqueKey);

  final _driverDocumentsInfosNewManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentsInfosNew({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentsInfosNewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentsInfosNewCache() =>
      _driverDocumentsInfosNewManager.clear();
  void clearDriverDocumentsInfosNewCacheKey(String? uniqueKey) =>
      _driverDocumentsInfosNewManager.clearRequest(uniqueKey);

  final _driverDocumentsInfosNew1Manager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentsInfosNew1({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentsInfosNew1Manager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentsInfosNew1Cache() =>
      _driverDocumentsInfosNew1Manager.clear();
  void clearDriverDocumentsInfosNew1CacheKey(String? uniqueKey) =>
      _driverDocumentsInfosNew1Manager.clearRequest(uniqueKey);

  final _driverDocumentsInfosNew2Manager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentsInfosNew2({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentsInfosNew2Manager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentsInfosNew2Cache() =>
      _driverDocumentsInfosNew2Manager.clear();
  void clearDriverDocumentsInfosNew2CacheKey(String? uniqueKey) =>
      _driverDocumentsInfosNew2Manager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDocumentsInfosCache();

    clearDriverDocumentsInfosNewCache();

    clearDriverDocumentsInfosNew1Cache();

    clearDriverDocumentsInfosNew2Cache();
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

  Future waitForApiRequestCompleted4({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted4;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
