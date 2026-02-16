import '/flutter_flow/flutter_flow_util.dart';
import 'add_money_new_widget.dart' show AddMoneyNewWidget;
import 'package:flutter/material.dart';

class AddMoneyNewModel extends FlutterFlowModel<AddMoneyNewWidget> {
  ///  Local state fields for this component.

  int? selectedIndex = 0;

  ///  State fields for stateful widgets in this component.

  // State field(s) for wallet widget.
  FocusNode? walletFocusNode;
  TextEditingController? walletTextController;
  String? Function(BuildContext, String?)? walletTextControllerValidator;
  // Stores action output result for [Custom Action - initiateRazorPayPayment] action in Button widget.
  dynamic paymentProcessResult;
  // Stores action output result for [Action Block - WalletAddMoney] action in Button widget.
  bool? walletResult;
  // Stores action output result for [Action Block - WalletAddMoney] action in Button widget.
  bool? walletResultweb;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    walletFocusNode?.dispose();
    walletTextController?.dispose();
  }
}
