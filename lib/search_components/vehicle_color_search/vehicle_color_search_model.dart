import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'vehicle_color_search_widget.dart' show VehicleColorSearchWidget;
import 'package:flutter/material.dart';

class VehicleColorSearchModel
    extends FlutterFlowModel<VehicleColorSearchWidget> {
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
        'rfrvtgqs' /* Field is required */,
      );
    }

    return null;
  }

  /// Query cache managers for this widget.

  final _vehicleColorSearchManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> vehicleColorSearch({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _vehicleColorSearchManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearVehicleColorSearchCache() => _vehicleColorSearchManager.clear();
  void clearVehicleColorSearchCacheKey(String? uniqueKey) =>
      _vehicleColorSearchManager.clearRequest(uniqueKey);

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

    clearVehicleColorSearchCache();
  }
}
