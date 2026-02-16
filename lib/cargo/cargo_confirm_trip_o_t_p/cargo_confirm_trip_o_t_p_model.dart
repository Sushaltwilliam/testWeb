import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cargo_confirm_trip_o_t_p_widget.dart' show CargoConfirmTripOTPWidget;
import 'package:flutter/material.dart';

class CargoConfirmTripOTPModel
    extends FlutterFlowModel<CargoConfirmTripOTPWidget> {
  ///  Local state fields for this component.

  bool isNotValid = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Backend Call - API (Cargo OTP confirm)] action in Button widget.
  ApiCallResponse? confirmOTP;
  // Stores action output result for [Backend Call - API (Cargo Image Creation)] action in Button widget.
  ApiCallResponse? cargoImageUpload;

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
