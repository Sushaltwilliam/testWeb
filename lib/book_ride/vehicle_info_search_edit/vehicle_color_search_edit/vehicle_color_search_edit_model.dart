import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'vehicle_color_search_edit_widget.dart'
    show VehicleColorSearchEditWidget;
import 'package:flutter/material.dart';

class VehicleColorSearchEditModel
    extends FlutterFlowModel<VehicleColorSearchEditWidget> {
  ///  Local state fields for this component.

  String? search = '';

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
        'h7qjgenj' /* Field is required */,
      );
    }

    return null;
  }

  /// Query cache managers for this widget.

  final _vehicleColorSelectionManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> vehicleColorSelection({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _vehicleColorSelectionManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearVehicleColorSelectionCache() =>
      _vehicleColorSelectionManager.clear();
  void clearVehicleColorSelectionCacheKey(String? uniqueKey) =>
      _vehicleColorSelectionManager.clearRequest(uniqueKey);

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

    clearVehicleColorSelectionCache();
  }
}
