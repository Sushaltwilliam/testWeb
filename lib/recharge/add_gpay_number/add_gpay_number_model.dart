import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'add_gpay_number_widget.dart' show AddGpayNumberWidget;
import 'package:flutter/material.dart';

class AddGpayNumberModel extends FlutterFlowModel<AddGpayNumberWidget> {
  ///  Local state fields for this component.

  int? selectedIndex = 0;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for gpaynumber widget.
  FocusNode? gpaynumberFocusNode;
  TextEditingController? gpaynumberTextController;
  String? Function(BuildContext, String?)? gpaynumberTextControllerValidator;
  // State field(s) for gpayname widget.
  FocusNode? gpaynameFocusNode;
  TextEditingController? gpaynameTextController;
  String? Function(BuildContext, String?)? gpaynameTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Backend Call - API (Driver Gpay Details)] action in Button widget.
  ApiCallResponse? driverGpay;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    gpaynumberFocusNode?.dispose();
    gpaynumberTextController?.dispose();

    gpaynameFocusNode?.dispose();
    gpaynameTextController?.dispose();
  }
}
