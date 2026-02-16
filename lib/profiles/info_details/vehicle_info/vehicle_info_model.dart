import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'vehicle_info_widget.dart' show VehicleInfoWidget;
import 'package:flutter/material.dart';

class VehicleInfoModel extends FlutterFlowModel<VehicleInfoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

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

  final _driverRideVehicleInfoManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverRideVehicleInfo({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverRideVehicleInfoManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverRideVehicleInfoCache() =>
      _driverRideVehicleInfoManager.clear();
  void clearDriverRideVehicleInfoCacheKey(String? uniqueKey) =>
      _driverRideVehicleInfoManager.clearRequest(uniqueKey);

  final _driverCargoVehicleInfoManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverCargoVehicleInfo({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverCargoVehicleInfoManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverCargoVehicleInfoCache() =>
      _driverCargoVehicleInfoManager.clear();
  void clearDriverCargoVehicleInfoCacheKey(String? uniqueKey) =>
      _driverCargoVehicleInfoManager.clearRequest(uniqueKey);

  final _driverCargoVehicleInfonewManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverCargoVehicleInfonew({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverCargoVehicleInfonewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverCargoVehicleInfonewCache() =>
      _driverCargoVehicleInfonewManager.clear();
  void clearDriverCargoVehicleInfonewCacheKey(String? uniqueKey) =>
      _driverCargoVehicleInfonewManager.clearRequest(uniqueKey);

  final _driverRideVehicleInfoNewManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverRideVehicleInfoNew({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverRideVehicleInfoNewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverRideVehicleInfoNewCache() =>
      _driverRideVehicleInfoNewManager.clear();
  void clearDriverRideVehicleInfoNewCacheKey(String? uniqueKey) =>
      _driverRideVehicleInfoNewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDashboardCache();

    clearDriverRideVehicleInfoCache();

    clearDriverCargoVehicleInfoCache();

    clearDriverCargoVehicleInfonewCache();

    clearDriverRideVehicleInfoNewCache();
  }
}
