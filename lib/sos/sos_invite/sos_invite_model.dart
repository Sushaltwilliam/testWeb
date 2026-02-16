import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'sos_invite_widget.dart' show SosInviteWidget;
import 'package:flutter/material.dart';

class SosInviteModel extends FlutterFlowModel<SosInviteWidget> {
  ///  Local state fields for this component.

  List<dynamic> listContacts = [];
  void addToListContacts(dynamic item) => listContacts.add(item);
  void removeFromListContacts(dynamic item) => listContacts.remove(item);
  void removeAtIndexFromListContacts(int index) => listContacts.removeAt(index);
  void insertAtIndexInListContacts(int index, dynamic item) =>
      listContacts.insert(index, item);
  void updateListContactsAtIndex(int index, Function(dynamic) updateFn) =>
      listContacts[index] = updateFn(listContacts[index]);

  bool loading = true;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getContacts] action in SosInvite widget.
  List<dynamic>? getContactsList;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - getContacts] action in TextField widget.
  List<dynamic>? searchContactResult;
  // Stores action output result for [Backend Call - API (SOS Exist Driver Check)] action in Button widget.
  ApiCallResponse? sOSCheck;
  // Stores action output result for [Backend Call - API (SOS Update)] action in Button widget.
  ApiCallResponse? apiResult17e;
  // Stores action output result for [Backend Call - API (SOS Contact Post)] action in Button widget.
  ApiCallResponse? apiResultpc8;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
