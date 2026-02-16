import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'negotiate_chat_component_widget.dart' show NegotiateChatComponentWidget;
import 'package:flutter/material.dart';

class NegotiateChatComponentModel
    extends FlutterFlowModel<NegotiateChatComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Negotitaion Chat)] action in Icon widget.
  ApiCallResponse? chatPostResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
