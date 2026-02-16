import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'confirm_trip_o_t_p_widget.dart' show ConfirmTripOTPWidget;
import 'package:flutter/material.dart';

class ConfirmTripOTPModel extends FlutterFlowModel<ConfirmTripOTPWidget> {
  ///  Local state fields for this component.

  bool isNotValid = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Backend Call - API (Booking OTP Confirm)] action in Button widget.
  ApiCallResponse? confirmOTP;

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
