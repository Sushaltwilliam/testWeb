import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'licence_number_widget.dart' show LicenceNumberWidget;
import 'package:flutter/material.dart';

class LicenceNumberModel extends FlutterFlowModel<LicenceNumberWidget> {
  ///  Local state fields for this component.

  bool licenceValidation = false;

  String validatationText = '';

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - documentTypeValidation] action in Button widget.
  bool? isvalid;
  // Stores action output result for [Backend Call - API (Check Licence Exist)] action in Button widget.
  ApiCallResponse? checkLicence;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
