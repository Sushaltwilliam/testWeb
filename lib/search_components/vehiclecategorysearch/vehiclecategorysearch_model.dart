import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'vehiclecategorysearch_widget.dart' show VehiclecategorysearchWidget;
import 'package:flutter/material.dart';

class VehiclecategorysearchModel
    extends FlutterFlowModel<VehiclecategorysearchWidget> {
  ///  Local state fields for this component.

  String? search = '';

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  /// Query cache managers for this widget.

  final _cargoVehicleCategoryManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoVehicleCategory({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoVehicleCategoryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoVehicleCategoryCache() => _cargoVehicleCategoryManager.clear();
  void clearCargoVehicleCategoryCacheKey(String? uniqueKey) =>
      _cargoVehicleCategoryManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    /// Dispose query cache managers for this widget.

    clearCargoVehicleCategoryCache();
  }
}
