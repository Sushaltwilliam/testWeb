import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'invite_friends_widget.dart' show InviteFriendsWidget;
import 'package:flutter/material.dart';

class InviteFriendsModel extends FlutterFlowModel<InviteFriendsWidget> {
  ///  Local state fields for this page.

  List<dynamic> listContacts = [];
  void addToListContacts(dynamic item) => listContacts.add(item);
  void removeFromListContacts(dynamic item) => listContacts.remove(item);
  void removeAtIndexFromListContacts(int index) => listContacts.removeAt(index);
  void insertAtIndexInListContacts(int index, dynamic item) =>
      listContacts.insert(index, item);
  void updateListContactsAtIndex(int index, Function(dynamic) updateFn) =>
      listContacts[index] = updateFn(listContacts[index]);

  bool loading = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getContacts] action in InviteFriends widget.
  List<dynamic>? getContactsList;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - getContacts] action in TextField widget.
  List<dynamic>? searchContactResult;
  // Stores action output result for [Backend Call - API (Driver Referral Number)] action in Column widget.
  ApiCallResponse? driverrefer;

  /// Query cache managers for this widget.

  final _shareLinkManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> shareLink({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _shareLinkManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearShareLinkCache() => _shareLinkManager.clear();
  void clearShareLinkCacheKey(String? uniqueKey) =>
      _shareLinkManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearShareLinkCache();
  }
}
