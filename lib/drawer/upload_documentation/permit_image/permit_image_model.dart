import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'permit_image_widget.dart' show PermitImageWidget;
import 'package:flutter/material.dart';

class PermitImageModel extends FlutterFlowModel<PermitImageWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  String dateValue = '';

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Document Permit Book)] action in PermitImage widget.
  ApiCallResponse? insuranceResult;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_permitImage = false;
  FFUploadedFile uploadedLocalFile_permitImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;

  /// Query cache managers for this widget.

  final _driverDocumentPermitLInkManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentPermitLInk({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentPermitLInkManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentPermitLInkCache() =>
      _driverDocumentPermitLInkManager.clear();
  void clearDriverDocumentPermitLInkCacheKey(String? uniqueKey) =>
      _driverDocumentPermitLInkManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDocumentPermitLInkCache();
  }
}
