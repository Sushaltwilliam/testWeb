import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'sos_update_widget.dart' show SosUpdateWidget;
import 'package:flutter/material.dart';

class SosUpdateModel extends FlutterFlowModel<SosUpdateWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '1ecap238' /* Name is required */,
      );
    }

    return null;
  }

  // State field(s) for Number widget.
  FocusNode? numberFocusNode;
  TextEditingController? numberTextController;
  String? Function(BuildContext, String?)? numberTextControllerValidator;
  String? _numberTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9jq6agoy' /* Name is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (SOS Update)] action in Button widget.
  ApiCallResponse? sOSUpdate;

  /// Query cache managers for this widget.

  final _sOSContactViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> sOSContactView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _sOSContactViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSOSContactViewCache() => _sOSContactViewManager.clear();
  void clearSOSContactViewCacheKey(String? uniqueKey) =>
      _sOSContactViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    nameTextControllerValidator = _nameTextControllerValidator;
    numberTextControllerValidator = _numberTextControllerValidator;
  }

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    numberFocusNode?.dispose();
    numberTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearSOSContactViewCache();
  }
}
