import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cash_withdraw_widget.dart' show CashWithdrawWidget;
import 'package:flutter/material.dart';

class CashWithdrawModel extends FlutterFlowModel<CashWithdrawWidget> {
  ///  Local state fields for this component.

  int? selectedIndex = 0;

  ///  State fields for stateful widgets in this component.

  // State field(s) for wallet widget.
  FocusNode? walletFocusNode;
  TextEditingController? walletTextController;
  String? Function(BuildContext, String?)? walletTextControllerValidator;
  // Stores action output result for [Backend Call - API (Driver Bank Details Check)] action in Button widget.
  ApiCallResponse? bankDetailsCheck;
  // Stores action output result for [Bottom Sheet - BankBookImageNew] action in Button widget.
  bool? bankbookimage;
  // Stores action output result for [Action Block - cashwithdraw] action in Button widget.
  bool? wallettrue;
  // Stores action output result for [Action Block - cashwithdraw] action in Button widget.
  bool? walletfalse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    walletFocusNode?.dispose();
    walletTextController?.dispose();
  }

  /// Action blocks.
  Future<bool?> cashwithdraw(
    BuildContext context, {
    double? amount,
  }) async {
    ApiCallResponse? wallet;

    logFirebaseEvent('cashwithdraw_backend_call');
    wallet = await CargoGroup.walletTransactionInsertCall.call(
      authToken: FFAppState().authtoken,
      graphurl: FFAppConstants.graphqlurl,
      driverId: FFAppState().DriverId,
      amount: amount,
    );

    if ((wallet.succeeded ?? true)) {
      return true;
    }

    return false;
  }
}
