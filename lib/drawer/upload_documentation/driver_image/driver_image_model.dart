import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/flutter_flow/request_manager.dart';

import 'driver_image_widget.dart' show DriverImageWidget;
import 'package:flutter/material.dart';

class DriverImageModel extends FlutterFlowModel<DriverImageWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Document Profile Photo)] action in DriverImage widget.
  ApiCallResponse? profileUpdateResult;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? cameraPermissionCheck;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;
  // Stores action output result for [Backend Call - API (Profile Update)] action in Button widget.
  ApiCallResponse? driverProfileimageUpload;

  /// Query cache managers for this widget.

  final _driverDocumentProfilePhotoManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentProfilePhoto({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentProfilePhotoManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentProfilePhotoCache() =>
      _driverDocumentProfilePhotoManager.clear();
  void clearDriverDocumentProfilePhotoCacheKey(String? uniqueKey) =>
      _driverDocumentProfilePhotoManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDocumentProfilePhotoCache();
  }
}
