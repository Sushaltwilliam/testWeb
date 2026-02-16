import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'sos_whatsapp_widget.dart' show SosWhatsappWidget;
import 'package:flutter/material.dart';

class SosWhatsappModel extends FlutterFlowModel<SosWhatsappWidget> {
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

  // Stores action output result for [Custom Action - getContacts] action in SosWhatsapp widget.
  List<dynamic>? getContactsList123;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - getContacts] action in TextField widget.
  List<dynamic>? searchContactResult;
  // Stores action output result for [Backend Call - API (SOS Content type get)] action in Row widget.
  ApiCallResponse? content1;

  /// Query cache managers for this widget.

  final _sOSGetShareLinkManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> sOSGetShareLink({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _sOSGetShareLinkManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSOSGetShareLinkCache() => _sOSGetShareLinkManager.clear();
  void clearSOSGetShareLinkCacheKey(String? uniqueKey) =>
      _sOSGetShareLinkManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearSOSGetShareLinkCache();
  }
}
