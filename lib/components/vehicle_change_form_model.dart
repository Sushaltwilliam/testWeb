import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/request_manager.dart';

import 'vehicle_change_form_widget.dart' show VehicleChangeFormWidget;
import 'package:flutter/material.dart';

class VehicleChangeFormModel extends FlutterFlowModel<VehicleChangeFormWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'zahq0tsq' /* Field is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (Insert Driver Request)] action in Button widget.
  ApiCallResponse? apiResultp8g;

  /// Query cache managers for this widget.

  final _nameDescriptionListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> nameDescriptionList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _nameDescriptionListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearNameDescriptionListCache() => _nameDescriptionListManager.clear();
  void clearNameDescriptionListCacheKey(String? uniqueKey) =>
      _nameDescriptionListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearNameDescriptionListCache();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
