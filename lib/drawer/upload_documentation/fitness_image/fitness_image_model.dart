import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'fitness_image_widget.dart' show FitnessImageWidget;
import 'package:flutter/material.dart';

class FitnessImageModel extends FlutterFlowModel<FitnessImageWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  String dateValue = '';

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Document Fitness Certificate)] action in FitnessImage widget.
  ApiCallResponse? insuranceResult;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_fitnessImage = false;
  FFUploadedFile uploadedLocalFile_fitnessImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;

  /// Query cache managers for this widget.

  final _driverDocumentFitnessCertificateManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentFitnessCertificate({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentFitnessCertificateManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentFitnessCertificateCache() =>
      _driverDocumentFitnessCertificateManager.clear();
  void clearDriverDocumentFitnessCertificateCacheKey(String? uniqueKey) =>
      _driverDocumentFitnessCertificateManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDocumentFitnessCertificateCache();
  }
}
