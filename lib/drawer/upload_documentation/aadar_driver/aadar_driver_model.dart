import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/flutter_flow/request_manager.dart';

import 'aadar_driver_widget.dart' show AadarDriverWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AadarDriverModel extends FlutterFlowModel<AadarDriverWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  String dateValue = '';

  bool isuploadback = false;

  String? base64back;

  bool frontBase64Updated = false;

  bool backBase64Updated = false;

  bool aadhaarSet = false;

  String aadhaarSetText = '';

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (Driver Personal Document)] action in AadarDriver widget.
  ApiCallResponse? driver;
  // State field(s) for aadharno widget.
  FocusNode? aadharnoFocusNode;
  TextEditingController? aadharnoTextController;
  final aadharnoMask = MaskTextInputFormatter(mask: '#### #### ####');
  String? Function(BuildContext, String?)? aadharnoTextControllerValidator;
  String? _aadharnoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'c4747571' /* Aadhar number is required */,
      );
    }

    if (val.length < 14) {
      return FFLocalizations.of(context).getText(
        '6det4p2w' /* Invalid aadhar number */,
      );
    }
    if (val.length > 14) {
      return FFLocalizations.of(context).getText(
        'qt99jm8h' /* Invalid aadhar number */,
      );
    }

    return null;
  }

  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_aadar = false;
  FFUploadedFile uploadedLocalFile_aadar =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? aadharupload;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel1;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckback;
  bool isDataUploading_aadarback = false;
  FFUploadedFile uploadedLocalFile_aadarback =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? aadharuploadback;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel2;
  // Stores action output result for [Backend Call - API (Check Aadhaar Exist )] action in Button widget.
  ApiCallResponse? checkAadharExistNumber;
  // Stores action output result for [Backend Call - API (Update Driver Aadhar Isupload)] action in Button widget.
  ApiCallResponse? aadharvaluupdared;
  // Stores action output result for [Backend Call - API (Aadhar Image Driver Update)] action in Button widget.
  ApiCallResponse? aadar;
  // Stores action output result for [Backend Call - API (Aadhar Back Image Driver Update)] action in Button widget.
  ApiCallResponse? aadarback;

  /// Query cache managers for this widget.

  final _driverPersonalDocumentManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverPersonalDocument({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverPersonalDocumentManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverPersonalDocumentCache() =>
      _driverPersonalDocumentManager.clear();
  void clearDriverPersonalDocumentCacheKey(String? uniqueKey) =>
      _driverPersonalDocumentManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    aadharnoTextControllerValidator = _aadharnoTextControllerValidator;
    uploadComponentModel1 = createModel(context, () => UploadComponentModel());
    uploadComponentModel2 = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    aadharnoFocusNode?.dispose();
    aadharnoTextController?.dispose();

    uploadComponentModel1.dispose();
    uploadComponentModel2.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverPersonalDocumentCache();
  }

  /// Action blocks.
  Future checkValidation(BuildContext context) async {
    if (base64 != '') {
      logFirebaseEvent('CheckValidation_update_component_state');
      frontBase64Updated = true;
    } else if (isupload) {
      logFirebaseEvent('CheckValidation_update_component_state');
      frontBase64Updated = true;
    } else {
      logFirebaseEvent('CheckValidation_update_component_state');
      frontBase64Updated = false;
    }

    if (base64back != null && base64back != '') {
      logFirebaseEvent('CheckValidation_update_component_state');
      backBase64Updated = true;
    } else if (isuploadback) {
      logFirebaseEvent('CheckValidation_update_component_state');
      backBase64Updated = true;
    } else {
      logFirebaseEvent('CheckValidation_update_component_state');
      backBase64Updated = false;
    }
  }
}
