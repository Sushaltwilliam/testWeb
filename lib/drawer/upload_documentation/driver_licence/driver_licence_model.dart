import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:async';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/request_manager.dart';

import 'driver_licence_widget.dart' show DriverLicenceWidget;
import 'package:flutter/material.dart';

class DriverLicenceModel extends FlutterFlowModel<DriverLicenceWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  String back64Back = '';

  bool isuploadBack = false;

  bool base64uploaded = false;

  bool baseback64uploaded = false;

  bool dateValidataion = false;

  bool licenceValiation = false;

  String licenceValue = '';

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (Document License)] action in DriverLicence widget.
  ApiCallResponse? driverDocumentResult;
  // State field(s) for Year widget.
  String? yearValue;
  FormFieldController<String>? yearValueController;
  // State field(s) for Month widget.
  String? monthValue;
  FormFieldController<String>? monthValueController;
  // State field(s) for day widget.
  String? dayValue;
  FormFieldController<String>? dayValueController;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? cameraCheck2;
  bool isDataUploading_licenseImage = false;
  FFUploadedFile uploadedLocalFile_licenseImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? licensefront;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel1;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheck;
  bool isDataUploading_licenseImageBack = false;
  FFUploadedFile uploadedLocalFile_licenseImageBack =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? licensebackdocumet;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel2;
  // Stores action output result for [Backend Call - API (Driver License Number Update)] action in Button widget.
  ApiCallResponse? licenceUpdateRes;

  /// Query cache managers for this widget.

  final _licenceQueryManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> licenceQuery({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _licenceQueryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLicenceQueryCache() => _licenceQueryManager.clear();
  void clearLicenceQueryCacheKey(String? uniqueKey) =>
      _licenceQueryManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    uploadComponentModel1 = createModel(context, () => UploadComponentModel());
    uploadComponentModel2 = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel1.dispose();
    uploadComponentModel2.dispose();

    /// Dispose query cache managers for this widget.

    clearLicenceQueryCache();
  }

  /// Action blocks.
  Future frontImage(BuildContext context) async {
    if (base64 != '') {
      logFirebaseEvent('frontImage_update_component_state');
      base64uploaded = true;
      logFirebaseEvent('frontImage_action_block');
      await action_blocks.driverFilesUpload(
        context,
        uploadName: 'Driver License',
        base64: base64,
        rideorcargo: widget!.rideorcargo,
      );
      logFirebaseEvent('frontImage_action_block');
      await action_blocks.driverFilesUpload(
        context,
        uploadName: 'Driver License',
        base64: base64,
        rideorcargo: widget!.rideorcargo == 'ride' ? 'cargo' : 'ride',
      );
    } else if (isupload == true) {
      logFirebaseEvent('frontImage_update_component_state');
      base64uploaded = true;
    } else {
      logFirebaseEvent('frontImage_update_component_state');
      base64uploaded = false;
    }
  }

  Future backImage(BuildContext context) async {
    if (back64Back != '') {
      logFirebaseEvent('backImage_update_component_state');
      baseback64uploaded = true;
      logFirebaseEvent('backImage_action_block');
      await action_blocks.driverFilesUpload(
        context,
        uploadName: 'Driver License Back',
        base64: back64Back,
        rideorcargo: widget!.rideorcargo,
      );
      logFirebaseEvent('backImage_action_block');
      unawaited(
        () async {
          await action_blocks.driverFilesUpload(
            context,
            uploadName: 'Driver License Back',
            base64: back64Back,
            rideorcargo: widget!.rideorcargo == 'ride' ? 'cargo' : 'ride',
          );
        }(),
      );
    } else if (isuploadBack == true) {
      logFirebaseEvent('backImage_update_component_state');
      baseback64uploaded = true;
    } else {
      logFirebaseEvent('backImage_update_component_state');
      baseback64uploaded = false;
    }
  }
}
