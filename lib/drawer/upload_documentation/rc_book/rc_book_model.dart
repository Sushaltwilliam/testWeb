import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/request_manager.dart';

import 'rc_book_widget.dart' show RcBookWidget;
import 'package:flutter/material.dart';

class RcBookModel extends FlutterFlowModel<RcBookWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  String back64Back = '';

  bool isuploadBack = false;

  bool base64uploaded = false;

  bool baseback64uploaded = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Document RcBook)] action in RcBook widget.
  ApiCallResponse? rcBookResult;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? cameraPermissionCheck;
  bool isDataUploading_rCBookImage = false;
  FFUploadedFile uploadedLocalFile_rCBookImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? rcfront;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel1;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? cameraPermissionCheck2;
  bool isDataUploading_rCBookImageBack = false;
  FFUploadedFile uploadedLocalFile_rCBookImageBack =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? rcback;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel2;

  /// Query cache managers for this widget.

  final _documentRcBookManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> documentRcBook({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _documentRcBookManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDocumentRcBookCache() => _documentRcBookManager.clear();
  void clearDocumentRcBookCacheKey(String? uniqueKey) =>
      _documentRcBookManager.clearRequest(uniqueKey);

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

    clearDocumentRcBookCache();
  }

  /// Action blocks.
  Future frontImage(BuildContext context) async {
    if (base64 != '') {
      logFirebaseEvent('frontImage_action_block');
      await action_blocks.driverFilesUpload(
        context,
        uploadName: 'RC Book Front',
        base64: base64,
        rideorcargo: widget!.rideorcargo,
      );
      logFirebaseEvent('frontImage_update_component_state');
      base64uploaded = true;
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
      logFirebaseEvent('backImage_action_block');
      await action_blocks.driverFilesUpload(
        context,
        uploadName: 'RC Book Back',
        base64: back64Back,
        rideorcargo: widget!.rideorcargo,
      );
      logFirebaseEvent('backImage_update_component_state');
      baseback64uploaded = true;
    } else if (isuploadBack == true) {
      logFirebaseEvent('backImage_update_component_state');
      baseback64uploaded = true;
    } else {
      logFirebaseEvent('backImage_update_component_state');
      baseback64uploaded = false;
    }
  }
}
