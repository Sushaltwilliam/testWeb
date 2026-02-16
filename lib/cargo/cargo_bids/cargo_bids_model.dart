import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'cargo_bids_widget.dart' show CargoBidsWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class CargoBidsModel extends FlutterFlowModel<CargoBidsWidget> {
  ///  Local state fields for this component.

  int? raisingFare;

  int? currentFare;

  bool isIncreasefare = false;

  int? position;

  bool isNegotiations = false;

  bool priceValidation = false;

  String? validatationType;

  bool priceValidationInc = false;

  String? validatationTypeinc;

  bool ishide = true;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Cargo Other Bids)] action in CargoBids widget.
  ApiCallResponse? cargobidOnloading;
  // Stores action output result for [Backend Call - API (Cargo Position)] action in CargoBids widget.
  ApiCallResponse? positionSuccess;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Cargo Amount Update)] action in Button widget.
  ApiCallResponse? cargoAmountUpdate1;
  // Stores action output result for [Backend Call - API (Cargo Position)] action in Button widget.
  ApiCallResponse? cargopostion;
  // Stores action output result for [Backend Call - API (Cargo Amount Update)] action in Button widget.
  ApiCallResponse? cargoAmountAccept;
  // Stores action output result for [Backend Call - API (Cargo Position)] action in Button widget.
  ApiCallResponse? cargopostionCopy;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Cargo Other Bids)] action in Button widget.
  ApiCallResponse? priceUpdateOtherBids;
  // Stores action output result for [Backend Call - API (Cargo Amount Update)] action in Button widget.
  ApiCallResponse? cargoAmountUpdate12;
  // Stores action output result for [Backend Call - API (Cargo Position)] action in Button widget.
  ApiCallResponse? cargopostionneg;
  // Stores action output result for [Backend Call - API (Cargo Book Confirm)] action in Button widget.
  ApiCallResponse? cargoBook;

  /// Query cache managers for this widget.

  final _cargoOtherBidsManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoOtherBids({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoOtherBidsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoOtherBidsCache() => _cargoOtherBidsManager.clear();
  void clearCargoOtherBidsCacheKey(String? uniqueKey) =>
      _cargoOtherBidsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearCargoOtherBidsCache();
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
