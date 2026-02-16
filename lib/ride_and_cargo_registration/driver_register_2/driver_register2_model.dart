import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'dart:async';
import 'driver_register2_widget.dart' show DriverRegister2Widget;
import 'package:flutter/material.dart';

class DriverRegister2Model extends FlutterFlowModel<DriverRegister2Widget> {
  ///  Local state fields for this page.

  String step = 'step2';

  dynamic emptyJson;

  String vehicleNumber = '';

  bool vehicleNumberValidation = false;

  String? typeOfService = '';

  List<String> rideList = [];
  void addToRideList(String item) => rideList.add(item);
  void removeFromRideList(String item) => rideList.remove(item);
  void removeAtIndexFromRideList(int index) => rideList.removeAt(index);
  void insertAtIndexInRideList(int index, String item) =>
      rideList.insert(index, item);
  void updateRideListAtIndex(int index, Function(String) updateFn) =>
      rideList[index] = updateFn(rideList[index]);

  List<String> outstationLIst = [];
  void addToOutstationLIst(String item) => outstationLIst.add(item);
  void removeFromOutstationLIst(String item) => outstationLIst.remove(item);
  void removeAtIndexFromOutstationLIst(int index) =>
      outstationLIst.removeAt(index);
  void insertAtIndexInOutstationLIst(int index, String item) =>
      outstationLIst.insert(index, item);
  void updateOutstationLIstAtIndex(int index, Function(String) updateFn) =>
      outstationLIst[index] = updateFn(outstationLIst[index]);

  bool ishide = true;

  String isoutstation = 'no';

  String serviceSelected = 'no';

  bool fitsttime = true;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (Cargo Vehicle View Driver)] action in Driver_register_2 widget.
  ApiCallResponse? apiResultx32;
  // State field(s) for servicetype widget.
  String? servicetypeValue;
  FormFieldController<String>? servicetypeValueController;
  // State field(s) for OutSwitch widget.
  bool? outSwitchValue;
  // Stores action output result for [Bottom Sheet - YearSearch] action in Container widget.
  dynamic year;
  // Stores action output result for [Bottom Sheet - vehicleColorSearch] action in Container widget.
  dynamic color;
  // Stores action output result for [Action Block - RideValidation] action in SubmitButton widget.
  bool? rideValidation;
  // Stores action output result for [Action Block - CargoValidation] action in SubmitButton widget.
  bool? cargoValidation;
  // Stores action output result for [Backend Call - API (check Vehicle Exist With driver)] action in SubmitButton widget.
  ApiCallResponse? checkvehiclenumber;
  // Stores action output result for [Backend Call - API (Check Vehicle Number Exist)] action in SubmitButton widget.
  ApiCallResponse? checkVehicleNumberExistRes;
  // Stores action output result for [Backend Call - API (Driver Update Outstation And Helper)] action in SubmitButton widget.
  ApiCallResponse? outstationupdate;
  // Stores action output result for [Backend Call - API (Vehicle Post)] action in SubmitButton widget.
  ApiCallResponse? vehicleUpdateRes;
  // Stores action output result for [Backend Call - API (Vehicle Id Update)] action in SubmitButton widget.
  ApiCallResponse? driverVehicleIdUpdateRes;
  // Stores action output result for [Backend Call - API (Ride Boolean Update)] action in SubmitButton widget.
  ApiCallResponse? ridebooleanupdate;
  // Stores action output result for [Backend Call - API (Cargo Vehicle Id Update)] action in SubmitButton widget.
  ApiCallResponse? drivercargoVehicleIdUpdateRes;
  // Stores action output result for [Backend Call - API (Cargo Boolean Update)] action in SubmitButton widget.
  ApiCallResponse? cargobooleanupdate;
  // Stores action output result for [Backend Call - API (Update Vehicle Number)] action in SubmitButton widget.
  ApiCallResponse? updateVehicleNumberAO;
  // Stores action output result for [Bottom Sheet - DriverLicence] action in Column widget.
  bool? licenceStatus;
  bool apiRequestCompleted2 = false;
  String? apiRequestLastUniqueKey2;
  // Stores action output result for [Bottom Sheet - RcBook] action in Column widget.
  bool? rcBookStatus;
  bool apiRequestCompleted1 = false;
  String? apiRequestLastUniqueKey1;
  // Stores action output result for [Bottom Sheet - DriverImage] action in Column widget.
  bool? driverImageStatus;
  // Stores action output result for [Bottom Sheet - Insurance] action in Column widget.
  bool? insuranceStatus;
  // Stores action output result for [Backend Call - API (Driver Attachment CheckList)] action in Button widget.
  ApiCallResponse? driverAttachmentStatusResponse;
  // Stores action output result for [Action Block - CheckAppLocation] action in Button widget.
  bool? locationResult;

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

  final _driverDocumentViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentViewCache() => _driverDocumentViewManager.clear();
  void clearDriverDocumentViewCacheKey(String? uniqueKey) =>
      _driverDocumentViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverPersonalDocumentCache();

    clearDriverDocumentViewCache();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted2;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForApiRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted1;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
