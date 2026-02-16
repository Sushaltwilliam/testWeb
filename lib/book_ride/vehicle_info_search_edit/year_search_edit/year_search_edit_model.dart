import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'year_search_edit_widget.dart' show YearSearchEditWidget;
import 'package:flutter/material.dart';

class YearSearchEditModel extends FlutterFlowModel<YearSearchEditWidget> {
  ///  Local state fields for this component.

  String search = '';

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  /// Query cache managers for this widget.

  final _yearSearchManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> yearSearch({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _yearSearchManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearYearSearchCache() => _yearSearchManager.clear();
  void clearYearSearchCacheKey(String? uniqueKey) =>
      _yearSearchManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearYearSearchCache();
  }
}
