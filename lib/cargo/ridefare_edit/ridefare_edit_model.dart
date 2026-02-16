import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'ridefare_edit_widget.dart' show RidefareEditWidget;
import 'package:flutter/material.dart';

class RidefareEditModel extends FlutterFlowModel<RidefareEditWidget> {
  ///  Local state fields for this component.

  bool priceValidation = false;

  String validatationText = '';

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Betting Amount Update)] action in Button widget.
  ApiCallResponse? decreaseBidAmoun;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
