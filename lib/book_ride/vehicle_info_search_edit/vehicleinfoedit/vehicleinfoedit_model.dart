import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'vehicleinfoedit_widget.dart' show VehicleinfoeditWidget;
import 'package:flutter/material.dart';

class VehicleinfoeditModel extends FlutterFlowModel<VehicleinfoeditWidget> {
  ///  Local state fields for this page.

  String vehicleNumber = '';

  dynamic vehicleSearch;

  dynamic vehicleBookingType;

  dynamic vehicleCategory;

  dynamic vehicleBodyType;

  String colorValue = '';

  String yearValue = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (Vehicle Info With Id)] action in Vehicleinfoedit widget.
  ApiCallResponse? vehicleInfoResult;
  // Stores action output result for [Backend Call - API (Vehicle Info Update)] action in SubmitButton widget.
  ApiCallResponse? vehicleInfoUpdate;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
