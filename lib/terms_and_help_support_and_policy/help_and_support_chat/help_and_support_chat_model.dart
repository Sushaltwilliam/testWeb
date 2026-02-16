import '/backend/api_requests/api_calls.dart';
import '/drawer/side_bar/side_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'help_and_support_chat_widget.dart' show HelpAndSupportChatWidget;
import 'package:flutter/material.dart';

class HelpAndSupportChatModel
    extends FlutterFlowModel<HelpAndSupportChatWidget> {
  ///  Local state fields for this page.

  bool type = false;

  ///  State fields for stateful widgets in this page.

  // Model for sideBar component.
  late SideBarModel sideBarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (Get Help Desk Channel)] action in Icon widget.
  ApiCallResponse? getHelp;
  // Stores action output result for [Backend Call - API (Help Chat Post)] action in Icon widget.
  ApiCallResponse? helpChatPost;

  @override
  void initState(BuildContext context) {
    sideBarModel = createModel(context, () => SideBarModel());
  }

  @override
  void dispose() {
    sideBarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
