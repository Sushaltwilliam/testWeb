import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'aadar_owner_widget.dart' show AadarOwnerWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AadarOwnerModel extends FlutterFlowModel<AadarOwnerWidget> {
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

  String? aadhaarSetText;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Personal Document)] action in AadarOwner widget.
  ApiCallResponse? driver;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  final textFieldMask = MaskTextInputFormatter(mask: '#### #### ####');
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_owneraadar1 = false;
  FFUploadedFile uploadedLocalFile_owneraadar1 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? aadharownerupload;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel1;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckback;
  bool isDataUploading_owneraadarback = false;
  FFUploadedFile uploadedLocalFile_owneraadarback =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? aadharowneruploadback;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel2;
  // Stores action output result for [Backend Call - API (Update Owner Aadhar)] action in Button widget.
  ApiCallResponse? ownerAadar;
  // Stores action output result for [Backend Call - API (Aadhar Image Owner Update)] action in Button widget.
  ApiCallResponse? aadarowner;
  // Stores action output result for [Backend Call - API (Aadhar Back Image Owner Update)] action in Button widget.
  ApiCallResponse? aadarownerback;

  @override
  void initState(BuildContext context) {
    uploadComponentModel1 = createModel(context, () => UploadComponentModel());
    uploadComponentModel2 = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    uploadComponentModel1.dispose();
    uploadComponentModel2.dispose();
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
