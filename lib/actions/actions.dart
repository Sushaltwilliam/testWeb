import '/backend/api_requests/api_calls.dart';
import '/book_ride/camera_required/camera_required_widget.dart';
import '/book_ride/g_p_scomponents/g_p_scomponents_widget.dart';
import '/book_ride/location_always_on/location_always_on_widget.dart';
import '/components/reward_widget.dart';
import '/components/scratch_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/permissions_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

Future driverFilesUpload(
  BuildContext context, {
  String? uploadName,
  String? base64,
  required String? rideorcargo,
}) async {
  ApiCallResponse? driverDocumentIspuloadUpdate;
  ApiCallResponse? driverFilesResponse;

  logFirebaseEvent('DriverFilesUpload_backend_call');
  driverDocumentIspuloadUpdate =
      await DriverAPIGroup.driverDocumentIsuploadUpdateCall.call(
    authToken: FFAppState().authtoken,
    driverId: FFAppState().DriverId,
    name: uploadName,
    rideType: rideorcargo,
    graphurl: FFAppConstants.graphqlurl,
  );

  logFirebaseEvent('DriverFilesUpload_backend_call');
  unawaited(
    () async {
      driverFilesResponse =
          await DriverDetailApisGroup.driverDocumentsCall.call(
        authToken: FFAppState().authtoken,
        driverId: FFAppState().DriverId,
        name: uploadName,
        attachment: base64,
        cargoRideType: rideorcargo,
        graphurl: FFAppConstants.graphqlurl,
      );
    }(),
  );
}

Future<bool?> rideValidation(
  BuildContext context, {
  required dynamic vehicleSearch,
}) async {
  if (getJsonField(
        vehicleSearch,
        r'''$.name''',
      ) !=
      null) {
    return true;
  }

  logFirebaseEvent('RideValidation_custom_action');
  await actions.showToastMessage(
    context,
    'Vehicle Required...',
    'success',
    5,
  );
  return false;
}

Future<bool?> cargoValidation(
  BuildContext context, {
  required dynamic cargoSearch,
}) async {
  if (getJsonField(
        cargoSearch,
        r'''$.name''',
      ) !=
      null) {
    return true;
  }

  logFirebaseEvent('CargoValidation_custom_action');
  await actions.showToastMessage(
    context,
    'Vehicle Type is Required...',
    'success',
    5,
  );
  return true;
}

Future languageSet(BuildContext context) async {
  if (FFAppState().language == 'tamil') {
    logFirebaseEvent('languageSet_set_app_language');
    setAppLanguage(context, 'ta');
  } else if (FFAppState().language == 'malayalam') {
    logFirebaseEvent('languageSet_set_app_language');
    setAppLanguage(context, 'ml');
  } else if (FFAppState().language == 'hindi') {
    logFirebaseEvent('languageSet_set_app_language');
    setAppLanguage(context, 'hi');
  } else if (FFAppState().language == 'telugu') {
    logFirebaseEvent('languageSet_set_app_language');
    setAppLanguage(context, 'te');
  } else if (FFAppState().language == 'kannada') {
    logFirebaseEvent('languageSet_set_app_language');
    setAppLanguage(context, 'kn');
  } else {
    logFirebaseEvent('languageSet_set_app_language');
    setAppLanguage(context, 'en');
  }
}

Future rideTypeUpdate(BuildContext context) async {
  ApiCallResponse? rideTypeResult;

  logFirebaseEvent('RideTypeUpdate_backend_call');
  rideTypeResult = await DriverAPIGroup.getVehicleTypeCall.call(
    driverId: FFAppState().DriverId,
    authToken: FFAppState().authtoken,
    graphurl: FFAppConstants.graphqlurl,
  );

  logFirebaseEvent('RideTypeUpdate_update_app_state');
  FFAppState().RideType = valueOrDefault<String>(
            DriverAPIGroup.getVehicleTypeCall.rideType(
              (rideTypeResult.jsonBody ?? ''),
            ),
            '0',
          ) !=
          ''
      ? valueOrDefault<String>(
          DriverAPIGroup.getVehicleTypeCall.rideType(
            (rideTypeResult.jsonBody ?? ''),
          ),
          '0',
        )
      : '';
  FFAppState().RideTypeBookingId = (valueOrDefault<int>(
            DriverAPIGroup.getVehicleTypeCall.bookingType(
              (rideTypeResult.jsonBody ?? ''),
            ),
            0,
          ) !=
          null
      ? valueOrDefault<int>(
          DriverAPIGroup.getVehicleTypeCall.bookingType(
            (rideTypeResult.jsonBody ?? ''),
          ),
          0,
        )
      : null)!;
  FFAppState().update(() {});
}

Future<bool?> walletAddMoney(
  BuildContext context, {
  int? amount,
  int? walletId,
  String? transID,
}) async {
  ApiCallResponse? walletAmoutUpdate;

  logFirebaseEvent('WalletAddMoney_backend_call');
  walletAmoutUpdate = await DriverAPIGroup.creditwalletUpdateCall.call(
    authToken: FFAppState().authtoken,
    walletId: walletId,
    creditPrice: amount?.toDouble(),
    graphurl: FFAppConstants.graphqlurl,
    transactionId: '',
  );

  if ((walletAmoutUpdate.succeeded ?? true)) {
    return true;
  }

  return false;
}

Future<bool?> referelnumbercheck(
  BuildContext context, {
  String? coopen,
}) async {
  ApiCallResponse? referalresult;

  if (coopen != null && coopen != '') {
    logFirebaseEvent('Referelnumbercheck_backend_call');
    referalresult = await DriverAPIGroup.validReferralCodeCall.call(
      referralCode: coopen,
      graphurl: FFAppConstants.graphqlurl,
    );

    if (DriverAPIGroup.validReferralCodeCall
            .master(
              (referalresult.jsonBody ?? ''),
            )!
            .length >
        0) {
      return true;
    }

    return false;
  } else {
    return true;
  }
}

Future stateCheck(BuildContext context) async {
  ApiCallResponse? driverstatecheck;

  logFirebaseEvent('StateCheck_backend_call');
  driverstatecheck = await DriverAPIGroup.driverStateCheckCall.call(
    authToken: FFAppState().authtoken,
    id: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  if ((driverstatecheck.succeeded ?? true)) {
    logFirebaseEvent('StateCheck_update_app_state');
    FFAppState().DriverStateCheckNew = getJsonField(
      (driverstatecheck.jsonBody ?? ''),
      r'''$.vb_driver_master[:].state''',
    ).toString().toString();
  }
}

Future locationEnableCheck(
  BuildContext context, {
  required bool? ifCheck,
}) async {
  bool? checkLocationServiceEnable;
  bool? checkLocationPermissionEnable;

  if ((isWeb == false) && (ifCheck == true)) {
    logFirebaseEvent('LocationEnableCheck_custom_action');
    await actions.enableLocationRequest();
    logFirebaseEvent('LocationEnableCheck_custom_action');
    checkLocationServiceEnable = await actions.checkLocationServiceEnable();
    if (checkLocationServiceEnable) {
      logFirebaseEvent('LocationEnableCheck_custom_action');
      checkLocationPermissionEnable = await actions.checkLocationAlwaysEnable();
      if (!checkLocationPermissionEnable) {
        logFirebaseEvent('LocationEnableCheck_alert_dialog');
        await showDialog(
          barrierDismissible: false,
          context: context,
          builder: (dialogContext) {
            return Dialog(
              elevation: 0,
              insetPadding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              alignment: AlignmentDirectional(0.0, 0.0)
                  .resolve(Directionality.of(context)),
              child: WebViewAware(
                child: LocationAlwaysOnWidget(),
              ),
            );
          },
        );
      }
    } else {
      logFirebaseEvent('LocationEnableCheck_alert_dialog');
      await showDialog(
        context: context,
        builder: (dialogContext) {
          return Dialog(
            elevation: 0,
            insetPadding: EdgeInsets.zero,
            backgroundColor: Colors.transparent,
            alignment: AlignmentDirectional(0.0, 0.0)
                .resolve(Directionality.of(context)),
            child: WebViewAware(
              child: GPScomponentsWidget(
                pageType: 'other',
              ),
            ),
          );
        },
      );
    }
  }
}

Future<bool?> cameraPernissionCheck(BuildContext context) async {
  logFirebaseEvent('cameraPernissionCheck_request_permission');
  await requestPermission(cameraPermission);
  if (await getPermissionStatus(cameraPermission)) {
    return true;
  }

  logFirebaseEvent('cameraPernissionCheck_request_permission');
  await requestPermission(cameraPermission);
  if (await getPermissionStatus(cameraPermission)) {
    return true;
  }

  logFirebaseEvent('cameraPernissionCheck_alert_dialog');
  await showDialog(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        elevation: 0,
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        alignment:
            AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
        child: WebViewAware(
          child: CameraRequiredWidget(),
        ),
      );
    },
  );

  return false;
}

Future profileImageBase64(BuildContext context) async {
  ApiCallResponse? base64Response;
  String? baseType;

  logFirebaseEvent('profileImageBase64_backend_call');
  base64Response = await DriverAPIGroup.driverMasterBaseCall.call(
    driverId: FFAppState().DriverId,
    authToken: FFAppState().authtoken,
    graphurl: FFAppConstants.graphqlurl,
  );

  if ((base64Response.succeeded ?? true)) {
    logFirebaseEvent('profileImageBase64_custom_action');
    baseType = await actions.base64totype(
      DriverAPIGroup.driverMasterBaseCall.base64(
        (base64Response.jsonBody ?? ''),
      )!,
    );
    logFirebaseEvent('profileImageBase64_update_app_state');
    FFAppState().Base64typeimage = functions.base64Concat(
        baseType,
        DriverAPIGroup.driverMasterBaseCall.base64(
          (base64Response.jsonBody ?? ''),
        ))!;
    FFAppState().update(() {});
    logFirebaseEvent('profileImageBase64_update_app_state');
    FFAppState().profileBase64 = DriverAPIGroup.driverMasterBaseCall.base64(
      (base64Response.jsonBody ?? ''),
    )!;
    FFAppState().update(() {});
  }
}

Future driverLocationUpdate(BuildContext context) async {
  LatLng currentUserLocationValue =
      await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));

  logFirebaseEvent('DriverLocationUpdate_update_app_state');
  FFAppState().currentLocation = currentUserLocationValue;
  FFAppState().update(() {});
}

Future<bool?> checkAppLocation(
  BuildContext context, {
  String? pageType,
}) async {
  bool? applocationStatus;

  logFirebaseEvent('CheckAppLocation_custom_action');
  applocationStatus = await actions.checkAppLocationEnable();
  if (!applocationStatus) {
    logFirebaseEvent('CheckAppLocation_alert_dialog');
    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) {
        return Dialog(
          elevation: 0,
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          alignment: AlignmentDirectional(0.0, 0.0)
              .resolve(Directionality.of(context)),
          child: WebViewAware(
            child: GPScomponentsWidget(
              pageType: pageType!,
            ),
          ),
        );
      },
    );
  } else {
    return true;
  }

  return null;
}

Future driverStatusUpdate(BuildContext context) async {
  ApiCallResponse? driverDashboardResult;
  ApiCallResponse? rescity;
  ApiCallResponse? cargovehicelTypereuslt;

  logFirebaseEvent('DriverStatusUpdate_backend_call');
  driverDashboardResult = await DriverDetailApisGroup.driverDashboardCall.call(
    id: FFAppState().DriverId,
    authToken: FFAppState().authtoken,
    graphurl: FFAppConstants.graphqlurl,
  );

  if ((driverDashboardResult.succeeded ?? true)) {
    logFirebaseEvent('DriverStatusUpdate_update_app_state');
    FFAppState().driverStatus =
        DriverDetailApisGroup.driverDashboardCall.dailyStatus(
                  (driverDashboardResult.jsonBody ?? ''),
                ) ==
                'active'
            ? true
            : false;
    FFAppState().driverApproval =
        DriverDetailApisGroup.driverDashboardCall.approveStatus(
                  (driverDashboardResult.jsonBody ?? ''),
                ) ==
                'approved'
            ? true
            : false;
    FFAppState().DriverStateCheckNew =
        DriverDetailApisGroup.driverDashboardCall.approveStatus(
      (driverDashboardResult.jsonBody ?? ''),
    )!;
    FFAppState().drivercargostatus =
        DriverDetailApisGroup.driverDashboardCall.cargoStatus(
                  (driverDashboardResult.jsonBody ?? ''),
                ) ==
                'active'
            ? true
            : false;
    FFAppState().drivercargoapprove =
        DriverDetailApisGroup.driverDashboardCall.cargoApproveStatus(
                  (driverDashboardResult.jsonBody ?? ''),
                ) ==
                'approved'
            ? true
            : false;
    FFAppState().DriverStateCheckCargoNew =
        DriverDetailApisGroup.driverDashboardCall.cargoApproveStatus(
      (driverDashboardResult.jsonBody ?? ''),
    )!;
    FFAppState().OutstationUpdate =
        DriverDetailApisGroup.driverDashboardCall.isOutstation(
                  (driverDashboardResult.jsonBody ?? ''),
                ) ==
                true
            ? true
            : false;
    FFAppState().update(() {});
  }
  logFirebaseEvent('DriverStatusUpdate_backend_call');
  rescity = await CargoGroup.resCityGetCall.call(
    driverId: FFAppState().DriverId,
    authToken: FFAppState().authtoken,
    graphurl: FFAppConstants.graphqlurl,
  );

  if ((rescity.succeeded ?? true)) {
    logFirebaseEvent('DriverStatusUpdate_update_app_state');
    FFAppState().CityIDNAME = CargoGroup.resCityGetCall.cityJson(
      (rescity.jsonBody ?? ''),
    );
    FFAppState().update(() {});
  }
  if (FFAppState().isCargo) {
    logFirebaseEvent('DriverStatusUpdate_backend_call');
    cargovehicelTypereuslt = await CargoGroup.getCargoVehicleTypeCall.call(
      authToken: FFAppState().authtoken,
      driverId: FFAppState().DriverId,
      graphurl: FFAppConstants.graphqlurl,
    );

    if ((cargovehicelTypereuslt.succeeded ?? true)) {
      logFirebaseEvent('DriverStatusUpdate_update_app_state');
      FFAppState().cargoVehicleType =
          CargoGroup.getCargoVehicleTypeCall.vehicleTypeId(
                    (cargovehicelTypereuslt.jsonBody ?? ''),
                  ) !=
                  null
              ? CargoGroup.getCargoVehicleTypeCall.vehicleTypeId(
                  (cargovehicelTypereuslt.jsonBody ?? ''),
                )!
              : 0;
      FFAppState().cargovehicleTypeList = functions
          .getCargoVehicleType(valueOrDefault<int>(
            CargoGroup.getCargoVehicleTypeCall.vehicleType(
              (cargovehicelTypereuslt.jsonBody ?? ''),
            ),
            0,
          ))!
          .toList()
          .cast<int>();
      FFAppState().cargoVehicleTypeDriver =
          CargoGroup.getCargoVehicleTypeCall.vehicleType(
        (cargovehicelTypereuslt.jsonBody ?? ''),
      )!;
      FFAppState().update(() {});
    }
  }
}

Future driverChangeStatus(
  BuildContext context, {
  bool? status,
}) async {
  ApiCallResponse? driverstatusUpdateRes;

  logFirebaseEvent('DriverChangeStatus_backend_call');
  driverstatusUpdateRes =
      await DriverDetailApisGroup.driverStatusUpdateCall.call(
    authToken: FFAppState().authtoken,
    id: FFAppState().DriverId,
    dailyStatus: status! ? 'active' : 'inactive',
    graphurl: FFAppConstants.graphqlurl,
  );

  logFirebaseEvent('DriverChangeStatus_update_app_state');
  FFAppState().driverStatus = status;
  FFAppState().update(() {});
}

Future<bool?> tokenList(BuildContext context) async {
  ApiCallResponse? tokenresult;

  logFirebaseEvent('TokenList_backend_call');
  tokenresult = await DriverAPIGroup.tokenListCall.call(
    token: FFAppState().authtoken,
    graphurl: FFAppConstants.graphqlurl,
  );

  if ((tokenresult.succeeded ?? true)) {
    if (DriverAPIGroup.tokenListCall.count(
          (tokenresult.jsonBody ?? ''),
        ) ==
        1) {
      return true;
    }

    return false;
  } else {
    return true;
  }
}

Future driverChangeStatusCargo(
  BuildContext context, {
  bool? status,
}) async {
  ApiCallResponse? driverstatusUpdateCargo;

  logFirebaseEvent('DriverChangeStatusCargo_backend_call');
  driverstatusUpdateCargo =
      await CargoGroup.updateDriverCargoOnlineStatusCall.call(
    authToken: FFAppState().authtoken,
    driverId: FFAppState().DriverId,
    status: status! ? 'active' : 'inactive',
    graphurl: FFAppConstants.graphqlurl,
  );

  logFirebaseEvent('DriverChangeStatusCargo_update_app_state');
  FFAppState().drivercargostatus = status;
  FFAppState().update(() {});
}

Future stateCheckCargo(BuildContext context) async {
  ApiCallResponse? driverstatecheckcargo;

  logFirebaseEvent('StateCheckCargo_backend_call');
  driverstatecheckcargo = await CargoGroup.checkCargoApprovalStatusCall.call(
    authToken: FFAppState().authtoken,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  if ((driverstatecheckcargo.succeeded ?? true)) {
    logFirebaseEvent('StateCheckCargo_update_app_state');
    FFAppState().DriverStateCheckCargoNew =
        CargoGroup.checkCargoApprovalStatusCall.status(
      (driverstatecheckcargo.jsonBody ?? ''),
    )!;
  }
}

Future updateLicenseDate(BuildContext context) async {
  ApiCallResponse? updateLicence;

  logFirebaseEvent('updateLicenseDate_backend_call');
  updateLicence = await DriverAPIGroup.driverLicenseExpireDateCall.call(
    authToken: FFAppState().authtoken,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  if ((updateLicence.succeeded ?? true)) {
    logFirebaseEvent('updateLicenseDate_update_app_state');
    FFAppState().updateLicence = <String, dynamic>{
      'date': DriverAPIGroup.driverLicenseExpireDateCall.expiryDate(
        (updateLicence.jsonBody ?? ''),
      ),
      'status': functions.checkLicenseStatus(
          DriverAPIGroup.driverLicenseExpireDateCall.expiryDate(
                        (updateLicence.jsonBody ?? ''),
                      ) !=
                      null &&
                  DriverAPIGroup.driverLicenseExpireDateCall.expiryDate(
                        (updateLicence.jsonBody ?? ''),
                      ) !=
                      ''
              ? DriverAPIGroup.driverLicenseExpireDateCall.expiryDate(
                  (updateLicence.jsonBody ?? ''),
                )
              : getCurrentTimestamp.toString()),
    };
    FFAppState().update(() {});
  }
}

Future scratch(BuildContext context) async {
  ApiCallResponse? driverDashboard;
  ApiCallResponse? driverScratch;

  logFirebaseEvent('Scratch_backend_call');
  driverDashboard = await DriverDetailApisGroup.driverDashboardCall.call(
    id: FFAppState().DriverId,
    authToken: FFAppState().authtoken,
    graphurl: FFAppConstants.graphqlurl,
  );

  if (DriverDetailApisGroup.driverDashboardCall.approveStatus(
        (driverDashboard.jsonBody ?? ''),
      ) ==
      'approved') {
    logFirebaseEvent('Scratch_backend_call');
    driverScratch = await OutstationGroup.driverScratchCall.call(
      authToken: FFAppState().authtoken,
      driverId: FFAppState().DriverId,
      graphurl: FFAppConstants.graphqlurl,
    );

    if (OutstationGroup.driverScratchCall.status(
          (driverScratch.jsonBody ?? ''),
        ) ==
        'successfull') {
      logFirebaseEvent('Scratch_alert_dialog');
      await showDialog(
        context: context,
        builder: (dialogContext) {
          return Dialog(
            elevation: 0,
            insetPadding: EdgeInsets.zero,
            backgroundColor: Colors.transparent,
            alignment: AlignmentDirectional(0.0, 0.0)
                .resolve(Directionality.of(context)),
            child: WebViewAware(
              child: ScratchCardWidget(
                id: OutstationGroup.driverScratchCall.id(
                  (driverScratch?.jsonBody ?? ''),
                )!,
              ),
            ),
          );
        },
      );
    }
  }
}

Future updateBookingSOS(
  BuildContext context, {
  int? bookingid,
  String? sostype,
}) async {
  ApiCallResponse? sosupdateResult;

  logFirebaseEvent('UpdateBookingSOS_backend_call');
  sosupdateResult = await SosGroup.sOSUpdateTypeCall.call(
    authToken: FFAppState().authtoken,
    bookingId: bookingid,
    raisedSosRequestDriver: sostype,
    graphurl: FFAppConstants.graphqlurl,
  );
}

Future<String?> internetStatusCheck(BuildContext context) async {
  String? internetStatus;

  logFirebaseEvent('InternetStatusCheck_custom_action');
  internetStatus = await actions.checkInternetConnection(
    context,
  );
  return internetStatus;
}

Future driverImagesUpdate(
  BuildContext context, {
  required String? pan,
  required String? driveraadar,
  required String? owneraadar,
}) async {
  ApiCallResponse? panresult;
  ApiCallResponse? driveraadarresult;
  ApiCallResponse? owneraadarresult;

  logFirebaseEvent('DriverImagesUpdate_backend_call');
  panresult = await DriverAPIGroup.driverPanImageUpdateCall.call(
    authToken: FFAppState().authtoken,
    panImage: pan,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  logFirebaseEvent('DriverImagesUpdate_backend_call');
  driveraadarresult = await DriverAPIGroup.aadharImageDriverUpdateCall.call(
    authToken: FFAppState().authtoken,
    aadharImageDriver: driveraadar,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  logFirebaseEvent('DriverImagesUpdate_backend_call');
  owneraadarresult = await DriverAPIGroup.aadharImageOwnerUpdateCall.call(
    authToken: FFAppState().authtoken,
    aadharImageOwner: owneraadar,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );
}

Future cargobookingstatuscount(BuildContext context) async {
  ApiCallResponse? cargoBookingStatusCount;

  logFirebaseEvent('Cargobookingstatuscount_backend_call');
  cargoBookingStatusCount = await CargoGroup.cargoBookingStatusCountCall.call(
    authToken: FFAppState().authtoken,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  if (CargoGroup.cargoBookingStatusCountCall.count(
        (cargoBookingStatusCount.jsonBody ?? ''),
      )! >
      0) {
    logFirebaseEvent('Cargobookingstatuscount_navigate_to');

    context.pushNamed(
      CargoPickupWidget.routeName,
      queryParameters: {
        'bookingId': serializeParam(
          CargoGroup.cargoBookingStatusCountCall.id(
            (cargoBookingStatusCount.jsonBody ?? ''),
          ),
          ParamType.int,
        ),
      }.withoutNulls,
    );
  }
}

Future outstationbookingstatuscount(BuildContext context) async {
  ApiCallResponse? outStationBookingStatusCount;

  logFirebaseEvent('Outstationbookingstatuscount_backend_cal');
  outStationBookingStatusCount =
      await OutstationGroup.outstationBookingStatusCountCall.call(
    authToken: FFAppState().authtoken,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  if (OutstationGroup.outstationBookingStatusCountCall.count(
        (outStationBookingStatusCount.jsonBody ?? ''),
      )! >
      0) {
    logFirebaseEvent('Outstationbookingstatuscount_navigate_to');

    context.pushNamed(
      OutstationPickupWidget.routeName,
      queryParameters: {
        'bookingId': serializeParam(
          OutstationGroup.outstationBookingStatusCountCall.id(
            (outStationBookingStatusCount.jsonBody ?? ''),
          ),
          ParamType.int,
        ),
      }.withoutNulls,
    );
  }
}

Future checkDiverRegistrationStatus(BuildContext context) async {
  ApiCallResponse? checkDriver;

  if (FFAppState().authtoken != '') {
    logFirebaseEvent('CheckDiverRegistrationStatus_backend_cal');
    checkDriver = await DriverAPIGroup.checkDiverRegistrationStatusCall.call(
      authToken: FFAppState().authtoken,
      driverId: FFAppState().DriverId,
      graphurl: FFAppConstants.graphqlurl,
    );

    if ((checkDriver.succeeded ?? true)) {
      logFirebaseEvent('CheckDiverRegistrationStatus_update_app_');
      FFAppState().progressPage =
          DriverAPIGroup.checkDiverRegistrationStatusCall.status(
                    (checkDriver.jsonBody ?? ''),
                  ) ==
                  'register3'
              ? 'register2'
              : DriverAPIGroup.checkDiverRegistrationStatusCall.status(
                  (checkDriver.jsonBody ?? ''),
                )!;
      FFAppState().update(() {});
    }
  }
}

Future updatedriverregistrationstatus(
  BuildContext context, {
  String? status,
}) async {
  ApiCallResponse? updateDriverStatus;

  logFirebaseEvent('Updatedriverregistrationstatus_backend_c');
  updateDriverStatus =
      await DriverAPIGroup.updateDriverRegistrationStatusCall.call(
    authToken: FFAppState().authtoken,
    driverRegistrationStatus: status,
    driverId: FFAppState().DriverId,
    graphurl: FFAppConstants.graphqlurl,
  );

  logFirebaseEvent('Updatedriverregistrationstatus_backend_c');
  await CargoGroup.driverAppDownloadAndroidIosCall.call(
    authToken: FFAppState().authtoken,
    graphurl: FFAppConstants.graphqlurl,
    driverId: FFAppState().DriverId,
    downloadFrom: isAndroid ? 'android' : 'ios',
  );
}

Future logoutUpdate(BuildContext context) async {
  logFirebaseEvent('logoutUpdate_update_app_state');
  FFAppState().driverStatus = false;
  FFAppState().drivercargostatus = false;
  FFAppState().driverApproval = false;
  FFAppState().drivercargoapprove = false;
  FFAppState().update(() {});
}

Future deviceInfoUpdated(BuildContext context) async {
  String? deviceplus;
  ApiCallResponse? dRiverdevice;

  if (!FFAppState().Isdeviceinfoupdated) {
    logFirebaseEvent('DeviceInfoUpdated_custom_action');
    deviceplus = await actions.deviceplus();
    logFirebaseEvent('DeviceInfoUpdated_backend_call');
    dRiverdevice = await DriverAPIGroup.driverDeviceUpdateCall.call(
      driverId: FFAppState().DriverId,
      deviceDetails: deviceplus,
      authToken: FFAppState().authtoken,
      graphurl: FFAppConstants.graphqlurl,
    );

    logFirebaseEvent('DeviceInfoUpdated_update_app_state');
    FFAppState().Isdeviceinfoupdated = true;
  }
}

Future flutterUpgradeVersion(BuildContext context) async {
  String? version;
  ApiCallResponse? apiResult9eo;

  logFirebaseEvent('FlutterUpgradeVersion_custom_action');
  version = await actions.flutterUpgradeVersion();
  if (FFAppState().FlutterUpgradeVersion != version) {
    logFirebaseEvent('FlutterUpgradeVersion_backend_call');
    apiResult9eo = await DriverAPIGroup.versionNumberUpdateInDriverCall.call(
      driverId: FFAppState().DriverId,
      versionNumber: version,
      authToken: FFAppState().authtoken,
      graphurl: FFAppConstants.graphqlurl,
    );
  }
}

Future preSetImageBoolean(BuildContext context) async {
  ApiCallResponse? present;

  logFirebaseEvent('PreSetImageBoolean_backend_call');
  present = await CargoGroup.presetImageBooleanCall.call(
    graphurl: FFAppConstants.graphqlurl,
    authToken: FFAppState().authtoken,
    driverId: FFAppState().DriverId,
  );

  if (CargoGroup.presetImageBooleanCall.imageBool(
    (present.jsonBody ?? ''),
  )!) {
    logFirebaseEvent('PreSetImageBoolean_alert_dialog');
    await showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          elevation: 0,
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          alignment: AlignmentDirectional(0.0, 0.0)
              .resolve(Directionality.of(context)),
          child: WebViewAware(
            child: RewardWidget(
              id: CargoGroup.presetImageBooleanCall.id(
                (present?.jsonBody ?? ''),
              ),
            ),
          ),
        );
      },
    );
  }
}
