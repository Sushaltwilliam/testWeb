import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'outstation_confirm_o_t_p_widget.dart' show OutstationConfirmOTPWidget;
import 'package:flutter/material.dart';

class OutstationConfirmOTPModel
    extends FlutterFlowModel<OutstationConfirmOTPWidget> {
  ///  Local state fields for this component.

  bool isNotValid = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Backend Call - API (Outstation Check OTP)] action in Button widget.
  ApiCallResponse? confirmOTP;
  // Stores action output result for [Backend Call - API (Update Outstation Status transit)] action in Button widget.
  ApiCallResponse? statustransit;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
