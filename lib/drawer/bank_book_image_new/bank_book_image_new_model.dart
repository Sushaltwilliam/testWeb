import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'bank_book_image_new_widget.dart' show BankBookImageNewWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class BankBookImageNewModel extends FlutterFlowModel<BankBookImageNewWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  bool dateValidation = false;

  String dateValue = '';

  bool isaccount = false;

  String? accountnumber;

  bool isIFSC = false;

  String? ifsccode;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Personal Document)] action in BankBookImageNew widget.
  ApiCallResponse? driver;
  // State field(s) for accountnumber widget.
  FocusNode? accountnumberFocusNode;
  TextEditingController? accountnumberTextController;
  final accountnumberMask = MaskTextInputFormatter(mask: '#### #### ####');
  String? Function(BuildContext, String?)? accountnumberTextControllerValidator;
  // State field(s) for ifscnumber widget.
  FocusNode? ifscnumberFocusNode;
  TextEditingController? ifscnumberTextController;
  final ifscnumberMask = MaskTextInputFormatter(mask: '#### #### ####');
  String? Function(BuildContext, String?)? ifscnumberTextControllerValidator;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? permissionCheckCopy;
  bool isDataUploading_bankBookImageNew = false;
  FFUploadedFile uploadedLocalFile_bankBookImageNew =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;
  // Stores action output result for [Backend Call - API (Update Driver Account Details)] action in Button widget.
  ApiCallResponse? updated;
  // Stores action output result for [Backend Call - API (Driver BankBook Update)] action in Button widget.
  ApiCallResponse? banbookuploadResult;

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    accountnumberFocusNode?.dispose();
    accountnumberTextController?.dispose();

    ifscnumberFocusNode?.dispose();
    ifscnumberTextController?.dispose();

    uploadComponentModel.dispose();
  }
}
