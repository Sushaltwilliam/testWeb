import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'ridehistory_widget.dart' show RidehistoryWidget;
import 'package:flutter/material.dart';

class RidehistoryModel extends FlutterFlowModel<RidehistoryWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  /// Query cache managers for this widget.

  final _rideHistoryManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> rideHistory({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _rideHistoryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearRideHistoryCache() => _rideHistoryManager.clear();
  void clearRideHistoryCacheKey(String? uniqueKey) =>
      _rideHistoryManager.clearRequest(uniqueKey);

  final _outstationHistorylistManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> outstationHistorylist({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _outstationHistorylistManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOutstationHistorylistCache() =>
      _outstationHistorylistManager.clear();
  void clearOutstationHistorylistCacheKey(String? uniqueKey) =>
      _outstationHistorylistManager.clearRequest(uniqueKey);

  final _cargoDriverRideHistoryManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoDriverRideHistory({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoDriverRideHistoryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoDriverRideHistoryCache() =>
      _cargoDriverRideHistoryManager.clear();
  void clearCargoDriverRideHistoryCacheKey(String? uniqueKey) =>
      _cargoDriverRideHistoryManager.clearRequest(uniqueKey);

  final _cargoDriverRideHistorynewManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoDriverRideHistorynew({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoDriverRideHistorynewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoDriverRideHistorynewCache() =>
      _cargoDriverRideHistorynewManager.clear();
  void clearCargoDriverRideHistorynewCacheKey(String? uniqueKey) =>
      _cargoDriverRideHistorynewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();

    /// Dispose query cache managers for this widget.

    clearRideHistoryCache();

    clearOutstationHistorylistCache();

    clearCargoDriverRideHistoryCache();

    clearCargoDriverRideHistorynewCache();
  }
}
