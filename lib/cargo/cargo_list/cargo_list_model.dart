import '/backend/api_requests/api_calls.dart';
import '/drawer/side_bar/side_bar_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'cargo_list_widget.dart' show CargoListWidget;
import 'dart:async';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class CargoListModel extends FlutterFlowModel<CargoListWidget> {
  ///  Local state fields for this page.

  int? demo = 0;

  String? cityName;

  int? cityId = 9029;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Res City Get)] action in CargoList widget.
  ApiCallResponse? city;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  bool apiRequestCompleted3 = false;
  String? apiRequestLastUniqueKey3;
  bool apiRequestCompleted1 = false;
  String? apiRequestLastUniqueKey1;
  bool apiRequestCompleted2 = false;
  String? apiRequestLastUniqueKey2;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  bool apiRequestCompleted4 = false;
  String? apiRequestLastUniqueKey4;
  // Model for sideBar component.
  late SideBarModel sideBarModel;

  /// Query cache managers for this widget.

  final _newcargoBookingListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> newcargoBookingList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _newcargoBookingListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearNewcargoBookingListCache() => _newcargoBookingListManager.clear();
  void clearNewcargoBookingListCacheKey(String? uniqueKey) =>
      _newcargoBookingListManager.clearRequest(uniqueKey);

  final _cargoRequestSendListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoRequestSendList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoRequestSendListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoRequestSendListCache() => _cargoRequestSendListManager.clear();
  void clearCargoRequestSendListCacheKey(String? uniqueKey) =>
      _cargoRequestSendListManager.clearRequest(uniqueKey);

  final _cargoConfirmListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoConfirmList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoConfirmListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoConfirmListCache() => _cargoConfirmListManager.clear();
  void clearCargoConfirmListCacheKey(String? uniqueKey) =>
      _cargoConfirmListManager.clearRequest(uniqueKey);

  final _offerImageListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> offerImageList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _offerImageListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOfferImageListCache() => _offerImageListManager.clear();
  void clearOfferImageListCacheKey(String? uniqueKey) =>
      _offerImageListManager.clearRequest(uniqueKey);

  final _driverDocumentRejectReasonManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentRejectReason({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentRejectReasonManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentRejectReasonCache() =>
      _driverDocumentRejectReasonManager.clear();
  void clearDriverDocumentRejectReasonCacheKey(String? uniqueKey) =>
      _driverDocumentRejectReasonManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    sideBarModel = createModel(context, () => SideBarModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    sideBarModel.dispose();

    /// Dispose query cache managers for this widget.

    clearNewcargoBookingListCache();

    clearCargoRequestSendListCache();

    clearCargoConfirmListCache();

    clearOfferImageListCache();

    clearDriverDocumentRejectReasonCache();
  }

  /// Additional helper methods.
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
