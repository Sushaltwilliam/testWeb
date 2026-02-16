import '/backend/api_requests/api_calls.dart';
import '/cargo/cargo_new_list/cargo_new_list_widget.dart';
import '/drawer/side_bar/side_bar_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'dart:async';
import 'dashboard_widget.dart' show DashboardWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class DashboardModel extends FlutterFlowModel<DashboardWidget> {
  ///  Local state fields for this page.

  int? offOn = 0;

  int? pages = 1;

  bool imageshow = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Driver Dashboard)] action in Dashboard widget.
  ApiCallResponse? toketExpireCheck;
  // Model for sideBar component.
  late SideBarModel sideBarModel;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  bool apiRequestCompleted4 = false;
  String? apiRequestLastUniqueKey4;
  // Stores action output result for [Backend Call - API (Betting Amount Update)] action in Button widget.
  ApiCallResponse? bookingAccept;
  // Stores action output result for [Backend Call - API (Unlink Trasaction Id)] action in Button widget.
  ApiCallResponse? ignore;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  bool apiRequestCompleted1 = false;
  String? apiRequestLastUniqueKey1;
  bool apiRequestCompleted2 = false;
  String? apiRequestLastUniqueKey2;
  bool apiRequestCompleted3 = false;
  String? apiRequestLastUniqueKey3;
  // Stores action output result for [Backend Call - API (Driver Outstation Update)] action in Button widget.
  ApiCallResponse? driverOutstationUpdate;
  // Model for CargoNewList component.
  late CargoNewListModel cargoNewListModel;

  /// Query cache managers for this widget.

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

  final _outstationBookinglistManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> outstationBookinglist({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _outstationBookinglistManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOutstationBookinglistCache() =>
      _outstationBookinglistManager.clear();
  void clearOutstationBookinglistCacheKey(String? uniqueKey) =>
      _outstationBookinglistManager.clearRequest(uniqueKey);

  final _outstationSendListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> outstationSendList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _outstationSendListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOutstationSendListCache() => _outstationSendListManager.clear();
  void clearOutstationSendListCacheKey(String? uniqueKey) =>
      _outstationSendListManager.clearRequest(uniqueKey);

  final _outstationConfirmListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> outstationConfirmList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _outstationConfirmListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOutstationConfirmListCache() =>
      _outstationConfirmListManager.clear();
  void clearOutstationConfirmListCacheKey(String? uniqueKey) =>
      _outstationConfirmListManager.clearRequest(uniqueKey);

  final _generalAdverticementManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> generalAdverticement({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _generalAdverticementManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearGeneralAdverticementCache() => _generalAdverticementManager.clear();
  void clearGeneralAdverticementCacheKey(String? uniqueKey) =>
      _generalAdverticementManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    sideBarModel = createModel(context, () => SideBarModel());
    cargoNewListModel = createModel(context, () => CargoNewListModel());
  }

  @override
  void dispose() {
    sideBarModel.dispose();
    tabBarController?.dispose();
    cargoNewListModel.dispose();

    /// Dispose query cache managers for this widget.

    clearOfferImageListCache();

    clearDriverDocumentRejectReasonCache();

    clearOutstationBookinglistCache();

    clearOutstationSendListCache();

    clearOutstationConfirmListCache();

    clearGeneralAdverticementCache();
  }

  /// Additional helper methods.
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
