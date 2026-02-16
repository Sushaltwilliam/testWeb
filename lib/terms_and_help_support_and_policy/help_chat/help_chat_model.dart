import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'help_chat_widget.dart' show HelpChatWidget;
import 'package:flutter/material.dart';

class HelpChatModel extends FlutterFlowModel<HelpChatWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Get Help Desk Channel)] action in Icon widget.
  ApiCallResponse? getHelComp;
  // Stores action output result for [Backend Call - API (Help Chat Post)] action in Icon widget.
  ApiCallResponse? helpChatPostComp;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
