import '/flutter_flow/flutter_flow_util.dart';
import 'rcbook_number_widget.dart' show RcbookNumberWidget;
import 'package:flutter/material.dart';

class RcbookNumberModel extends FlutterFlowModel<RcbookNumberWidget> {
  ///  Local state fields for this component.

  bool rcbookValidation = false;

  String validatationText = '';

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - documentTypeValidation] action in Button widget.
  bool? isvalid;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
