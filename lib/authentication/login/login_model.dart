import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  Local state fields for this page.

  dynamic emptyJson;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PhoneNumber widget.
  FocusNode? phoneNumberFocusNode;
  TextEditingController? phoneNumberTextController;
  String? Function(BuildContext, String?)? phoneNumberTextControllerValidator;
  String? _phoneNumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'q3f63tna' /* Phone Number is required */,
      );
    }

    if (val.length < 10) {
      return FFLocalizations.of(context).getText(
        '6gittsql' /* Invalid Phone Number */,
      );
    }

    return null;
  }

  // Stores action output result for [Action Block - InternetStatusCheck] action in SubmitButton widget.
  String? internetStatus;
  // Stores action output result for [Backend Call - API (Send Otp)] action in SubmitButton widget.
  ApiCallResponse? sentOtpResponse;
  // Stores action output result for [Backend Call - API (Insert Otp Issues)] action in SubmitButton widget.
  ApiCallResponse? insertotpissue;

  @override
  void initState(BuildContext context) {
    phoneNumberTextControllerValidator = _phoneNumberTextControllerValidator;
  }

  @override
  void dispose() {
    phoneNumberFocusNode?.dispose();
    phoneNumberTextController?.dispose();
  }
}
