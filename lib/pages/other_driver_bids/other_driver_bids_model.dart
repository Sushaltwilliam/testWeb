import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'other_driver_bids_widget.dart' show OtherDriverBidsWidget;
import 'package:flutter/material.dart';

class OtherDriverBidsModel extends FlutterFlowModel<OtherDriverBidsWidget> {
  ///  Local state fields for this component.

  int raisingFare = 0;

  int currentFare = 0;

  bool isIncreasefare = false;

  int position = 0;

  bool isNegotiations = false;

  bool priceValidation = false;

  String? validatationType;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Booking transcation)] action in OtherDriverBids widget.
  ApiCallResponse? bookingTranResult;
  // Stores action output result for [Backend Call - API (Booking Bids Trans)] action in OtherDriverBids widget.
  ApiCallResponse? bookingTransResultload;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Booking Bids Trans)] action in BookingNegotiationDriver widget.
  ApiCallResponse? bookingTransResultaction;
  // Stores action output result for [Backend Call - API (Betting Amount Update)] action in Button widget.
  ApiCallResponse? decreaseBidAmoun;
  // Stores action output result for [Backend Call - API (Booking Bids Trans)] action in Button widget.
  ApiCallResponse? bookingTransResultConfirm;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Betting Amount Update)] action in Button widget.
  ApiCallResponse? decreaseBidAmounts;
  // Stores action output result for [Backend Call - API (Driver Booking transcation)] action in Button widget.
  ApiCallResponse? drivertransResults;
  // Stores action output result for [Backend Call - API (Booking Bids Trans)] action in Button widget.
  ApiCallResponse? bookingTransResults;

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
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverBookingTransactionCache();
  }

  /// Action blocks.
  Future driverPositionUpdate(BuildContext context) async {
    ApiCallResponse? bookingTransResultCopy;

    logFirebaseEvent('DriverPositionUpdate_backend_call');
    bookingTransResultCopy = await DriverAPIGroup.bookingBidsTransCall.call(
      bookingId: widget!.bookingId,
      authToken: FFAppState().authtoken,
      driverId: FFAppState().DriverId,
      graphurl: FFAppConstants.graphqlurl,
    );

    logFirebaseEvent('DriverPositionUpdate_update_component_st');
    position = functions.findBidingPosition(
        DriverAPIGroup.bookingBidsTransCall
            .amountList(
              (bookingTransResultCopy.jsonBody ?? ''),
            )
            ?.toList(),
        DriverAPIGroup.bookingBidsTransCall
            .transIdList(
              (bookingTransResultCopy.jsonBody ?? ''),
            )
            ?.toList(),
        FFAppState().DriverId);
    if (functions.findMinFarePrice(
            DriverAPIGroup.bookingBidsTransCall
                .amountList(
                  (bookingTransResultCopy.jsonBody ?? ''),
                )
                ?.toList(),
            DriverAPIGroup.bookingBidsTransCall.currDriverBidAmount(
              (bookingTransResultCopy.jsonBody ?? ''),
            )) !=
        0) {
      logFirebaseEvent('DriverPositionUpdate_custom_action');
      await actions.showToastMessage(
        context,
        'Fare Updated.You need to reduce ${functions.findMinFarePrice(DriverAPIGroup.bookingBidsTransCall.amountList(
                  (bookingTransResultCopy.jsonBody ?? ''),
                )?.toList(), DriverAPIGroup.bookingBidsTransCall.currDriverBidAmount(
              (bookingTransResultCopy.jsonBody ?? ''),
            )).toString()} to achive least in biding',
        'success',
        5,
      );
    } else {
      logFirebaseEvent('DriverPositionUpdate_custom_action');
      await actions.showToastMessage(
        context,
        'Fare Updated.',
        'success',
        5,
      );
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
