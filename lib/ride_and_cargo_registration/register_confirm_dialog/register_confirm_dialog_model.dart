import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'register_confirm_dialog_widget.dart' show RegisterConfirmDialogWidget;
import 'package:flutter/material.dart';

class RegisterConfirmDialogModel
    extends FlutterFlowModel<RegisterConfirmDialogWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Post)] action in Button widget.
  ApiCallResponse? driverRegistrationResponse;
  // Stores action output result for [Backend Call - API (One Signal Driver Post)] action in Button widget.
  ApiCallResponse? oneSignalPostResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
