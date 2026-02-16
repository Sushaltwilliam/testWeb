import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'loadtype_widget.dart' show LoadtypeWidget;
import 'package:flutter/material.dart';

class LoadtypeModel extends FlutterFlowModel<LoadtypeWidget> {
  ///  Local state fields for this component.

  String? search;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'u1bhp9a3' /* Field is required */,
      );
    }

    return null;
  }

  /// Query cache managers for this widget.

  final _descriptionHistoryManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> descriptionHistory({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _descriptionHistoryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDescriptionHistoryCache() => _descriptionHistoryManager.clear();
  void clearDescriptionHistoryCacheKey(String? uniqueKey) =>
      _descriptionHistoryManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    textController2Validator = _textController2Validator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    /// Dispose query cache managers for this widget.

    clearDescriptionHistoryCache();
  }
}
