import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'bank_book_image_widget.dart' show BankBookImageWidget;
import 'package:flutter/material.dart';

class BankBookImageModel extends FlutterFlowModel<BankBookImageWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  String dateValue = '';

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Personal Document)] action in BankBookImage widget.
  ApiCallResponse? driver;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_bankBookImage = false;
  FFUploadedFile uploadedLocalFile_bankBookImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;
  // Stores action output result for [Backend Call - API (Driver BankBook Update)] action in Button widget.
  ApiCallResponse? banbookuploadResult;

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();
  }
}
