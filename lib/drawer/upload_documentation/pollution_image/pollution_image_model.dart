import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'pollution_image_widget.dart' show PollutionImageWidget;
import 'package:flutter/material.dart';

class PollutionImageModel extends FlutterFlowModel<PollutionImageWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  String dateValue = '';

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Document Pollution Certificate)] action in PollutionImage widget.
  ApiCallResponse? insuranceResult;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_pollutionImage = false;
  FFUploadedFile uploadedLocalFile_pollutionImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;

  /// Query cache managers for this widget.

  final _driverDocumentPolutionCertificateManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentPolutionCertificate({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentPolutionCertificateManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentPolutionCertificateCache() =>
      _driverDocumentPolutionCertificateManager.clear();
  void clearDriverDocumentPolutionCertificateCacheKey(String? uniqueKey) =>
      _driverDocumentPolutionCertificateManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDocumentPolutionCertificateCache();
  }
}
