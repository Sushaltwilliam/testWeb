import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'dart:async';
import 'driver_register2_cargo_widget.dart' show DriverRegister2CargoWidget;
import 'package:flutter/material.dart';

class DriverRegister2CargoModel
    extends FlutterFlowModel<DriverRegister2CargoWidget> {
  ///  Local state fields for this page.

  String step = 'step2';

  String vehicleNumber = '';

  bool vehicleNumberValidation = false;

  dynamic emptyJson;

  bool ishide = true;

  String isoutstation = 'no';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for OutSwitch widget.
  bool? outSwitchValue;
  // Stores action output result for [Bottom Sheet - YearSearch] action in Container widget.
  dynamic year;
  // Stores action output result for [Bottom Sheet - vehicleColorSearch] action in Container widget.
  dynamic color;
  // State field(s) for HelperSwitch widget.
  bool? helperSwitchValue;
  // Stores action output result for [Backend Call - API (Check Vehicle Number Exist)] action in SubmitButton widget.
  ApiCallResponse? checkVehicleNumberExistRes;
  // Stores action output result for [Custom Action - permissionAction] action in SubmitButton widget.
  bool? storagePermission;
  // Stores action output result for [Custom Action - permissionAction] action in SubmitButton widget.
  bool? cameraPermission;
  // Stores action output result for [Bottom Sheet - RcBook] action in Column widget.
  bool? rcBookStatus;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Driver Attachment CheckList)] action in Button widget.
  ApiCallResponse? driverAttachmentStatusResponse;
  // Stores action output result for [Backend Call - API (Vehicle Post)] action in Button widget.
  ApiCallResponse? vehicleUpdateRes;
  // Stores action output result for [Backend Call - API (Vehicle Id Update)] action in Button widget.
  ApiCallResponse? driverVehicleIdUpdateRes;
  // Stores action output result for [Backend Call - API (Ride Boolean Update)] action in Button widget.
  ApiCallResponse? ridebooleanupdateres;
  // Stores action output result for [Backend Call - API (Cargo Vehicle Id Update)] action in Button widget.
  ApiCallResponse? drivercargoVehicleIdUpdateRes;
  // Stores action output result for [Backend Call - API (Cargo Boolean Update)] action in Button widget.
  ApiCallResponse? cargobooleanupdateres;

  /// Query cache managers for this widget.

  final _driverDocumentsViewManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverDocumentsView({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverDocumentsViewManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverDocumentsViewCache() => _driverDocumentsViewManager.clear();
  void clearDriverDocumentsViewCacheKey(String? uniqueKey) =>
      _driverDocumentsViewManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverDocumentsViewCache();
  }

  /// Action blocks.
  Future outstationOrHelperUpdate(BuildContext context) async {
    ApiCallResponse? outstationDriverUpdate;
    ApiCallResponse? helperDriverUpdate;

    if (widget!.rideorcargo == 'ride') {
      logFirebaseEvent('OutstationOrHelperUpdate_backend_call');
      outstationDriverUpdate =
          await DriverAPIGroup.driverUpdateOutstationCall.call(
        authToken: FFAppState().authtoken,
        driverId: FFAppState().DriverId,
        isOutstation: outSwitchValue,
        graphurl: FFAppConstants.graphqlurl,
      );
    } else {
      logFirebaseEvent('OutstationOrHelperUpdate_backend_call');
      helperDriverUpdate = await DriverAPIGroup.driverUpdateHelperCall.call(
        authToken: FFAppState().authtoken,
        driverId: FFAppState().DriverId,
        isDriverHelper: helperSwitchValue,
        graphurl: FFAppConstants.graphqlurl,
      );
    }
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
