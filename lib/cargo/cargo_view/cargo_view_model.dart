import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'cargo_view_widget.dart' show CargoViewWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class CargoViewModel extends FlutterFlowModel<CargoViewWidget> {
  ///  Local state fields for this page.

  bool isNegotiations = false;

  bool amountcondition = false;

  String validationType = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (Cargo Book View)] action in cargoView widget.
  ApiCallResponse? cargoBookinViewOnload;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Cargo Book View)] action in Button widget.
  ApiCallResponse? caroBookingView;
  // Stores action output result for [Backend Call - API (Cargo Amount Update)] action in Button widget.
  ApiCallResponse? cargoAmountUpdate1;
  // State field(s) for AmountInput widget.
  FocusNode? amountInputFocusNode;
  TextEditingController? amountInputTextController;
  String? Function(BuildContext, String?)? amountInputTextControllerValidator;
  // Stores action output result for [Backend Call - API (Cargo Book View)] action in Button widget.
  ApiCallResponse? cargoVIewBooking;
  // Stores action output result for [Backend Call - API (Cargo Amount Update)] action in Button widget.
  ApiCallResponse? cargoAmountUpdate;

  /// Query cache managers for this widget.

  final _cargoBookViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoBookView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoBookViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoBookViewCache() => _cargoBookViewManager.clear();
  void clearCargoBookViewCacheKey(String? uniqueKey) =>
      _cargoBookViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    amountInputFocusNode?.dispose();
    amountInputTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearCargoBookViewCache();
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
