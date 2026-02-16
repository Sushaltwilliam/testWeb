import '/flutter_flow/flutter_flow_util.dart';
import 'pan_number_edit_widget.dart' show PanNumberEditWidget;
import 'package:flutter/material.dart';

class PanNumberEditModel extends FlutterFlowModel<PanNumberEditWidget> {
  ///  Local state fields for this component.

  bool licenceValidation = false;

  String validatationText = '';

  ///  State fields for stateful widgets in this component.

  // State field(s) for panNumber1 widget.
  FocusNode? panNumber1FocusNode;
  TextEditingController? panNumber1TextController;
  String? Function(BuildContext, String?)? panNumber1TextControllerValidator;
  // Stores action output result for [Custom Action - documentTypeValidation] action in Button widget.
  bool? isvalid;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    panNumber1FocusNode?.dispose();
    panNumber1TextController?.dispose();
  }
}
