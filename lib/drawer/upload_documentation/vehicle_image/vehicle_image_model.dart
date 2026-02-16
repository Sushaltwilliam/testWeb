import '/all_component/upload_component/upload_component_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'vehicle_image_widget.dart' show VehicleImageWidget;
import 'package:flutter/material.dart';

class VehicleImageModel extends FlutterFlowModel<VehicleImageWidget> {
  ///  Local state fields for this component.

  String base64 = '';

  bool isupload = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Driver Document Vehicle Photo)] action in VehicleImage widget.
  ApiCallResponse? profileUpdateResult;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Container widget.
  bool? cameraPermissionCheck;
  bool isDataUploading_vehicleImage = false;
  FFUploadedFile uploadedLocalFile_vehicleImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Container widget.
  String? profilephoto;
  // Model for uploadComponent component.
  late UploadComponentModel uploadComponentModel;
  // Stores action output result for [Backend Call - API (Profile Update)] action in Button widget.
  ApiCallResponse? driverProfileimageUpload;

  @override
  void initState(BuildContext context) {
    uploadComponentModel = createModel(context, () => UploadComponentModel());
  }

  @override
  void dispose() {
    uploadComponentModel.dispose();
  }
}
