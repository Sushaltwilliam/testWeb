import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'vehicle_number_plate_widget.dart' show VehicleNumberPlateWidget;
import 'package:flutter/material.dart';

class VehicleNumberPlateModel
    extends FlutterFlowModel<VehicleNumberPlateWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Document Number Plate)] action in VehicleNumberPlate widget.
  ApiCallResponse? numberPlateResult;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? cameraPermissionCheck;
  bool isDataUploading_vehicleNumberPlate = false;
  FFUploadedFile uploadedLocalFile_vehicleNumberPlate =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;

  /// Query cache managers for this widget.

  final _driverDocumentNumberPlateManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentNumberPlate({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentNumberPlateManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentNumberPlateCache() =>
      _driverDocumentNumberPlateManager.clear();
  void clearDriverDocumentNumberPlateCacheKey(String? uniqueKey) =>
      _driverDocumentNumberPlateManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDocumentNumberPlateCache();
  }
}
