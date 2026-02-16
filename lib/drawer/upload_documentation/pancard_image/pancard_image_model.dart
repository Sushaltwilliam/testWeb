import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'pancard_image_widget.dart' show PancardImageWidget;
import 'package:flutter/material.dart';

class PancardImageModel extends FlutterFlowModel<PancardImageWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  String dateValue = '';

  String? panNumber;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Personal Document)] action in PancardImage widget.
  ApiCallResponse? driver;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_pancard = false;
  FFUploadedFile uploadedLocalFile_pancard =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;
  // Stores action output result for [Backend Call - API (Driver Pan Image Update)] action in Button widget.
  ApiCallResponse? pan;

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();
  }
}
