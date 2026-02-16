import '/flutter_flow/flutter_flow_util.dart';
import 'g_s_tnumber_widget.dart' show GSTnumberWidget;
import 'package:flutter/material.dart';

class GSTnumberModel extends FlutterFlowModel<GSTnumberWidget> {
  ///  Local state fields for this component.

  String? validatationText;

  bool gstValidation = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for gstNumber1 widget.
  FocusNode? gstNumber1FocusNode;
  TextEditingController? gstNumber1TextController;
  String? Function(BuildContext, String?)? gstNumber1TextControllerValidator;
  // Stores action output result for [Custom Action - documentTypeValidation] action in Button widget.
  bool? isvalid;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    gstNumber1FocusNode?.dispose();
    gstNumber1TextController?.dispose();
  }
}
