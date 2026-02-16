import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/request_manager.dart';

import 'insurance_widget.dart' show InsuranceWidget;
import 'package:flutter/material.dart';

class InsuranceModel extends FlutterFlowModel<InsuranceWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (Driver Document Insurance)] action in Insurance widget.
  ApiCallResponse? insuranceResult;
  // State field(s) for Year widget.
  String? yearValue;
  FormFieldController<String>? yearValueController;
  // State field(s) for Month widget.
  String? monthValue;
  FormFieldController<String>? monthValueController;
  // State field(s) for Date widget.
  String? dateValue;
  FormFieldController<String>? dateValueController;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_insuranceImage = false;
  FFUploadedFile uploadedLocalFile_insuranceImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? insuranceupload;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;
  // Stores action output result for [Backend Call - API (Driver Insurance Number Update)] action in Button widget.
  ApiCallResponse? insuranceRide;
  // Stores action output result for [Backend Call - API (Driver Insurance Number Update Cargo)] action in Button widget.
  ApiCallResponse? insuranceCargo;

  /// Query cache managers for this widget.

  final _driverDocumentInsurenceManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentInsurence({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentInsurenceManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentInsurenceCache() =>
      _driverDocumentInsurenceManager.clear();
  void clearDriverDocumentInsurenceCacheKey(String? uniqueKey) =>
      _driverDocumentInsurenceManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverDocumentInsurenceCache();
  }
}
