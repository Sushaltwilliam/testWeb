import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'edit_profile_widget.dart' show EditProfileWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EditProfileModel extends FlutterFlowModel<EditProfileWidget> {
  ///  Local state fields for this page.

  String base64 = '';

  bool isupload = false;

  String? setPanNumber;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_profileImage = false;
  FFUploadedFile uploadedLocalFile_profileImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Button widget.
  String? profileImage;
  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'og4it3y3' /* Field is required */,
      );
    }

    if (!RegExp('^[A-Za-z ]+\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '51qcdxvj' /* Invalid name */,
      );
    }
    return null;
  }

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'g8ih6kp5' /* Field is required */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'xcf2g09m' /* Invalid email */,
      );
    }
    return null;
  }

  // State field(s) for Aadhar widget.
  FocusNode? aadharFocusNode;
  TextEditingController? aadharTextController;
  final aadharMask = MaskTextInputFormatter(mask: '#### #### ####');
  String? Function(BuildContext, String?)? aadharTextControllerValidator;
  String? _aadharTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'jgaqym7o' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for panCard widget.
  FocusNode? panCardFocusNode;
  TextEditingController? panCardTextController;
  String? Function(BuildContext, String?)? panCardTextControllerValidator;
  // Stores action output result for [Backend Call - API (Edit Profile Diver)] action in Button widget.
  ApiCallResponse? driverEdit;
  // Stores action output result for [Backend Call - API (Profile Update)] action in Button widget.
  ApiCallResponse? driverProfileimageUpload;

  /// Query cache managers for this widget.

  final _driverInfoManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverInfo({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverInfoManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverInfoCache() => _driverInfoManager.clear();
  void clearDriverInfoCacheKey(String? uniqueKey) =>
      _driverInfoManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    nameTextControllerValidator = _nameTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    aadharTextControllerValidator = _aadharTextControllerValidator;
  }

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    aadharFocusNode?.dispose();
    aadharTextController?.dispose();

    panCardFocusNode?.dispose();
    panCardTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearDriverInfoCache();
  }
}
