import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'negotiations_widget.dart' show NegotiationsWidget;
import 'package:flutter/material.dart';

class NegotiationsModel extends FlutterFlowModel<NegotiationsWidget> {
  ///  Local state fields for this component.

  bool isNegotiations = false;

  bool amountcondition = false;

  String validationType = '';

  String transStatus = 'no';

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Betting Amount Update)] action in Button widget.
  ApiCallResponse? bookingUpdateResultAccept;
  // State field(s) for AmountInput widget.
  FocusNode? amountInputFocusNode;
  TextEditingController? amountInputTextController;
  String? Function(BuildContext, String?)? amountInputTextControllerValidator;
  // Stores action output result for [Backend Call - API (Betting Amount Update)] action in Button widget.
  ApiCallResponse? bookingUpdateResult;

  /// Query cache managers for this widget.

  final _driverBookingTransactionManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverBookingTransaction({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverBookingTransactionManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverBookingTransactionCache() =>
      _driverBookingTransactionManager.clear();
  void clearDriverBookingTransactionCacheKey(String? uniqueKey) =>
      _driverBookingTransactionManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    amountInputFocusNode?.dispose();
    amountInputTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverBookingTransactionCache();
  }

  /// Action blocks.
  Future driverPositionupdate(BuildContext context) async {
    ApiCallResponse? bookingTransResult;

    logFirebaseEvent('DriverPositionupdate_backend_call');
    bookingTransResult = await DriverAPIGroup.bookingBidsTransCall.call(
      bookingId: widget!.id,
      authToken: FFAppState().authtoken,
      driverId: FFAppState().DriverId,
      graphurl: FFAppConstants.graphqlurl,
    );

    if ((bookingTransResult.succeeded ?? true)) {
      if (functions.findMinFarePrice(
              DriverAPIGroup.bookingBidsTransCall
                  .amountList(
                    (bookingTransResult.jsonBody ?? ''),
                  )
                  ?.toList(),
              DriverAPIGroup.bookingBidsTransCall.currDriverBidAmount(
                (bookingTransResult.jsonBody ?? ''),
              )) !=
          0) {
        logFirebaseEvent('DriverPositionupdate_custom_action');
        await actions.showToastMessage(
          context,
          'Request Sent.You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(DriverAPIGroup.bookingBidsTransCall.amountList(
                    (bookingTransResult.jsonBody ?? ''),
                  )?.toList(), DriverAPIGroup.bookingBidsTransCall.currDriverBidAmount(
                (bookingTransResult.jsonBody ?? ''),
              )).toString(), FFAppState().amountsymbol)} to achive least in biding.',
          'success',
          2,
        );
      } else {
        logFirebaseEvent('DriverPositionupdate_custom_action');
        await actions.showToastMessage(
          context,
          'Request Sent',
          'success',
          1,
        );
      }
    }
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
