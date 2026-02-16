import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'outstation_negotiation_widget.dart' show OutstationNegotiationWidget;
import 'package:flutter/material.dart';

class OutstationNegotiationModel
    extends FlutterFlowModel<OutstationNegotiationWidget> {
  ///  Local state fields for this component.

  bool? isNegotiations = false;

  bool amountcondition = false;

  String? validationType;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Outstation View)] action in Button widget.
  ApiCallResponse? outstationBookingView;
  // Stores action output result for [Backend Call - API (Outstation Driver Amount Update)] action in Button widget.
  ApiCallResponse? amountUpdate;
  // Stores action output result for [Backend Call - API (Outstation Driver Lines Insert)] action in Button widget.
  ApiCallResponse? outstationDriverpost;
  // State field(s) for AmountInput widget.
  FocusNode? amountInputFocusNode;
  TextEditingController? amountInputTextController;
  String? Function(BuildContext, String?)? amountInputTextControllerValidator;
  // Stores action output result for [Backend Call - API (Outstation View)] action in Button widget.
  ApiCallResponse? outstationviewAccept;
  // Stores action output result for [Backend Call - API (Outstation Driver Amount Update)] action in Button widget.
  ApiCallResponse? amountUpdateAccept;
  // Stores action output result for [Backend Call - API (Outstation Driver Lines Insert)] action in Button widget.
  ApiCallResponse? outstationDriverpostAccept;

  /// Query cache managers for this widget.

  final _outstationViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> outstationView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _outstationViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOutstationViewCache() => _outstationViewManager.clear();
  void clearOutstationViewCacheKey(String? uniqueKey) =>
      _outstationViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    amountInputFocusNode?.dispose();
    amountInputTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearOutstationViewCache();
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
