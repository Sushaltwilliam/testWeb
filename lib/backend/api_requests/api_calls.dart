import 'dart:convert';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Auth Group Code

class AuthGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static SendOtpCall sendOtpCall = SendOtpCall();
  static UserRegistrationCall userRegistrationCall = UserRegistrationCall();
  static UserLocationUpdateCall userLocationUpdateCall =
      UserLocationUpdateCall();
  static ConfirmOtpCall confirmOtpCall = ConfirmOtpCall();
  static DriverRegistrationCall driverRegistrationCall =
      DriverRegistrationCall();
}

class SendOtpCall {
  Future<ApiCallResponse> call({
    String? smsCode = '',
    String? phoneNumber = '',
    String? type = '',
    String? graphurl = '',
  }) async {
    final baseUrl = AuthGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "phone_number": "${phoneNumber}",
  "sms_code": "${smsCode}",
  "type_users": "${type}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Send Otp',
      apiUrl: '${baseUrl}${graphurl}/api/rest/send_otp',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sendOtp.result.status''',
      ));
  String? otp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sendOtp.result.otp''',
      ));
  String? otpNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sendOtp.result.otp.otp_number''',
      ));
}

class UserRegistrationCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? mobileno = '',
    String? name = '',
    String? gender = '',
    String? latitude = '',
    String? longitude = '',
    String? graphurl = '',
  }) async {
    final baseUrl = AuthGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "user": "user",
  "email": "${email}",
  "mobileno": "${mobileno}",
  "name": "${name}",
  "gender": "${gender}",
  "longitude": "${longitude}",
  "latitude": "${latitude}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'User Registration',
      apiUrl: '${baseUrl}${graphurl}/api/rest/user_registration',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? accessToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_registration.result.accessToken''',
      ));
  String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_registration.result.data.email''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_registration.result.data.name''',
      ));
  int? partnerId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_registration.result.data.partner_id''',
      ));
  int? userId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_registration.result.data.user_id''',
      ));
  String? resultStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_registration.result.status''',
      ));
  String? resultMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_registration.result.message''',
      ));
  int? userMasterId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_registration.result.data.user_master_id''',
      ));
}

class UserLocationUpdateCall {
  Future<ApiCallResponse> call({
    String? latitude = '',
    String? longitude = '',
    String? authToken = '',
    int? userId,
    String? graphurl = '',
  }) async {
    final baseUrl = AuthGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "longitude": "${longitude}",
  "latitude": "${latitude}",
  "_user_id": ${userId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'User Location Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/user_location_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ConfirmOtpCall {
  Future<ApiCallResponse> call({
    String? phoneNumber = '',
    String? otp = '',
    String? type = '',
    String? graphurl = '',
  }) async {
    final baseUrl = AuthGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "phone_number": "${phoneNumber}",
  "otp": "${otp}",
  "type_users": "${type}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Confirm Otp',
      apiUrl: '${baseUrl}${graphurl}/api/rest/otplogin',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Otplogin.result.status''',
      ));
  String? accessToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Otplogin.result.accessToken''',
      ));
  String? userType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Otplogin.result.type_users''',
      ));
  String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Otplogin.result.data.email''',
      ));
  int? partnerId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.Otplogin.result.data.partner_id''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Otplogin.result.data.name''',
      ));
  int? userId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.Otplogin.result.data.id''',
      ));
  String? mobileNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Otplogin.result.data.phone_number''',
      ));
  int? driverId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.Otplogin.result.data.driver_id''',
      ));
  int? userMasterId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.Otplogin.result.data.user_id''',
      ));
  String? state(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Otplogin.result.data.state''',
      ));
}

class DriverRegistrationCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? mobileno = '',
    String? name = '',
    int? city,
    String? latitude = '',
    String? longitude = '',
    String? aadharnumber = '',
    String? pannumber = '',
    String? referralCode = '',
    String? graphurl = '',
  }) async {
    final baseUrl = AuthGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "email": "${email}",
  "mobileno": "${mobileno}",
  "name": "${name}",
  "user": "driver",
  "city": ${city},
  "longitude": "${longitude}",
  "latitude": "${latitude}",
  "aadhar": "${aadharnumber}",
  "pan": "${pannumber}",
  "referral_code": "${referralCode}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Registration',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_registration',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic authToken(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.accessToken''',
      );
  dynamic email(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.email''',
      );
  dynamic partnerId(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.partner_id''',
      );
  dynamic userId(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.user_id''',
      );
  dynamic name(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.name''',
      );
  String? success(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.driver_registration.result.status''',
      ));
  dynamic driverId(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.driver_id''',
      );
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.driver_registration.result.message''',
      ));
}

/// End Auth Group Code

/// Start Dropdown Apis Group Code

class DropdownApisGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static CityDropDownCall cityDropDownCall = CityDropDownCall();
  static VehicleTypeDropdownCall vehicleTypeDropdownCall =
      VehicleTypeDropdownCall();
  static VehicleBodyTypeDropdownCall vehicleBodyTypeDropdownCall =
      VehicleBodyTypeDropdownCall();
  static VehicleModelDropdownCall vehicleModelDropdownCall =
      VehicleModelDropdownCall();
  static VehicleColorDropdownCall vehicleColorDropdownCall =
      VehicleColorDropdownCall();
  static VehicleTypeSearchCall vehicleTypeSearchCall = VehicleTypeSearchCall();
  static VehicleBodyTypeSearchCall vehicleBodyTypeSearchCall =
      VehicleBodyTypeSearchCall();
  static VehicleModelSearchCall vehicleModelSearchCall =
      VehicleModelSearchCall();
  static VehicleColorSearchCall vehicleColorSearchCall =
      VehicleColorSearchCall();
  static CitySearchCall citySearchCall = CitySearchCall();
  static YearSearchCall yearSearchCall = YearSearchCall();
}

class CityDropDownCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'City DropDown',
      apiUrl: '${baseUrl}${graphurl}/api/rest/res_city',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cityIdName(dynamic response) => getJsonField(
        response,
        r'''$.res_city''',
        true,
      ) as List?;
  List? cityId(dynamic response) => getJsonField(
        response,
        r'''$.res_city[:].id''',
        true,
      ) as List?;
  List? cityName(dynamic response) => getJsonField(
        response,
        r'''$.res_city[:].city_name''',
        true,
      ) as List?;
}

class VehicleTypeDropdownCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Type Dropdown',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_type_dropdown',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<int>? vehicleIds(dynamic response) => (getJsonField(
        response,
        r'''$.vehicle_type..id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? vehicleDetails(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_type''',
        true,
      ) as List?;
  List<String>? vehicleNames(dynamic response) => (getJsonField(
        response,
        r'''$.vehicle_type..name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class VehicleBodyTypeDropdownCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Body Type Dropdown',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_body_type_dropdown',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleBodyTypeDetails(dynamic response) => getJsonField(
        response,
        r'''$.body_type''',
        true,
      ) as List?;
  List? vehicleBodyTypeIds(dynamic response) => getJsonField(
        response,
        r'''$.body_type[:].id''',
        true,
      ) as List?;
  List? vehicleBodyTypeNames(dynamic response) => getJsonField(
        response,
        r'''$.body_type[:].name''',
        true,
      ) as List?;
}

class VehicleModelDropdownCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Model Dropdown',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_model_dropdown',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleModelDetails(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_model''',
        true,
      ) as List?;
  List? vehicleIds(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_model[:].id''',
        true,
      ) as List?;
  List? vehicleNames(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_model[:].name''',
        true,
      ) as List?;
}

class VehicleColorDropdownCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Color Dropdown',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_color_dropdown',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? colorDetails(dynamic response) => getJsonField(
        response,
        r'''$.colour_master''',
        true,
      ) as List?;
  List? colorIds(dynamic response) => getJsonField(
        response,
        r'''$.colour_master[:].id''',
        true,
      ) as List?;
  List? colorNames(dynamic response) => getJsonField(
        response,
        r'''$.colour_master[:].name''',
        true,
      ) as List?;
}

class VehicleTypeSearchCall {
  Future<ApiCallResponse> call({
    String? name = '',
    String? authToken = '',
    String? vehicleRideType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Type Search',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_type_search',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'name': name,
        'vehicle_ride_type': vehicleRideType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleTypeDetails(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_type''',
        true,
      ) as List?;
}

class VehicleBodyTypeSearchCall {
  Future<ApiCallResponse> call({
    String? name = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Body Type Search',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_body_search',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'name': name,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleBodyTypeDetails(dynamic response) => getJsonField(
        response,
        r'''$.body_type''',
        true,
      ) as List?;
}

class VehicleModelSearchCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? name = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Model Search',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_model_search',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'name': name,
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleModelDetails(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_model''',
        true,
      ) as List?;
}

class VehicleColorSearchCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? name = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Color Search',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_color_search',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'name': name,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleColorDetails(dynamic response) => getJsonField(
        response,
        r'''$.colour_master''',
        true,
      ) as List?;
}

class CitySearchCall {
  Future<ApiCallResponse> call({
    String? name = '',
    int? limit,
    int? offset,
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'City Search',
      apiUrl: '${baseUrl}${graphurl}/api/rest/city_search',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'name': name,
        'offset': offset,
        'limit': limit,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cityDetails(dynamic response) => getJsonField(
        response,
        r'''$.res_city''',
        true,
      ) as List?;
}

class YearSearchCall {
  Future<ApiCallResponse> call({
    String? name = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DropdownApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Year Search',
      apiUrl: '${baseUrl}${graphurl}/api/rest/year_module',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'name': name,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? years(dynamic response) => getJsonField(
        response,
        r'''$.year_module''',
        true,
      ) as List?;
}

/// End Dropdown Apis Group Code

/// Start Driver Detail Apis Group Code

class DriverDetailApisGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static VehicleFromUpdateCall vehicleFromUpdateCall = VehicleFromUpdateCall();
  static DriverDocumentsCall driverDocumentsCall = DriverDocumentsCall();
  static VehicleIdUpdateCall vehicleIdUpdateCall = VehicleIdUpdateCall();
  static CheckVehicleNumberExistCall checkVehicleNumberExistCall =
      CheckVehicleNumberExistCall();
  static DriverDocumentsViewCall driverDocumentsViewCall =
      DriverDocumentsViewCall();
  static DriverStatusCall driverStatusCall = DriverStatusCall();
  static DriverStatusUpdateCall driverStatusUpdateCall =
      DriverStatusUpdateCall();
  static PrivacyPolicyDriverCall privacyPolicyDriverCall =
      PrivacyPolicyDriverCall();
  static DriverDashboardCall driverDashboardCall = DriverDashboardCall();
  static VehicleInfoCall vehicleInfoCall = VehicleInfoCall();
  static DriverDocumentsInfoCall driverDocumentsInfoCall =
      DriverDocumentsInfoCall();
  static EditProfileDiverCall editProfileDiverCall = EditProfileDiverCall();
  static DriverRideHistoryCall driverRideHistoryCall = DriverRideHistoryCall();
  static RideCargoTypeCheckCall rideCargoTypeCheckCall =
      RideCargoTypeCheckCall();
  static DriverVehicleTypeCheckCall driverVehicleTypeCheckCall =
      DriverVehicleTypeCheckCall();
  static CargoBooleanUpdateCall cargoBooleanUpdateCall =
      CargoBooleanUpdateCall();
  static RideBooleanUpdateCall rideBooleanUpdateCall = RideBooleanUpdateCall();
}

class VehicleFromUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? vehicleType,
    int? bookingType,
    int? year,
    int? colourId,
    String? number = '',
    int? owner,
    bool? rideBoolean,
    bool? cargoBoolean,
    String? color = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "vehicle_type": ${vehicleType},
  "booking_type": ${bookingType},
  "year": ${year},
  "colour_id": ${colourId},
  "number": "${number}",
  "owner": ${owner},
  "cargo_boolean": ${cargoBoolean},
  "ride_boolean": ${rideBoolean},
  "color": "${color}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle From Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? vehicleId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.insert_vehicle_master.returning[:].id''',
      ));
}

class DriverDocumentsCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? name = '',
    String? attachment = '',
    String? cargoRideType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "name": "${name}",
  "attachment": "${attachment}",
  "cargo_ride_type": "${cargoRideType}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Documents',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_documents',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VehicleIdUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    int? vehicleId,
    bool? rideBoolean,
    bool? cargoBoolean,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "vehicle_id": ${vehicleId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Id Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_id_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CheckVehicleNumberExistCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? number = '',
    bool? cargoBoolean,
    bool? rideBoolean,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Check Vehicle Number Exist',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_number_search',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'number': number,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleList(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_master''',
        true,
      ) as List?;
}

class DriverDocumentsViewCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Documents View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_documents_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
        'vehicle_type': vehicleType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? driverLicenseAttachmentId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? vehicleNumberPlateAttachmentId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? insuranceAttachmentId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? driverProfileAttachmentId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  bool? driverLicenseAttachment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
  bool? vehicleNumberPlateAttachment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].attachment_success''',
      ));
  bool? insuranceAttachment(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].attachment_success''',
      ));
  bool? driverProfileAttachment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].attachment_success''',
      ));
  List<bool>? attachmentStatus(dynamic response) => (getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[:].attachment_success''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  int? attachmentTotalCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].total_record_count.aggregate.count''',
      ));
  int? attachmentCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].attachment_success_count.aggregate.count''',
      ));
  List? documentsList(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments''',
        true,
      ) as List?;
  dynamic driverLicenseAttachmentBackId(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      );
  dynamic driverLicenseAttachmentBack(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].attachment_success''',
      );
  dynamic rcBookFrontAttachmentId(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      );
  dynamic rcBookBackAttachmentId(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      );
  dynamic rcBookFrontAttachment(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].attachment_success''',
      );
  dynamic rcBookBackAttachment(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].attachment_success''',
      );
}

class DriverStatusCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'DriverStatus',
      apiUrl: '${baseUrl}${graphurl}/api/rest/daily_driver_status',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic dailyStatus(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].daily_status''',
      );
  String? driverStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].state''',
      ));
}

class DriverStatusUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? dailyStatus = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "daily_status": "${dailyStatus}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Status Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_status_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PrivacyPolicyDriverCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'PrivacyPolicyDriver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_privacy_get',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? driverPolicy(dynamic response) => getJsonField(
        response,
        r'''$.privacy_policy''',
        true,
      ) as List?;
}

class DriverDashboardCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Dashboard',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_dashboard',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? dailyStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].daily_status''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].name''',
      ));
  int? rideIncome(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].ride_income''',
      ));
  int? rideCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master_aggregate.aggregate.rides''',
      ));
  String? approveStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].state''',
      ));
  bool? prime(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].prime''',
      ));
  String? cargoApproveStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].cargo_state''',
      ));
  String? cargoStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].daily_cargo_status''',
      ));
  bool? isOutstation(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].is_outstation''',
      ));
}

class VehicleInfoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    bool? cargoBoolean,
    bool? rideBoolean,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Info',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_info',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
        'ride_boolean': rideBoolean,
        'cargo_boolean': cargoBoolean,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? year(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_master[0].year''',
      ));
  String? color(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vehicle_master[0].colour_master.name''',
      ));
  String? model(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vehicle_master[0].vehicle_model.name''',
      ));
  String? numberPlate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vehicle_master[0].number''',
      ));
  String? vehicleType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vehicle_master[0].vehicle_type.name''',
      ));
  dynamic colorneed(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_master[:].bookingTypeByBookingType.color_need''',
      );
  String? categoryName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vehicle_master[:].vehicle_category.category_name''',
      ));
}

class DriverDocumentsInfoCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? vehicleType = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Documents Info',
      apiUrl: '${baseUrl}/driver_documents_info',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
        'vehicle_type': vehicleType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? driverLicence(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? numberPlate(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? insurance(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? profilePhoto(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? driverLicenseStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].select_option''',
      ));
  String? numberPlateStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].select_option''',
      ));
  String? insuranceStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].select_option''',
      ));
  String? profilePhotoStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].select_option''',
      ));
  bool? driverLicenceSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
  bool? numberPlateSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].attachment_success''',
      ));
  bool? insuranceSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].attachment_success''',
      ));
  bool? profilePhotoSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].attachment_success''',
      ));
  dynamic driverLicenceBack(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      );
  String? driverLicenseBackStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].select_option''',
      ));
  dynamic driverLicenceBackSuccess(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].attachment_success''',
      );
  dynamic rCBookFront(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      );
  String? rCBookFrontStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].select_option''',
      ));
  dynamic rCBookFrontSuccess(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].attachment_success''',
      );
  dynamic rCBookBack(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      );
  String? rCBookBackStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].select_option''',
      ));
  dynamic rCBookBackSuccess(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].attachment_success''',
      );
}

class EditProfileDiverCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? name = '',
    String? gender = '',
    int? id,
    String? phone = '',
    String? email = '',
    String? aadharNo = '',
    String? panNo = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "name": "${name}",
  "gender": "${gender}",
  "id": ${id},
  "phone": "${phone}",
  "email": "${email}",
  "aadhar_no": "${aadharNo}",
  "pan_no": "${panNo}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Edit Profile Diver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_details_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverRideHistoryCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Ride History',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_ride_history',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master''',
        true,
      ) as List?;
}

class RideCargoTypeCheckCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Ride Cargo Type Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/ride_cargo_type_check',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic driverName(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].name''',
      );
  dynamic cargo(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].cargo_boolean''',
      );
  dynamic ride(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].ride_boolean''',
      );
  dynamic driverId(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].id''',
      );
}

class DriverVehicleTypeCheckCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver vehicle Type Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/ride_cargo_type_check',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic isCargo(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].cargo_boolean''',
      );
  dynamic isRide(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].ride_boolean''',
      );
}

class CargoBooleanUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "cargo_boolean": true
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Boolean Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_cargo_boolean_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RideBooleanUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDetailApisGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "ride_boolean": true
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Ride Boolean Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_ride_boolean_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Driver Detail Apis Group Code

/// Start Common Api Group Code

class CommonApiGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static FAQListCall fAQListCall = FAQListCall();
  static PrivacyPolicyCall privacyPolicyCall = PrivacyPolicyCall();
  static EditProfileCall editProfileCall = EditProfileCall();
  static FAQViewCall fAQViewCall = FAQViewCall();
  static TermConditionCall termConditionCall = TermConditionCall();
  static ProfileUpdateCall profileUpdateCall = ProfileUpdateCall();
  static DropHistoryCall dropHistoryCall = DropHistoryCall();
  static OneSignalPostCall oneSignalPostCall = OneSignalPostCall();
  static OneSignalDeleteCall oneSignalDeleteCall = OneSignalDeleteCall();
}

class FAQListCall {
  Future<ApiCallResponse> call({
    bool? isDriver,
    bool? isUser,
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'FAQ List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/faq_category_get',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'is_driver': isDriver,
        'is_user': isUser,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? faqList(dynamic response) => getJsonField(
        response,
        r'''$.faq_categories''',
        true,
      ) as List?;
}

class PrivacyPolicyCall {
  Future<ApiCallResponse> call({
    bool? isDriver,
    bool? isUser,
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'PrivacyPolicy',
      apiUrl: '${baseUrl}${graphurl}/api/rest/privacy_get',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'is_driver': isDriver,
        'is_user': isUser,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? userPolicy(dynamic response) => getJsonField(
        response,
        r'''$.privacy_policy''',
        true,
      ) as List?;
}

class EditProfileCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? name = '',
    String? gender = '',
    int? id,
    String? email = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "name": "${name}",
  "gender": "${gender}",
  "id": ${id},
  "email": "${email}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Edit Profile',
      apiUrl: '${baseUrl}${graphurl}/api/rest/user_profile_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FAQViewCall {
  Future<ApiCallResponse> call({
    int? categoryId,
    bool? isUser,
    bool? isDriver,
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'FAQ view',
      apiUrl: '${baseUrl}${graphurl}/api/rest/faq_view',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        '_category_id': categoryId,
        'is_user': isUser,
        'is_driver': isDriver,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? categoryListView(dynamic response) => getJsonField(
        response,
        r'''$.faq_entry''',
        true,
      ) as List?;
}

class TermConditionCall {
  Future<ApiCallResponse> call({
    bool? isUser,
    bool? isDriver,
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Term Condition',
      apiUrl: '${baseUrl}${graphurl}/api/rest/terms_conditions_get',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? termsContent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.terms_conditions[:].terms_conditions''',
      ));
}

class ProfileUpdateCall {
  Future<ApiCallResponse> call({
    String? image = '',
    String? userType = '',
    int? id,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "user_type": "${userType}",
  "image": "${image}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Profile Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/profile_photo_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DropHistoryCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? customerId,
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Drop History',
      apiUrl: '${baseUrl}${graphurl}/api/rest/drop_location_history',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'customer_id': customerId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
      ));
  List? historyList(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master''',
        true,
      ) as List?;
  List? dropLngLat(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].picking_transits''',
        true,
      ) as List?;
}

class OneSignalPostCall {
  Future<ApiCallResponse> call({
    int? userId,
    String? key = '',
    String? signalType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "user_id": ${userId},
  "signal_type": "${signalType}",
  "key": "${key}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'One Signal Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/one_signal_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OneSignalDeleteCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CommonApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "_id": "${id}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'One Signal Delete',
      apiUrl: '${baseUrl}${graphurl}/api/rest/delete_one_signal',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Common Api Group Code

/// Start Fast API Group Code

class FastAPIGroup {
  static String getBaseUrl() => 'https://location.semja.in/';
  static Map<String, String> headers = {};
  static LatLagToAddressCall latLagToAddressCall = LatLagToAddressCall();
  static AddressToLatLngCall addressToLatLngCall = AddressToLatLngCall();
  static LocationSearchCall locationSearchCall = LocationSearchCall();
}

class LatLagToAddressCall {
  Future<ApiCallResponse> call({
    double? lat,
    double? lag,
  }) async {
    final baseUrl = FastAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Lat Lag to address',
      apiUrl: '${baseUrl}lat_to_ad',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'latitude': lat,
        'longitude': lag,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic address(dynamic response) => getJsonField(
        response,
        r'''$.full_address''',
      );
}

class AddressToLatLngCall {
  Future<ApiCallResponse> call({
    String? userAddress = '',
  }) async {
    final baseUrl = FastAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Address To lat Lng',
      apiUrl: '${baseUrl}ad_to_coordinates',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'user_address': userAddress,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic latitude(dynamic response) => getJsonField(
        response,
        r'''$.latitude''',
      );
  dynamic longitude(dynamic response) => getJsonField(
        response,
        r'''$.longitude''',
      );
}

class LocationSearchCall {
  Future<ApiCallResponse> call({
    String? input = '',
    double? latitude,
    double? longitude,
  }) async {
    final baseUrl = FastAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Location Search',
      apiUrl: '${baseUrl}auto_complete_from',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'query': input,
        'user_lat': latitude,
        'user_lon': longitude,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? addtressList(dynamic response) => getJsonField(
        response,
        r'''$.business_details''',
        true,
      ) as List?;
  int? status(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.status''',
      ));
}

/// End Fast API Group Code

/// Start Kafka Api Group Code

class KafkaApiGroup {
  static String getBaseUrl() => 'https://map.semja.in/';
  static Map<String, String> headers = {};
  static UpdateDriverPositionsCall updateDriverPositionsCall =
      UpdateDriverPositionsCall();
  static SearchNearByDriversCall searchNearByDriversCall =
      SearchNearByDriversCall();
  static BookRideCall bookRideCall = BookRideCall();
}

class UpdateDriverPositionsCall {
  Future<ApiCallResponse> call({
    int? id,
    String? latitude = '',
    String? longitude = '',
  }) async {
    final baseUrl = KafkaApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "data": {
    "id": ${id},
    "latitude": "${latitude}",
    "longitude": "${longitude}"
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Driver Positions',
      apiUrl: '${baseUrl}update_driver_positions',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? sentMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sent_message''',
      ));
}

class SearchNearByDriversCall {
  Future<ApiCallResponse> call({
    double? latitude,
    double? longitude,
  }) async {
    final baseUrl = KafkaApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "latitude": ${latitude},
  "longitude": ${longitude}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Search Near By Drivers',
      apiUrl: '${baseUrl}search_nearby_drivers',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BookRideCall {
  Future<ApiCallResponse> call({
    int? passengerId,
    double? destLongitude,
    double? destLatitude,
    double? pickLongitude,
    double? pickLatitude,
    int? marketFare,
    String? pickAddress = '',
    String? destAddress = '',
  }) async {
    final baseUrl = KafkaApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "pick_latitude": ${pickLatitude},
  "dest_latitude": ${destLatitude},
  "pick_longitude": ${pickLongitude},
  "dest_longitude": ${destLongitude},
  "passenger_id": ${passengerId},
  "market_fare": ${marketFare},
  "pick_address": "${pickAddress}",
  "dest_address": "${destAddress}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Book Ride',
      apiUrl: '${baseUrl}book_ride',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic bookingId(dynamic response) => getJsonField(
        response,
        r'''$.data.insert_vb_book_master.returning[:].id''',
      );
}

/// End Kafka Api Group Code

/// Start User Api Group Code

class UserApiGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static CouponListCall couponListCall = CouponListCall();
  static CouponViewCall couponViewCall = CouponViewCall();
  static NotificationReadUpdateCall notificationReadUpdateCall =
      NotificationReadUpdateCall();
  static ListAddressCall listAddressCall = ListAddressCall();
  static CreateAddressCall createAddressCall = CreateAddressCall();
  static DeleteAddressBookCall deleteAddressBookCall = DeleteAddressBookCall();
  static UserRideHistoryCall userRideHistoryCall = UserRideHistoryCall();
  static UserBooknMarkExistCall userBooknMarkExistCall =
      UserBooknMarkExistCall();
  static AddressViewCall addressViewCall = AddressViewCall();
  static EditAddressCall editAddressCall = EditAddressCall();
  static BookingInfoCall bookingInfoCall = BookingInfoCall();
  static BookmarkAddressCheckCall bookmarkAddressCheckCall =
      BookmarkAddressCheckCall();
  static NotificationUpdateCall notificationUpdateCall =
      NotificationUpdateCall();
  static CalculationMarketFairCall calculationMarketFairCall =
      CalculationMarketFairCall();
  static NegotitationViewCall negotitationViewCall = NegotitationViewCall();
  static CancelBookingCall cancelBookingCall = CancelBookingCall();
  static ListTruckVehiclesCall listTruckVehiclesCall = ListTruckVehiclesCall();
  static TruckDetailsPostCall truckDetailsPostCall = TruckDetailsPostCall();
  static PartnerPickPostCall partnerPickPostCall = PartnerPickPostCall();
}

class CouponListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? customerId,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Coupon List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/coupon_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'customer_id': customerId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? couponList(dynamic response) => getJsonField(
        response,
        r'''$.coupon_program''',
        true,
      ) as List?;
  List? vBbookmaster(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master''',
        true,
      ) as List?;
  List? cargoBooking(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking''',
        true,
      ) as List?;
  List? outStationBooking(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking''',
        true,
      ) as List?;
}

class CouponViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? couponId,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Coupon View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/coupon_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'coupon_id': couponId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? couponCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.coupon_program[:].coupon_coupons[:].code''',
      ));
  String? couponName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.coupon_program[:].name''',
      ));
}

class NotificationReadUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? readStatus = '',
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "read_status": "${readStatus}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Notification Read Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/notification_read_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ListAddressCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? userMasterId,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'List Address',
      apiUrl: '${baseUrl}${graphurl}/api/rest/user_address_mark',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'user_master_id': userMasterId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? addressList(dynamic response) => getJsonField(
        response,
        r'''$.user_bookmark''',
        true,
      ) as List?;
}

class CreateAddressCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? userName,
    String? addressName = '',
    String? lattitude = '',
    String? longitude = '',
    String? address = '',
    String? addressType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "user_name_": ${userName},
  "address_name": "${addressName}",
  "lattitude": "${lattitude}",
  "longitude": "${longitude}",
  "address": "${address}",
  "address_type": "${addressType}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Create Address',
      apiUrl: '${baseUrl}${graphurl}/api/rest/user_address_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteAddressBookCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Address Book',
      apiUrl: '${baseUrl}${graphurl}/api/rest/delete_address_book',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        '_id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UserRideHistoryCall {
  Future<ApiCallResponse> call({
    String? customerId = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'User Ride History',
      apiUrl: '${baseUrl}${graphurl}/api/rest/user_ride_history',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'customer_id': customerId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master''',
        true,
      ) as List?;
}

class UserBooknMarkExistCall {
  Future<ApiCallResponse> call({
    String? addressType = '',
    int? userMasterId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'User Bookn Mark Exist',
      apiUrl: '${baseUrl}${graphurl}/api/rest/user_bookmark_exist',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'address_type': addressType,
        'user_master_id': userMasterId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? bookmark(dynamic response) => getJsonField(
        response,
        r'''$.user_bookmark''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_bookmark[0].id''',
      ));
}

class AddressViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? addressId,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Address View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/address_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'address_id': addressId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? addressLable(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_bookmark[:].other_address_type''',
      ));
  String? addressDetail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_bookmark[:].user_street''',
      ));
  String? longtitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_bookmark[:].longitude''',
      ));
  String? lattitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_bookmark[:].lattitude''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_bookmark[:].id''',
      ));
}

class EditAddressCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? lattitude = '',
    String? longitude = '',
    String? userStreet = '',
    String? otherAddressType = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "lattitude": "${lattitude}",
  "longitude": "${longitude}",
  "user_street": "${userStreet}",
  "other_address_type": "${otherAddressType}",
  "_id": ${id}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Edit Address',
      apiUrl: '${baseUrl}${graphurl}/api/rest/edit_address_bookmark',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BookingInfoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Booking Info',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_info_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? pickupLocataion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pickup_location''',
      ));
  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
      ));
  String? bookingType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_type''',
      ));
  int? fairPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_offer''',
      ));
  String? endTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].end_time''',
      ));
  String? startTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].start_time''',
      ));
  String? bookingDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_date''',
      ));
  String? paymentStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].payment_status''',
      ));
  String? km(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].km''',
      ));
  String? paymentMode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].payment_mode''',
      ));
  int? customerPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].fair_price''',
      ));
  String? bookingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_status''',
      ));
  String? driver(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.name''',
      ));
  int? driverId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.id''',
      ));
  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.name''',
      ));
  String? driverLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.longitude''',
      ));
  String? driverLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.latitude''',
      ));
  String? customerLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_latitude''',
      ));
  String? customerLongitude(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_longitude''',
      ));
  String? vehicleTypeName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].VehicleCategory.category_name''',
      ));
  int? vehicleTypeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].VehicleCategory.id''',
      ));
  String? pickLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_latitude''',
      ));
  String? picklongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_longitude''',
      ));
  String? destlat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_latitude''',
      ));
  String? destlon(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_longitude''',
      ));
  int? fialPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].price''',
      ));
  String? bookingSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_seq''',
      ));
  int? couponAppliedPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].coupon_applied_price''',
      ));
  String? createDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].create_date''',
      ));
  dynamic scheduleTime(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].schedule_time''',
      );
  String? userSeqNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.user_seq''',
      ));
  String? vehicelType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_types.booking_type''',
      ));
  String? driverSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.driver_seq''',
      ));
  String? overallRating(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].overall_rating''',
      ));
  int? vehicleId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_types.id''',
      ));
  int? minBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].min_bid_amount''',
      ));
  int? basePrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].base_price''',
      ));
  int? maxBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].max_bid_amount''',
      ));
  int? cancelAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].cancel_amount''',
      ));
  String? rideType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].ride_type''',
      ));
}

class BookmarkAddressCheckCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? address = '',
    int? userMasterId,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Bookmark Address Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/bookmark_address_check',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'user_master_id': userMasterId,
        'address': address,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? addressList(dynamic response) => getJsonField(
        response,
        r'''$.user_bookmark''',
        true,
      ) as List?;
  dynamic bookmarkName(dynamic response) => getJsonField(
        response,
        r'''$.user_bookmark[0].other_address_type''',
      );
}

class NotificationUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? customerId,
    bool? general,
    bool? sound,
    bool? vibrate,
    bool? specialOfffer,
    bool? promoDiscount,
    bool? payments,
    bool? cashback,
    bool? appUpdates,
    bool? newService,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"customer_id":${customerId},
"general":${general},
"sound":${sound},
"vibrate":${vibrate},
"special_offfer":${specialOfffer},
"promo_discount":${promoDiscount},
"payments":${payments},
"cashback":${cashback},
"app_updates":${appUpdates},
"new_service":${newService}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Notification Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/notification_master_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CalculationMarketFairCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    double? dropLatitude,
    double? dropLongitude,
    double? pickLatitude,
    double? pickLongitude,
    String? specialBook = '',
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Calculation Market Fair',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cal_market_fair',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'drop_latitude': dropLatitude,
        'drop_longitude': dropLongitude,
        'pick_latitude': pickLatitude,
        'pick_longitude': pickLongitude,
        'special_book': specialBook,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? fairMarketList(dynamic response) => getJsonField(
        response,
        r'''$.base_fair.result.market_fair.data''',
        true,
      ) as List?;
  int? duration(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.base_fair.result.market_fair.duration''',
      ));
  String? noRouteFound(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.base_fair.result.market_fair''',
      ));
  String? vehiclename(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.base_fair.result.market_fair.data[0].vehicle_type''',
      ));
}

class NegotitationViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Negotitation View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/negotitation_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer  ${authToken}',
      },
      params: {
        '_id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? amount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].amount''',
      ));
  String? vehicleType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_driver_master.vehicle_master.vehicle_type.name''',
      ));
  String? vehicleNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_driver_master.vehicle_master.vehicle_number''',
      ));
  int? rating(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_driver_master.driver_rating_lines_aggregate.aggregate.avg.rating_drivers''',
      ));
  String? fromAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_book_master.pickup_location''',
      ));
  String? toAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_book_master.drop_location''',
      ));
  int? driverId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_driver_master.id''',
      ));
  int? vehicleMasterId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_driver_master.vehicle_master.id''',
      ));
  dynamic driverName(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_driver_master.name''',
      );
}

class CancelBookingCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    int? cancelledReason,
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cancel Booking',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cancel_booking',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
        'cancelled_reason': cancelledReason,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ListTruckVehiclesCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? search = '',
    String? graphurl = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'List Truck Vehicles',
      apiUrl: '${baseUrl}${graphurl}/api/rest/list_cargo_vehicles',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'search': search,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? listVehicles(dynamic response) => getJsonField(
        response,
        r'''$.booking_type''',
        true,
      ) as List?;
}

class TruckDetailsPostCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
    String? authToken = '',
    String? additionalDetails = '',
    int? bodyTypeId,
    String? dropLatitude = '',
    String? dropLocation = '',
    String? dropLongitude = '',
    String? expectedPrice = '',
    String? loadType = '',
    String? loadWeight = '',
    String? loadingDate = '',
    String? pickupLatitude = '',
    String? pickupLocation = '',
    String? pickupLongitude = '',
    String? unloadingDate = '',
    int? userMasterId,
    int? vehicleTypeId,
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "additional_details": "${escapeStringForJson(additionalDetails)}",
  "body_type_id": ${bodyTypeId},
  "drop_latitude": "${escapeStringForJson(dropLatitude)}",
  "drop_location": "${escapeStringForJson(dropLocation)}",
  "drop_longitude": "${escapeStringForJson(dropLongitude)}",
  "expected_price": "${escapeStringForJson(expectedPrice)}",
  "load_type": "${escapeStringForJson(loadType)}",
  "load_weight": "${escapeStringForJson(loadWeight)}",
  "loading_date": "${escapeStringForJson(loadingDate)}",
  "pickup_latitude": "${escapeStringForJson(pickupLatitude)}",
  "pickup_location": "${escapeStringForJson(pickupLocation)}",
  "pickup_longitude": "${escapeStringForJson(pickupLongitude)}",
  "unloading_date": "${escapeStringForJson(unloadingDate)}",
  "user_master_id": ${userMasterId},
  "vehicle_type_id": ${vehicleTypeId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Truck details Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/truck_quotation_insert',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PartnerPickPostCall {
  Future<ApiCallResponse> call({
    String? currentLocation = '',
    String? currentLatitude = '',
    String? currentLongitude = '',
    String? nextLoadingLocation = '',
    String? nextLoadingLatitude = '',
    String? nextLoadingLongitude = '',
    String? nextLoadingTime = '',
    String? loadType = '',
    String? nextUnloadingLatitude = '',
    String? nextUnloadingLocation = '',
    String? nextUnloadingLongitude = '',
    String? nextUnloadingTime = '',
    int? driverId,
    String? graphurl = '',
    String? authToken = '',
  }) async {
    final baseUrl = UserApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "current_location": "${escapeStringForJson(currentLocation)}",
  "current_latitude": "${escapeStringForJson(currentLatitude)}",
  "current_longitude": "${escapeStringForJson(currentLongitude)}",
  "next_loading_location": "${escapeStringForJson(nextLoadingLocation)}",
  "next_loading_latitude": "${escapeStringForJson(nextLoadingLatitude)}",
  "next_loading_longitude": "${escapeStringForJson(nextLoadingLongitude)}",
  "next_loading_time": "${escapeStringForJson(nextLoadingTime)}",
  "load_type": "${escapeStringForJson(loadType)}",
  "next_unloading_latitude": "${escapeStringForJson(nextUnloadingLatitude)}",
  "next_unloading_location": "${escapeStringForJson(nextUnloadingLocation)}",
  "next_unloading_longitude": "${escapeStringForJson(nextUnloadingLongitude)}",
  "next_unloading_time": "${escapeStringForJson(nextUnloadingTime)}",
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Partner Pick Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_looking_insert',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End User Api Group Code

/// Start Driver API Group Code

class DriverAPIGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static UpdateDriverRequestStatusCall updateDriverRequestStatusCall =
      UpdateDriverRequestStatusCall();
  static BettingAmountUpdateCall bettingAmountUpdateCall =
      BettingAmountUpdateCall();
  static DriverBookingTranscationCall driverBookingTranscationCall =
      DriverBookingTranscationCall();
  static BookingOtherBidsCall bookingOtherBidsCall = BookingOtherBidsCall();
  static ChatPostCall chatPostCall = ChatPostCall();
  static DriverConfirmBookingListCall driverConfirmBookingListCall =
      DriverConfirmBookingListCall();
  static BookingPendingListCall bookingPendingListCall =
      BookingPendingListCall();
  static TermsConditionsViewCall termsConditionsViewCall =
      TermsConditionsViewCall();
  static TermsCondtionsCategoriesListCall termsCondtionsCategoriesListCall =
      TermsCondtionsCategoriesListCall();
  static DriverInfoNewCall driverInfoNewCall = DriverInfoNewCall();
  static ChooseVehicleTypeCall chooseVehicleTypeCall = ChooseVehicleTypeCall();
  static SearchVehicleModalCall searchVehicleModalCall =
      SearchVehicleModalCall();
  static OneSignalDriverPostCall oneSignalDriverPostCall =
      OneSignalDriverPostCall();
  static WalletTransactionGetCall walletTransactionGetCall =
      WalletTransactionGetCall();
  static DriverBookingLocationUpdateCall driverBookingLocationUpdateCall =
      DriverBookingLocationUpdateCall();
  static GetChatChannelIdCall getChatChannelIdCall = GetChatChannelIdCall();
  static CargoGetChatChannelCall cargoGetChatChannelCall =
      CargoGetChatChannelCall();
  static BookingViewCall bookingViewCall = BookingViewCall();
  static BookingReachedLocationUpdateCall bookingReachedLocationUpdateCall =
      BookingReachedLocationUpdateCall();
  static BookingOTPConfirmCall bookingOTPConfirmCall = BookingOTPConfirmCall();
  static CreditwalletUpdateCall creditwalletUpdateCall =
      CreditwalletUpdateCall();
  static DriverReferralNumberCall driverReferralNumberCall =
      DriverReferralNumberCall();
  static VehiclePostCall vehiclePostCall = VehiclePostCall();
  static BookingConfirmViewCall bookingConfirmViewCall =
      BookingConfirmViewCall();
  static BookingCompleteUpdateCall bookingCompleteUpdateCall =
      BookingCompleteUpdateCall();
  static BookingPaymentPaidChangeCall bookingPaymentPaidChangeCall =
      BookingPaymentPaidChangeCall();
  static GetVehicleTypeCall getVehicleTypeCall = GetVehicleTypeCall();
  static DriverPostCall driverPostCall = DriverPostCall();
  static DriverLicenseNumberUpdateCall driverLicenseNumberUpdateCall =
      DriverLicenseNumberUpdateCall();
  static ValidReferralCodeCall validReferralCodeCall = ValidReferralCodeCall();
  static ShareLinkCall shareLinkCall = ShareLinkCall();
  static DriverStateCheckCall driverStateCheckCall = DriverStateCheckCall();
  static DriverDocumentsViewsCall driverDocumentsViewsCall =
      DriverDocumentsViewsCall();
  static DriverDocumentsInfosCall driverDocumentsInfosCall =
      DriverDocumentsInfosCall();
  static RideHistoryCall rideHistoryCall = RideHistoryCall();
  static HistoryViewCall historyViewCall = HistoryViewCall();
  static CancelRideCall cancelRideCall = CancelRideCall();
  static CancelBookingDriverCall cancelBookingDriverCall =
      CancelBookingDriverCall();
  static DriverInsuranceNumberUpdateCall driverInsuranceNumberUpdateCall =
      DriverInsuranceNumberUpdateCall();
  static ProfilePhotoUpdateCall profilePhotoUpdateCall =
      ProfilePhotoUpdateCall();
  static QuickChatCall quickChatCall = QuickChatCall();
  static DriverMasterBaseCall driverMasterBaseCall = DriverMasterBaseCall();
  static RideHistoryViewCall rideHistoryViewCall = RideHistoryViewCall();
  static CargoDriverRideListCall cargoDriverRideListCall =
      CargoDriverRideListCall();
  static DriverNotificationAlertCall driverNotificationAlertCall =
      DriverNotificationAlertCall();
  static CargoVehicleIdUpdateCall cargoVehicleIdUpdateCall =
      CargoVehicleIdUpdateCall();
  static BookingBidsTransCall bookingBidsTransCall = BookingBidsTransCall();
  static BookingPaymentStatusPendingCall bookingPaymentStatusPendingCall =
      BookingPaymentStatusPendingCall();
  static VehicleInfoUpdateCall vehicleInfoUpdateCall = VehicleInfoUpdateCall();
  static CargoVehicleTypeCall cargoVehicleTypeCall = CargoVehicleTypeCall();
  static CargoVehicleCategoryCall cargoVehicleCategoryCall =
      CargoVehicleCategoryCall();
  static ListRideVehiclesCall listRideVehiclesCall = ListRideVehiclesCall();
  static ListCargoVehiclesCall listCargoVehiclesCall = ListCargoVehiclesCall();
  static VehicleInfoWithIdCall vehicleInfoWithIdCall = VehicleInfoWithIdCall();
  static BookingInvoiceURLCall bookingInvoiceURLCall = BookingInvoiceURLCall();
  static UnlinkTrasactionIdCall unlinkTrasactionIdCall =
      UnlinkTrasactionIdCall();
  static TokenListCall tokenListCall = TokenListCall();
  static ReasonForCompleteCall reasonForCompleteCall = ReasonForCompleteCall();
  static CheckDestinationCall checkDestinationCall = CheckDestinationCall();
  static UpdateDistanceReasonCall updateDistanceReasonCall =
      UpdateDistanceReasonCall();
  static OfferImageListCall offerImageListCall = OfferImageListCall();
  static ContactDetailsCall contactDetailsCall = ContactDetailsCall();
  static InvoiceEmailCall invoiceEmailCall = InvoiceEmailCall();
  static DriverLicenseExpireDateCall driverLicenseExpireDateCall =
      DriverLicenseExpireDateCall();
  static DriverRideDailyEarningCall driverRideDailyEarningCall =
      DriverRideDailyEarningCall();
  static DriverCargoDailyEarningCall driverCargoDailyEarningCall =
      DriverCargoDailyEarningCall();
  static CheckWalletStatusCall checkWalletStatusCall = CheckWalletStatusCall();
  static DriverReferalCountCall driverReferalCountCall =
      DriverReferalCountCall();
  static DriverUpdateHelperCall driverUpdateHelperCall =
      DriverUpdateHelperCall();
  static UpdateEmailCall updateEmailCall = UpdateEmailCall();
  static DriverUpdateOutstationAndHelperCall
      driverUpdateOutstationAndHelperCall =
      DriverUpdateOutstationAndHelperCall();
  static DriverRideVehicleInfoCall driverRideVehicleInfoCall =
      DriverRideVehicleInfoCall();
  static DriverCargoVehicleInfoCall driverCargoVehicleInfoCall =
      DriverCargoVehicleInfoCall();
  static DriverUpdateOutstationCall driverUpdateOutstationCall =
      DriverUpdateOutstationCall();
  static VideoViewCall videoViewCall = VideoViewCall();
  static VideoListCall videoListCall = VideoListCall();
  static IrAttachmentDeleteCall irAttachmentDeleteCall =
      IrAttachmentDeleteCall();
  static IrAttachmentPostCall irAttachmentPostCall = IrAttachmentPostCall();
  static CargoImageCreationCall cargoImageCreationCall =
      CargoImageCreationCall();
  static DriverPanImageUpdateCall driverPanImageUpdateCall =
      DriverPanImageUpdateCall();
  static AadharImageDriverUpdateCall aadharImageDriverUpdateCall =
      AadharImageDriverUpdateCall();
  static AadharImageOwnerUpdateCall aadharImageOwnerUpdateCall =
      AadharImageOwnerUpdateCall();
  static DriverDocumentIsuploadUpdateCall driverDocumentIsuploadUpdateCall =
      DriverDocumentIsuploadUpdateCall();
  static VehicleTypeGetThroughVehicleCategoryCall
      vehicleTypeGetThroughVehicleCategoryCall =
      VehicleTypeGetThroughVehicleCategoryCall();
  static DriverAttachmentCheckListCall driverAttachmentCheckListCall =
      DriverAttachmentCheckListCall();
  static CheckDiverRegistrationStatusCall checkDiverRegistrationStatusCall =
      CheckDiverRegistrationStatusCall();
  static UpdateDriverRegistrationStatusCall updateDriverRegistrationStatusCall =
      UpdateDriverRegistrationStatusCall();
  static CheckDestinationCargoCall checkDestinationCargoCall =
      CheckDestinationCargoCall();
  static UpdatePredestReasonCargoCall updatePredestReasonCargoCall =
      UpdatePredestReasonCargoCall();
  static DriverTrackValueUpdateCall driverTrackValueUpdateCall =
      DriverTrackValueUpdateCall();
  static PhoneNumberGetCall phoneNumberGetCall = PhoneNumberGetCall();
  static GetTrackDurationCall getTrackDurationCall = GetTrackDurationCall();
  static DriverDeviceUpdateCall driverDeviceUpdateCall =
      DriverDeviceUpdateCall();
  static VersionNumberUpdateInDriverCall versionNumberUpdateInDriverCall =
      VersionNumberUpdateInDriverCall();
  static WalletRequestDataCall walletRequestDataCall = WalletRequestDataCall();
  static DariverGpayNumberCall dariverGpayNumberCall = DariverGpayNumberCall();
  static InsertOtpIssuesCall insertOtpIssuesCall = InsertOtpIssuesCall();
  static DriverGpayDetailsCall driverGpayDetailsCall = DriverGpayDetailsCall();
}

class UpdateDriverRequestStatusCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? requestStatus = '',
    double? amount,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "request_status": "${requestStatus}",
  "amount": ${amount}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Driver Request Status',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_driver_request_status',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BettingAmountUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    double? amount,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "amount": ${amount}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Betting Amount Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_betting_amount_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverBookingTranscationCall {
  Future<ApiCallResponse> call({
    int? bookingid,
    int? driverid,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Booking transcation',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_booking_transcation',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driverid': driverid,
        'bookingid': bookingid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.name''',
      ));
  String? pickupLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pickup_location''',
      ));
  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
      ));
  String? bookingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_status''',
      ));
  int? customerPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_offer''',
      ));
  int? driverTransId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_transactions[:].id''',
      ));
  int? driverAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_transactions[:].amount''',
      ));
  int? fairPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].fair_price''',
      ));
  String? km(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].km''',
      ));
  int? customerId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.id''',
      ));
  String? bookingType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_type''',
      ));
  String? paymentMode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].payment_mode''',
      ));
  String? customerSeqNumber(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.user_seq''',
      ));
  String? destLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_latitude''',
      ));
  String? destLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_longitude''',
      ));
  String? pickLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_longitude''',
      ));
  String? pickLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_latitude''',
      ));
  int? basePrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].base_price''',
      ));
  int? minBidPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].min_bid_amount''',
      ));
  int? pickUpDistance(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_transactions[:].km''',
      ));
  double? pickUpETA(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_transactions[:].eta''',
      ));
  int? maxBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].max_bid_amount''',
      ));
}

class BookingOtherBidsCall {
  Future<ApiCallResponse> call({
    int? driverId,
    int? bookingId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Booking Other Bids',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_other_bids',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driverId': driverId,
        'bookingId': bookingId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? otherBids(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_transaction''',
        true,
      ) as List?;
}

class ChatPostCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? mailChannelId,
    int? partnerId,
    String? body = '',
    String? emailFrom = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "mail_channel_id": ${mailChannelId},
  "partner_id": ${partnerId},
  "body": "${body}",
  "email_from": "${emailFrom}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Chat Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/chat_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverConfirmBookingListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Confirm Booking List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_confirm_booking_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? from(dynamic response) => (getJsonField(
        response,
        r'''$.vb_book_master[:].pickup_location''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? to(dynamic response) => (getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? fair(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].fair_price''',
        true,
      ) as List?;
  List? km(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].km''',
        true,
      ) as List?;
  List<int>? customerPrice(dynamic response) => (getJsonField(
        response,
        r'''$.vb_book_master[:].customer_offer''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? bookingDate(dynamic response) => (getJsonField(
        response,
        r'''$.vb_book_master[:].booking_date''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master_aggregate.aggregate.count''',
      ));
  List? id(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].id''',
        true,
      ) as List?;
}

class BookingPendingListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? customerid,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Booking Pending List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_pending_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'customerid': customerid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic count(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master_aggregate.aggregate.count''',
      );
  List? pendingList(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master''',
        true,
      ) as List?;
  List? id(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].id''',
        true,
      ) as List?;
}

class TermsConditionsViewCall {
  Future<ApiCallResponse> call({
    bool? isDriver,
    bool? isUser,
    int? categoryId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Terms Conditions View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/terms_conditions_get',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        '_is_driver': isDriver,
        '_is_user': isUser,
        '_category_id': categoryId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic title(dynamic response) => getJsonField(
        response,
        r'''$.terms_conditions[:].terms_conditions_category.Title''',
      );
  dynamic define(dynamic response) => getJsonField(
        response,
        r'''$.terms_conditions[:].term_condition''',
      );
}

class TermsCondtionsCategoriesListCall {
  Future<ApiCallResponse> call({
    bool? isDriver,
    bool? isUser,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Terms Condtions Categories List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/terms_condtions_categories',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        '_is_driver': isDriver,
        '_is_user': isUser,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? driverCat(dynamic response) => getJsonField(
        response,
        r'''$.terms_conditions_categories''',
        true,
      ) as List?;
}

class DriverInfoNewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Info New',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_info',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? driverName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].name''',
      ));
  String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].email''',
      ));
  String? mobile(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].mobile''',
      ));
  dynamic city(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].street_1''',
      );
  String? cityName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].resCityByResCity.city_name''',
      ));
  String? companyName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].company_name''',
      ));
  String? semjaCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_seq''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].gender''',
      ));
  bool? emailCheck(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].email_added''',
      ));
}

class ChooseVehicleTypeCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? vehicleRideType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Choose Vehicle Type',
      apiUrl: '${baseUrl}${graphurl}/api/rest/choose_vehicle_type',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_ride_type': vehicleRideType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? bookingType(dynamic response) => getJsonField(
        response,
        r'''$.booking_type''',
        true,
      ) as List?;
}

class SearchVehicleModalCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingType,
    String? name = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Search Vehicle Modal',
      apiUrl: '${baseUrl}${graphurl}/api/rest/search_vehicle_type',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'name': name,
        'booking_type': bookingType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? modelType(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_type''',
        true,
      ) as List?;
}

class OneSignalDriverPostCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? key = '',
    String? signalType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "user_mode": "driver",
  "driver_id": ${driverId},
  "key": "${key}",
  "signal_type": "${signalType}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'One Signal Driver Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/one_signal_driver_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? oneSignalUserId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.onesignal_driverpost.result.returning[:].id''',
      ));
}

class WalletTransactionGetCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Wallet Transaction Get',
      apiUrl: '${baseUrl}${graphurl}/api/rest/wallet_transaction_get',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  double? availableBalance(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.wallet_wallet[:].Available_Balance''',
      ));
  int? walletId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.wallet_wallet[:].id''',
      ));
  List? history(dynamic response) => getJsonField(
        response,
        r'''$.wallet_wallet[:].wallet_transaction_lines''',
        true,
      ) as List?;
  int? minimumbalance(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.wallet_wallet[:].minimum_balance''',
      ));
  double? totalDebit(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.wallet_wallet[:].total_debit''',
      ));
}

class DriverBookingLocationUpdateCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? latitude = '',
    String? longitude = '',
    String? authToken = '',
    double? rotation,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "latitude": "${latitude}",
  "longitude": "${longitude}",
    "rotation": ${rotation}

}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Booking Location Update ',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_track',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetChatChannelIdCall {
  Future<ApiCallResponse> call({
    int? bookingid,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Chat Channel Id',
      apiUrl: '${baseUrl}${graphurl}/api/rest/view_chat',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'booking_id': bookingid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic channelId(dynamic response) => getJsonField(
        response,
        r'''$.mail_channel[:].channel_id''',
      );
}

class CargoGetChatChannelCall {
  Future<ApiCallResponse> call({
    int? cargoBookingId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Get Chat Channel',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_channel_get',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? channelId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.mail_channel[:].channel_id''',
      ));
}

class BookingViewCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Booking View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_info_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? pickUpLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pickup_location''',
      ));
  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
      ));
  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.name''',
      ));
  String? customerSeqNumber(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.user_seq''',
      ));
  int? fairPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_offer''',
      ));
  String? km(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].km''',
      ));
  int? customerPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].fair_price''',
      ));
  String? bookingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_status''',
      ));
  int? driverId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.id''',
      ));
  String? driverName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.name''',
      ));
  String? pickupLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_latitude''',
      ));
  String? pickupLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_longitude''',
      ));
  String? dropLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_latitude''',
      ));
  String? dropLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_longitude''',
      ));
  String? bookingSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_seq''',
      ));
  String? beforeDestReasonName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pre_destination_reason.name''',
      ));
  int? beforeDestReasonId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].pre_destination_reason.id''',
      ));
  String? beforeDestReasonStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pre_dest_status''',
      ));
  int? cancelAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].cancel_amount''',
      ));
}

class BookingReachedLocationUpdateCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "bookingId": ${bookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Booking Reached Location Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_reached_location',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BookingOTPConfirmCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    int? otp,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId},
 "otp":${otp}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Booking OTP Confirm',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_otp',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? confirmStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authentication.result.status''',
      ));
}

class CreditwalletUpdateCall {
  Future<ApiCallResponse> call({
    double? creditPrice,
    int? walletId,
    String? authToken = '',
    String? transactionId = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "credit_price": ${creditPrice},
  "wallet_id": ${walletId},
  "transaction_id": "${transactionId}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Creditwallet Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/credit_wallet',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverReferralNumberCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Referral Number',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_referral_no',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? driverReferralList(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master''',
        true,
      ) as List?;
  String? driverReferralCode(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_seq''',
      ));
  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master_aggregate.aggregate.count''',
      ));
}

class VehiclePostCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? vehicleType,
    int? bookingType,
    int? year,
    String? number = '',
    int? owner,
    bool? rideBoolean = false,
    bool? cargoBoolean = false,
    String? color = '',
    int? bodyTypeId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "vehicle_type": ${vehicleType},
  "booking_type": ${bookingType},
  "year": ${year},
  "number": "${number}",
  "owner": ${owner},
  "cargo_boolean": ${cargoBoolean},
  "ride_boolean": ${rideBoolean},
  "color": "${color}",
  "body_type_id": ${bodyTypeId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic vehicleId(dynamic response) => getJsonField(
        response,
        r'''$.insert_vehicle_master.returning[:].id''',
      );
}

class BookingConfirmViewCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Booking Confirm View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/confirm_booking_info',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': bookingId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? userName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.name''',
      ));
  String? pickUpLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pickup_location''',
      ));
  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
      ));
  int? customerOffer(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_offer''',
      ));
  String? starttime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].start_time''',
      ));
  String? endTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].end_time''',
      ));
  int? ridePrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].fair_price''',
      ));
  double? finalPrice(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.vb_book_master[:].price''',
      ));
  String? bookingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_status''',
      ));
  int? couponPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].coupon_applied_price''',
      ));
  String? paymentStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].payment_status''',
      ));
  int? donationAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].donation_amount''',
      ));
  String? beforeDestStaus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pre_dest_status''',
      ));
  String? rideType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].ride_type''',
      ));
}

class BookingCompleteUpdateCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Booking Complete Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_complete_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BookingPaymentPaidChangeCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    String? authToken = '',
    String? paymentMode = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId},
  "payment_mode": "${paymentMode}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Booking Payment Paid Change',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_payment_paid_change',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetVehicleTypeCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Vehicle Type',
      apiUrl: '${baseUrl}${graphurl}/api/rest/get_vehicle_type',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? rideType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.vehicle_type.BookingType.booking_type''',
      ));
  int? bookingType(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.vehicle_type.BookingType.id''',
      ));
}

class DriverPostCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? mobileno = '',
    String? name = '',
    int? city,
    String? latitude = '',
    String? longitude = '',
    String? aadharnumber = '',
    String? pannumber = '',
    String? referralCode = '',
    String? gender = '',
    String? pinkyPonnu = '',
    String? registrationType = '',
    String? gstNo = '',
    String? vendor = '',
    String? ownerContact = '',
    String? ownerName = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "email": "${email}",
  "mobileno": "${mobileno}",
  "name": "${name}",
  "user": "driver",
  "city": ${city},
  "longitude": "${longitude}",
  "latitude": "${latitude}",
  "aadhar": "${aadharnumber}",
  "pan": "${pannumber}",
  "referral_code": "${referralCode}",
  "gender": "${gender}",
  "pinky_ponnu": "${pinkyPonnu}",
  "registration_type": "${registrationType}",
  "gst_no": "${gstNo}",
  "vendor": "${vendor}",
  "owner_name": "${ownerName}",
  "owner_contact": "${ownerContact}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_registration',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic authToken(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.accessToken''',
      );
  dynamic email(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.email''',
      );
  dynamic partnerId(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.partner_id''',
      );
  dynamic userId(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.user_id''',
      );
  dynamic name(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.name''',
      );
  dynamic success(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.status''',
      );
  dynamic driverId(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.data.driver_id''',
      );
  dynamic message(dynamic response) => getJsonField(
        response,
        r'''$.driver_registration.result.message''',
      );
}

class DriverLicenseNumberUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? licenseNumber = '',
    String? licenseExpiryDate = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${driverId},
  "license_number": "${licenseNumber}",
  "license_expiry_date": "${licenseExpiryDate}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver License Number Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_license_number_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ValidReferralCodeCall {
  Future<ApiCallResponse> call({
    String? referralCode = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Valid Referral Code',
      apiUrl: '${baseUrl}${graphurl}/api/rest/valid_referral_code',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'referral_code': referralCode,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master''',
        true,
      ) as List?;
}

class ShareLinkCall {
  Future<ApiCallResponse> call({
    String? type = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'ShareLink',
      apiUrl: '${baseUrl}${graphurl}/api/rest/get_share_link',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'type': type,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? link(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.share_link[:].name''',
      ));
  String? content(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.share_link[:].content''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.share_link[:].id''',
      ));
  String? tamilContent(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.share_link[:].tamil_content''',
      ));
}

class DriverStateCheckCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver State Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_state_check',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic state(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].state''',
      );
}

class DriverDocumentsViewsCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Documents Views',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_documents_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
        'vehicle_type': vehicleType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? driverLicenseAttachmentId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? vehicleNumberPlateAttachmentId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? insuranceAttachmentId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? driverProfileAttachmentId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  bool? driverLicenseAttachment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
  bool? vehicleNumberPlateAttachment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].attachment_success''',
      ));
  bool? insuranceAttachment(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].attachment_success''',
      ));
  bool? driverProfileAttachment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].attachment_success''',
      ));
  List<bool>? attachmentStatus(dynamic response) => (getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[:].attachment_success''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  int? attachmentTotalCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].total_record_count.aggregate.count''',
      ));
  int? attachmentCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].attachment_success_count.aggregate.count''',
      ));
  List? documentsList(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments''',
        true,
      ) as List?;
  int? driverLicenseAttachmentBackId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  bool? driverLicenseAttachmentBack(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].attachment_success''',
      ));
  int? rcBookFrontAttachmentId(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? rcBookBackAttachmentId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  bool? rcBookFrontAttachment(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].attachment_success''',
      ));
  bool? rcBookBackAttachment(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].attachment_success''',
      ));
  String? rCBookNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_book_number''',
      ));
  String? licenceExpiryDate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].license_expiry_date''',
      ));
  String? licenceNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].license_number''',
      ));
  String? rCBookExpiryDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_expiry_date''',
      ));
  String? insuranceExpiryDate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].insurance_expiry_date''',
      ));
  String? insuranceExpiryuDateCargo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].insurance_expiry_date_cargo''',
      ));
  dynamic rCBookNumberCargo(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_book_number_cargo''',
      );
  dynamic rCBookExpiryDateCargo(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_expiry_date_cargo''',
      );
  bool? rideSubmitted(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].ride_allow''',
      ));
  bool? cargoSubmitted(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].cargo_allow''',
      ));
  String? driverLicenseisupload(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].is_upload''',
      ));
  String? driverLicenseBackisupload(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].is_upload''',
      ));
  String? rcBookBackisupload(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].is_upload''',
      ));
  String? rcBookFrontisupload(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].is_upload''',
      ));
  String? driverProfileisupload(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].is_upload''',
      ));
  String? insuranceisuploadfront(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].is_upload''',
      ));
}

class DriverDocumentsInfosCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Documents Infos',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_documents_info',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
        'vehicle_type': vehicleType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? driverLicence(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? numberPlate(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? insurance(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  int? profilePhoto(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? driverLicenseStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].select_option''',
      ));
  String? numberPlateStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].select_option''',
      ));
  String? insuranceStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].select_option''',
      ));
  String? profilePhotoStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].select_option''',
      ));
  bool? driverLicenceSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
  bool? numberPlateSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[2].attachment_success''',
      ));
  bool? insuranceSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[3].attachment_success''',
      ));
  bool? profilePhotoSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[4].attachment_success''',
      ));
  int? driverLicenceBack(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? driverLicenseBackStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].select_option''',
      ));
  bool? driverLicenceBackSuccess(dynamic response) =>
      castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].attachment_success''',
      ));
  int? rCBookFront(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? rCBookFrontStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].select_option''',
      ));
  bool? rCBookFrontSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[5].attachment_success''',
      ));
  int? rCBookBack(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? rCBookBackStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].select_option''',
      ));
  bool? rCBookBackSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[6].attachment_success''',
      ));
  String? rCBookNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_book_number''',
      ));
  String? licenseExpiryDate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].license_expiry_date''',
      ));
  String? licenseBookNumber(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].license_number''',
      ));
  String? rCBookExpiryDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_expiry_date''',
      ));
  String? insuranceExpiryDate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].insurance_expiry_date''',
      ));
  String? insuranceExpiryDateCargo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].insurance_expiry_date_cargo''',
      ));
  dynamic rCBookNumberCargo(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_book_number_cargo''',
      );
  dynamic rCBookExpiryDateCargo(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_expiry_date_cargo''',
      );
  int? vehiclephoto(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[7].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? vehiclestatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[7].select_option''',
      ));
  bool? vhiclesuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[7].attachment_success''',
      ));
  int? fitnessId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[8].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? fitnessSts(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[8].select_option''',
      ));
  int? pollutionId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[9].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? pollutionSts(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[9].select_option''',
      ));
  int? permitId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[10].driver_attachment_ir_attachment_rels[:].ir_attachment_id''',
      ));
  String? permitSts(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[10].select_option''',
      ));
  String? rideType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.bookingTypeByBookingType.booking_type''',
      ));
  String? cargoType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.bookingTypeByBookingType.booking_type''',
      ));
}

class RideHistoryCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? type = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Ride History',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_ride_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
        'type': type,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? rOChistory(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master''',
        true,
      ) as List?;
}

class HistoryViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'History View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_details',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CancelRideCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    bool? driver,
    String? bookType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cancel Ride',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cancel_reason_list_driver',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver': driver,
        'book_type': bookType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? driverCancelDrive(dynamic response) => getJsonField(
        response,
        r'''$.booking_cancel_reason''',
        true,
      ) as List?;
}

class CancelBookingDriverCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cancelledReason,
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cancel Booking Driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cancel_booking',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'cancelled_reason': cancelledReason,
        'id': id,
        'cancel_by': "driver",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverInsuranceNumberUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? insuranceExpiryDate = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${driverId},
  "insurance_expiry_date": "${insuranceExpiryDate}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Insurance Number Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_insurance_number_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ProfilePhotoUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? image = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "image": "${image}",
  "id": ${driverId},
  "user_type": "driver"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Profile Photo Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/profile_photo_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class QuickChatCall {
  Future<ApiCallResponse> call({
    String? bookType = '',
    String? userType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Quick Chat',
      apiUrl: '${baseUrl}${graphurl}/api/rest/quickchat_get',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'book_type': bookType,
        'user_type': userType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? chat(dynamic response) => getJsonField(
        response,
        r'''$.ride_quickchat''',
        true,
      ) as List?;
}

class DriverMasterBaseCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Master Base',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_master_base64',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].id''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].name''',
      ));
  String? base64(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].b64_data''',
      ));
}

class RideHistoryViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Ride History View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_info_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? pickupLocataion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pickup_location''',
      ));
  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
      ));
  dynamic bookingType(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].booking_type''',
      );
  int? fairPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_offer''',
      ));
  String? startTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].start_time''',
      ));
  String? endTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].end_time''',
      ));
  String? bookingDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_date''',
      ));
  String? paymentStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].payment_status''',
      ));
  String? km(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].km''',
      ));
  dynamic paymentMode(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].payment_mode''',
      );
  int? finalPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].fair_price''',
      ));
  String? bookingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_status''',
      ));
  String? driver(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.name''',
      ));
  int? driverId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.id''',
      ));
  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.name''',
      ));
  String? driverLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.longitude''',
      ));
  String? driverLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.latitude''',
      ));
  dynamic customerLatitude(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].customer_latitude''',
      );
  dynamic customerLongitude(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].customer_longitude''',
      );
  String? vehicleTypeName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].VehicleCategory.category_name''',
      ));
  int? vehicleTypeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].VehicleCategory.id''',
      ));
  String? pickLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_latitude''',
      ));
  String? picklongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pick_longitude''',
      ));
  String? destlat(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_latitude''',
      ));
  String? destlon(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].dest_longitude''',
      ));
  int? fialPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].price''',
      ));
  String? bookingSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_seq''',
      ));
  int? couponAppliedPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].coupon_applied_price''',
      ));
  String? createDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].create_date''',
      ));
  dynamic scheduleTime(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].schedule_time''',
      );
  String? userSeqNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].user_master.user_seq''',
      ));
  String? vehicelType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_types.booking_type''',
      ));
  dynamic driverSeq(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.driver_seq''',
      );
  String? overallRating(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].overall_rating''',
      ));
  int? vehicleId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].booking_types.id''',
      ));
  double? walletReductionAmount(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.vb_book_master[:].vb_driver_master.wallet_wallets[:].wallet_transaction_lines[0].debit_price''',
      ));
  String? rideType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].ride_type''',
      ));
  int? cancelAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].cancel_amount''',
      ));
}

class CargoDriverRideListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Driver Ride List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_driver_ride_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverNotificationAlertCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Notification Alert',
      apiUrl: '${baseUrl}${graphurl}/api/rest/notification_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? driverNotification(dynamic response) => getJsonField(
        response,
        r'''$.notification_list''',
        true,
      ) as List?;
}

class CargoVehicleIdUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    int? cargoVehicleId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "cargo_vehicle_id":${cargoVehicleId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Vehicle Id Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_vehicle_id_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BookingBidsTransCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Booking Bids Trans',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_bids_trans',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'booking_id': bookingId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<int>? amountList(dynamic response) => (getJsonField(
        response,
        r'''$.vb_driver_transaction[:].amount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? transIdList(dynamic response) => (getJsonField(
        response,
        r'''$.vb_driver_transaction[:].vb_driver_master.id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  int? currDriverBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.currdriverBiding[:].amount''',
      ));
}

class BookingPaymentStatusPendingCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Booking Payment Status Pending',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_payment_status_pending',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VehicleInfoUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    int? bookingType,
    int? vehicleType,
    int? year,
    String? color = '',
    String? number = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "booking_type": ${bookingType},
  "vehicle_type": ${vehicleType},
  "year": ${year},
  "color": "${color}",
  "number": "${number}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Info Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_info_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoVehicleTypeCall {
  Future<ApiCallResponse> call({
    int? categoryId,
    String? authToken = '',
    String? search = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo vehicle Type',
      apiUrl: '${baseUrl}${graphurl}/api/rest/choose_vehicle',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'category_id': categoryId,
        '_iregex': search,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehileTypeList(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_type''',
        true,
      ) as List?;
}

class CargoVehicleCategoryCall {
  Future<ApiCallResponse> call({
    int? bookTypeId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Vehicle Category',
      apiUrl: '${baseUrl}${graphurl}/api/rest/choose_category',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'book_type_id': bookTypeId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? vehicleCategorylist(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_category''',
        true,
      ) as List?;
}

class ListRideVehiclesCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? search = '',
    List<String>? listList,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();
    final list = _serializeList(listList);

    final ffApiRequestBody = '''
{
  "search": "${search}",
  "_in": ${list}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'List Ride Vehicles',
      apiUrl: '${baseUrl}${graphurl}/api/rest/list_ride_vehicles',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? listVehicles(dynamic response) => getJsonField(
        response,
        r'''$.booking_type''',
        true,
      ) as List?;
}

class ListCargoVehiclesCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? search = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'List Cargo Vehicles',
      apiUrl: '${baseUrl}${graphurl}/api/rest/list_cargo_vehicles',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'search': search,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? listVehicles(dynamic response) => getJsonField(
        response,
        r'''$.booking_type''',
        true,
      ) as List?;
}

class VehicleInfoWithIdCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? vehicleId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Info With Id',
      apiUrl: '${baseUrl}${graphurl}/api/rest/vehicle_info_with_id',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_id': vehicleId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? year(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_master[:].year''',
      ));
  String? color(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vehicle_master[:].color''',
      ));
  dynamic vehicleBookType(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_master[:].bookingTypeByBookingType''',
      );
  dynamic vehicleType(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_master[:].vehicle_type''',
      );
  String? vehicleNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vehicle_master[:].number''',
      ));
}

class BookingInvoiceURLCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Booking Invoice URL',
      apiUrl: '${baseUrl}${graphurl}/api/rest/booking_invoice_url',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'booking_id': bookingId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.account_move[:].invoice_id''',
      ));
  String? url(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.account_move[:].pdf_file_url''',
      ));
}

class UnlinkTrasactionIdCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? tractionId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Unlink Trasaction Id',
      apiUrl: '${baseUrl}${graphurl}/api/rest/unlink_trasaction_id',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'traction_id': tractionId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class TokenListCall {
  Future<ApiCallResponse> call({
    String? token = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Token List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/token_list',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'token': token,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.jwt_provider_access_token_aggregate.aggregate.count''',
      ));
}

class ReasonForCompleteCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? rideType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'ReasonForComplete',
      apiUrl: '${baseUrl}${graphurl}/api/rest/list_pre_dest_reason',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'ride_type': rideType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? reason(dynamic response) => getJsonField(
        response,
        r'''$.pre_destination_reason''',
        true,
      ) as List?;
}

class CheckDestinationCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    String? latitude = '',
    String? longitude = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Check Destination',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_destination',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'booking_id': bookingId,
        'latitude': latitude,
        'longitude': longitude,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  double? distance(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.check_destination.result.distance''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.check_destination.result.status''',
      ));
}

class UpdateDistanceReasonCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    int? preDestReasonId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId},
  "pre_dest_reason_id": ${preDestReasonId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Distance Reason',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_pre_dest_reason',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OfferImageListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? userType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Offer Image List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/offer_image_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'user_type': userType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? offerImage(dynamic response) => getJsonField(
        response,
        r'''$.offer_image''',
        true,
      ) as List?;
}

class ContactDetailsCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Contact Details',
      apiUrl: '${baseUrl}${graphurl}/api/rest/contact_as_query',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'user_type': "driver",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.contact_as[:].email''',
      ));
  String? number(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.contact_as[:].phone''',
      ));
  String? address(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.contact_as[:].address''',
      ));
  List? scoialMedia(dynamic response) => getJsonField(
        response,
        r'''$.contact_as[:].contact_as_lines''',
        true,
      ) as List?;
  String? number2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.contact_as[:].phone_2''',
      ));
}

class InvoiceEmailCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? bookType = '',
    String? typeUser = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "book_type": "${bookType}",
  "type_user": "${typeUser}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Invoice Email',
      apiUrl: '${baseUrl}${graphurl}/api/rest/invoice_email_send_customer',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverLicenseExpireDateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver License Expire Date',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_license_expire_date',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? expiryDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].license_expiry_date''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].id''',
      ));
}

class DriverRideDailyEarningCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? startDate = '',
    String? endDate = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Ride Daily Earning',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_ride_daily_earning',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
        'start_date': startDate,
        'end_date': endDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? totalCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master_aggregate.aggregate.count''',
      ));
  int? totalAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master_aggregate.aggregate.sum.price''',
      ));
  List? rideEarnList(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master_aggregate.nodes''',
        true,
      ) as List?;
}

class DriverCargoDailyEarningCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? startDate = '',
    String? endDate = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Cargo Daily Earning',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_cargo_daily_earning',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
        'start_date': startDate,
        'end_date': endDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? totalCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking_aggregate.aggregate.count''',
      ));
  int? totalAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking_aggregate.aggregate.sum.price''',
      ));
  List? cargoEarninLlist(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking_aggregate.nodes''',
        true,
      ) as List?;
}

class CheckWalletStatusCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Check Wallet Status',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_wallet_status',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? check(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.wallet_wallet[:].is_minimum''',
      ));
}

class DriverReferalCountCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Referal Count',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_referal_count',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? driverList(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master''',
        true,
      ) as List?;
}

class DriverUpdateHelperCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    bool? isDriverHelper,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "is_driver_helper": ${isDriverHelper}

}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Update Helper',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_boolean_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmailCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    bool? emailAdded,
    String? email = '',
    int? partnerId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "email_added": ${emailAdded},
  "email": "${email}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'update Email',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/update_email_and_amail_added_driver',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverUpdateOutstationAndHelperCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    bool? isDriverHelper,
    bool? isOutstation,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
"is_driver_helper":${isDriverHelper},
  "is_outstation": ${isOutstation}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Update Outstation And Helper',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_boolean_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverRideVehicleInfoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Ride Vehicle Info',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_ride_vehicle_info',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? vehicletype(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.bookingTypeByBookingType.booking_type''',
      ));
  String? vehicleName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.vehicle_type.name''',
      ));
  String? color(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.color''',
      ));
  int? year(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.year''',
      ));
  bool? ismodel(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.bookingTypeByBookingType.is_model''',
      ));
  bool? colorNeed(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.bookingTypeByBookingType.color_need''',
      ));
  String? numberPlate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.number''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.id''',
      ));
  String? categoryName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicle_master.vehicle_category.category_name''',
      ));
  int? aggregate(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_type_status_aggregate.aggregate.count''',
      ));
}

class DriverCargoVehicleInfoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Cargo Vehicle Info',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_cargo_vehicle_info',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? vehicleName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.vehicle_type.name''',
      ));
  String? color(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.color''',
      ));
  int? year(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.year''',
      ));
  bool? ismodel(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.bookingTypeByBookingType.is_model''',
      ));
  bool? colorNeed(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.bookingTypeByBookingType.color_need''',
      ));
  String? numberPlate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.number''',
      ));
  String? vechicleType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.vehicle_category.BookType.booking_type''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.id''',
      ));
  String? categoryname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.vehicle_category.category_name''',
      ));
  int? aggregate(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_type_status_aggregate.aggregate.count''',
      ));
}

class DriverUpdateOutstationCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    bool? isOutstation,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "is_outstation": ${isOutstation}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Update Outstation',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_outstation_boolean_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VideoViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Video View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/video_link_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? videoname(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.video_link[:].name''',
      ));
  String? videoLink(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.video_link[:].link''',
      ));
}

class VideoListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? userType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Video List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/video_link_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'user_type': userType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? videoList(dynamic response) => getJsonField(
        response,
        r'''$.video_link''',
        true,
      ) as List?;
}

class IrAttachmentDeleteCall {
  Future<ApiCallResponse> call({
    int? attachId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Ir Attachment Delete',
      apiUrl: '${baseUrl}${graphurl}/api/rest/delete_attachment',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'attach_id': attachId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class IrAttachmentPostCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? image = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "image": "${image}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Ir Attachment Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/ir_attachment_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? attachmentId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.AttachmentPost.result.id''',
      ));
}

class CargoImageCreationCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    dynamic cargoImageLineIrAttachmentRelsJson,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final cargoImageLineIrAttachmentRels =
        _serializeJson(cargoImageLineIrAttachmentRelsJson);
    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId},
  "cargo_image_line_ir_attachment_rels": ${cargoImageLineIrAttachmentRels}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Image Creation',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_image_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverPanImageUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? panImage = '',
    int? driverId,
    String? panNo = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "pan_image": "${panImage}",
  "driver_id": ${driverId},
  "pan_no": "${panNo}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Pan Image Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_pan_image_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AadharImageDriverUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? aadharImageDriver = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "aadhar_image_driver": "${aadharImageDriver}",
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Aadhar Image Driver Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/aadhar_image_driver_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AadharImageOwnerUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? aadharImageOwner = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "aadhar_image_owner": "${aadharImageOwner}",
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Aadhar Image Owner Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/aadhar_image_owner_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverDocumentIsuploadUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? name = '',
    String? rideType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
 "name": "${name}",
 "ride_type": "${rideType}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Isupload Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_is_upload_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VehicleTypeGetThroughVehicleCategoryCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? categoryId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Vehicle Type Get Through Vehicle Category',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/vehicle_type_get_through_vehicle_category',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'category_id': categoryId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic vehicleJson(dynamic response) => getJsonField(
        response,
        r'''$.vehicle_type[0]''',
      );
}

class DriverAttachmentCheckListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? rideType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "ride_type": "${rideType}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Attachment CheckList',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_attachment_check_list',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? sts(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.UploadImages.result.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.UploadImages.result.message[0]''',
      ));
}

class CheckDiverRegistrationStatusCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Check Diver Registration Status',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_diver_registration_status',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_registration_status''',
      ));
}

class UpdateDriverRegistrationStatusCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? driverRegistrationStatus = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_registration_status": "${driverRegistrationStatus}",
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Driver Registration Status',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/update_driver_registration_status',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? sts(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.UploadImages.result.status''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.UploadImages.result.message[0]''',
      ));
}

class CheckDestinationCargoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    String? latitude = '',
    String? longitude = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId},
  "latitude": "${latitude}",
  "longitude": "${longitude}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Check Destination Cargo',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_destination_cargo',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.check_destination_cargo.result.status''',
      ));
  double? distance(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.check_destination_cargo.result.distance''',
      ));
}

class UpdatePredestReasonCargoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    int? preDestReasonCargoId,
    String? dropReachLocation = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId},
  "pre_dest_reason_cargo_id": ${preDestReasonCargoId},
  "reach_drop_location": "${dropReachLocation}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Predest Reason Cargo',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_pre_dest_reason_cargo',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.check_destination_cargo.result.status''',
      ));
  double? distance(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.check_destination_cargo.result.distance''',
      ));
}

class DriverTrackValueUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? trackLatitude = '',
    String? trackLongitude = '',
    int? driverId,
    double? trackRotation,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "track_rotation": ${trackRotation},
  "driver_id": ${driverId},
  "track_longitude": "${trackLongitude}",
  "track_latitude": "${trackLatitude}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Track Value Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_driver_track_value',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PhoneNumberGetCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    String? bookingType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "booking_id": ${bookingId},
  "booking_type": "${bookingType}",
  "user_type": "driver"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Phone Number Get',
      apiUrl: '${baseUrl}${graphurl}/api/rest/phone_number_get',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? phoneNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.PhoneNumberGive.result.phone_number''',
      ));
}

class GetTrackDurationCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Track Duration',
      apiUrl: '${baseUrl}${graphurl}/api/rest/get_track_duration',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? duration(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.km_set[:].driver_track_duration''',
      ));
}

class DriverDeviceUpdateCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? deviceDetails = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "device_details": "${deviceDetails}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Device Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_device_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VersionNumberUpdateInDriverCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? versionNumber = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "version_number": "${versionNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Version Number Update In Driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/version_number_update_in_driver',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class WalletRequestDataCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? id,
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Wallet Request Data',
      apiUrl: '${baseUrl}${graphurl}/api/rest/wallet_request_data',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? amount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.wallet_amount_request[:].amount''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.wallet_amount_request[:].status''',
      ));
  String? reason(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.wallet_amount_request[:].decline_reason''',
      ));
}

class DariverGpayNumberCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Dariver Gpay Number',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_gpay_name_num_get',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? gpayName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].gpay_name''',
      ));
  String? gpayNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].gpay_number''',
      ));
}

class InsertOtpIssuesCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    String? checkType = '',
    String? phoneNumber = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Insert Otp Issues',
      apiUrl: '${baseUrl}${graphurl}/api/rest/insert_otp_issues',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'phone_number': phoneNumber,
        'check_type': checkType,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? gpayName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].gpay_name''',
      ));
  String? gpayNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].gpay_number''',
      ));
}

class DriverGpayDetailsCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
    String? gpayName = '',
    String? gpayNumber = '',
  }) async {
    final baseUrl = DriverAPIGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"driver_id": ${driverId},
"gpay_name": "${gpayName}",
"gpay_number": "${gpayNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Gpay Details',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_driver_gpay_details',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Driver API Group Code

/// Start New Fast Api Group Code

class NewFastApiGroup {
  static String getBaseUrl() => 'https://map.semja.in/';
  static Map<String, String> headers = {};
  static UpdateRequestETACall updateRequestETACall = UpdateRequestETACall();
}

class UpdateRequestETACall {
  Future<ApiCallResponse> call({
    double? driverLatitude,
    double? driverLongitude,
    double? passengerLatitude,
    double? passengerLongitude,
    int? transactionId,
    int? driverId,
  }) async {
    final baseUrl = NewFastApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_latitude": ${driverLatitude},
  "driver_longitude": ${driverLongitude},
  "passenger_latitude": ${passengerLatitude},
  "passenger_longitude": ${passengerLongitude},
  "transaction_id": ${transactionId},
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Request ETA',
      apiUrl: '${baseUrl}driver_eta',
      callType: ApiCallType.PUT,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End New Fast Api Group Code

/// Start Cargo Group Code

class CargoGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static CargoRequestListCall cargoRequestListCall = CargoRequestListCall();
  static CargoRequestSentListCall cargoRequestSentListCall =
      CargoRequestSentListCall();
  static CargoRequestViewCall cargoRequestViewCall = CargoRequestViewCall();
  static DriverInsuranceNumberUpdateCargoCall
      driverInsuranceNumberUpdateCargoCall =
      DriverInsuranceNumberUpdateCargoCall();
  static CargoBookViewCall cargoBookViewCall = CargoBookViewCall();
  static CargoAmountUpdateCall cargoAmountUpdateCall = CargoAmountUpdateCall();
  static CargoOtherBidsCall cargoOtherBidsCall = CargoOtherBidsCall();
  static CargoBookingViewConfirmCall cargoBookingViewConfirmCall =
      CargoBookingViewConfirmCall();
  static CargoConfirmListCall cargoConfirmListCall = CargoConfirmListCall();
  static CargoRideStartCall cargoRideStartCall = CargoRideStartCall();
  static CargoCancelReasonCall cargoCancelReasonCall = CargoCancelReasonCall();
  static CargoReachedLocationCall cargoReachedLocationCall =
      CargoReachedLocationCall();
  static CargoTransitStatusUpdateCall cargoTransitStatusUpdateCall =
      CargoTransitStatusUpdateCall();
  static CargoOTPConfirmCall cargoOTPConfirmCall = CargoOTPConfirmCall();
  static CargoCompleteChangeCall cargoCompleteChangeCall =
      CargoCompleteChangeCall();
  static CargoDoneStatusChangeCall cargoDoneStatusChangeCall =
      CargoDoneStatusChangeCall();
  static CargoPaymentPendingChangeCall cargoPaymentPendingChangeCall =
      CargoPaymentPendingChangeCall();
  static ResCityGetCall resCityGetCall = ResCityGetCall();
  static NewCargoBookingLIstCall newCargoBookingLIstCall =
      NewCargoBookingLIstCall();
  static NewCargoBookingLIstWOCityCall newCargoBookingLIstWOCityCall =
      NewCargoBookingLIstWOCityCall();
  static GetCargoVehicleTypeCall getCargoVehicleTypeCall =
      GetCargoVehicleTypeCall();
  static CargoDriverRideHistoryCall cargoDriverRideHistoryCall =
      CargoDriverRideHistoryCall();
  static CargoPositionCall cargoPositionCall = CargoPositionCall();
  static CitySearchCargoCall citySearchCargoCall = CitySearchCargoCall();
  static UpdateDriverCargoOnlineStatusCall updateDriverCargoOnlineStatusCall =
      UpdateDriverCargoOnlineStatusCall();
  static DriverDocumentRejectReasonCall driverDocumentRejectReasonCall =
      DriverDocumentRejectReasonCall();
  static CheckCargoApprovalStatusCall checkCargoApprovalStatusCall =
      CheckCargoApprovalStatusCall();
  static CargoBookingStatusCountCall cargoBookingStatusCountCall =
      CargoBookingStatusCountCall();
  static InsertDriverRequestCall insertDriverRequestCall =
      InsertDriverRequestCall();
  static NameDescriptionListCall nameDescriptionListCall =
      NameDescriptionListCall();
  static CargoReachedDropUpdateCall cargoReachedDropUpdateCall =
      CargoReachedDropUpdateCall();
  static UnlinkDriverCargoTransListCall unlinkDriverCargoTransListCall =
      UnlinkDriverCargoTransListCall();
  static CargoWaitingChargeCalculationCall cargoWaitingChargeCalculationCall =
      CargoWaitingChargeCalculationCall();
  static CargoPickUpReachedCheckCall cargoPickUpReachedCheckCall =
      CargoPickUpReachedCheckCall();
  static GeneralAdvertisementCall generalAdvertisementCall =
      GeneralAdvertisementCall();
  static PresetImageBooleanCall presetImageBooleanCall =
      PresetImageBooleanCall();
  static FindVehicleWaitingTimeCall findVehicleWaitingTimeCall =
      FindVehicleWaitingTimeCall();
  static CargoVehicleViewDriverCall cargoVehicleViewDriverCall =
      CargoVehicleViewDriverCall();
  static DriverBankDetailsCheckCall driverBankDetailsCheckCall =
      DriverBankDetailsCheckCall();
  static UpdateDriverAccountDetailsCall updateDriverAccountDetailsCall =
      UpdateDriverAccountDetailsCall();
  static WalletRequestListCall walletRequestListCall = WalletRequestListCall();
  static WalletTransactionInsertCall walletTransactionInsertCall =
      WalletTransactionInsertCall();
  static WalletRequestCountCall walletRequestCountCall =
      WalletRequestCountCall();
  static CargoRechangeToDraftCall cargoRechangeToDraftCall =
      CargoRechangeToDraftCall();
  static CargoBookConfirmCall cargoBookConfirmCall = CargoBookConfirmCall();
  static CancelLocationUpdateCall cancelLocationUpdateCall =
      CancelLocationUpdateCall();
  static FirstCancelReasonUpdateCall firstCancelReasonUpdateCall =
      FirstCancelReasonUpdateCall();
  static DriverAppDownloadAndroidIosCall driverAppDownloadAndroidIosCall =
      DriverAppDownloadAndroidIosCall();
  static CargoDescriptionDropdownCall cargoDescriptionDropdownCall =
      CargoDescriptionDropdownCall();
}

class CargoRequestListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    int? cityId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"driver_id": ${driverId},
"city_id": ${cityId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Request List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_list',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? requestList(dynamic response) => getJsonField(
        response,
        r'''$.cargo_category_list.result.data''',
        true,
      ) as List?;
}

class CargoRequestSentListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Request Sent List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_request_sent_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? requestList(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking''',
        true,
      ) as List?;
}

class CargoRequestViewCall {
  Future<ApiCallResponse> call({
    int? bookingId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Request View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_request_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'booking_id': bookingId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? offerAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_book_master[:].customer_offer''',
      ));
  String? pickupLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].pickup_location''',
      ));
  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].drop_location''',
      ));
  String? comment(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].comment''',
      ));
  String? address(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_book_master[:].receiver_address''',
      ));
  dynamic createDate(dynamic response) => getJsonField(
        response,
        r'''$.vb_book_master[:].create_date''',
      );
}

class DriverInsuranceNumberUpdateCargoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? insuranceExpiryDateCargo = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${driverId},
  "insurance_expiry_date_cargo": "${insuranceExpiryDateCargo}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Insurance Number Update Cargo',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/driver_insurance_number_update_cargo',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoBookViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Book View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_booking_view_driver',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'cargo_booking_id': cargoBookingId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? amount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].customer_offer_price''',
      ));
  String? date(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].create_date''',
      ));
  String? pickup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickup_location''',
      ));
  String? drop(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].drop_location''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].user_master.name''',
      ));
  List<int>? images(dynamic response) => (getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_image_lines[:].cargo_image_line_ir_attachment_rels[:].ir_attachment_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List? biddingPrice(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_bidding_prices''',
        true,
      ) as List?;
  int? biddingamount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_bidding_prices[0].amount''',
      ));
  int? biddingId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_bidding_prices[:].id''',
      ));
  int? minBitAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].min_bid_amount''',
      ));
  int? baseFareAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].base_fare''',
      ));
  String? desc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].description''',
      ));
  String? bookingSTATUS(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].booking_status''',
      ));
  String? scheduletime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].schedule_time''',
      ));
  int? bidsCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_bidding_prices_aggregate.aggregate.count''',
      ));
  String? picklift(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].lift_available''',
      ));
  int? dropfloor(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].drop_no_of_floors''',
      ));
  String? pickhelper(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].no_of_helper''',
      ));
  String? cargoDesc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].description''',
      ));
  String? cargoVehicleType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_category.category_name''',
      ));
  String? userCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].user_master.user_seq''',
      ));
  String? oderCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_seq''',
      ));
  String? duration(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].duration''',
      ));
  int? formType(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].booking_type.form_type''',
      ));
  String? bookingType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].booking_type.booking_type''',
      ));
  String? vehicleTypeName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_type.name''',
      ));
  int? vehicleTypeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_type.id''',
      ));
  int? pickFloor(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].no_of_floors''',
      ));
  String? dropNoofHelpers(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].drop_no_of_helper''',
      ));
  String? dropLiftAvaliable(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].drop_lift_available''',
      ));
  String? pickHelperAmount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].helper_base_amount''',
      ));
  String? dropHelperAmount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].helper_base_amount_drop''',
      ));
  int? maxBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].max_bid_amount''',
      ));
  int? basePrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].lock_price''',
      ));
  int? coupon(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].coupon_applied_price''',
      ));
  int? donation(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].donation_amount''',
      ));
  int? cargoprice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].price''',
      ));
  String? startTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].start_time''',
      ));
  String? endTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].end_time''',
      ));
  String? pickLong(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pick_longitude''',
      ));
  String? pickLati(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pick_latitude''',
      ));
  String? dropLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].dest_longitude''',
      ));
  String? dropLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].dest_latitude''',
      ));
  double? walletReductionAmount(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.cargo_booking[0].vb_driver_master.wallet_wallets[:].wallet_transaction_lines[0].debit_price''',
      ));
  String? overallrating(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].overall_rating''',
      ));
  String? pickupName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickup_name''',
      ));
  String? pickupPhone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickup_phone''',
      ));
  String? receiverName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].receiver_name''',
      ));
  String? receiverPhone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].receiver_phone_number''',
      ));
  double? km(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.cargo_booking[:].km''',
      ));
  String? bidingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[0].cargo_bidding_prices[:].request_status''',
      ));
  int? waitingCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_waiting_charge''',
      ));
  List? imageList(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_image_lines''',
        true,
      ) as List?;
  int? dryRun(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_bidding_prices[:].dry_run_charge''',
      ));
  int? surgeCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].surge_charge''',
      ));
  int? nightCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].night_charge''',
      ));
}

class CargoAmountUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    double? amount,
    int? cargoTransId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_trans_id": ${cargoTransId},
  "amount": ${amount}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Amount Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_trans_amount_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoOtherBidsCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Other Bids',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_other_bids',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'cargo_booking_id': cargoBookingId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cargoBittingPrices(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_bidding_prices''',
        true,
      ) as List?;
  String? userSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].user_master.user_seq''',
      ));
  String? km(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].km''',
      ));
  String? cargoSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_seq''',
      ));
  int? customerOfferPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].customer_offer_price''',
      ));
  int? maxAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].max_bid_amount''',
      ));
  int? minAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].min_bid_amount''',
      ));
  int? baseAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].base_fare''',
      ));
  int? currentAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].currTran[:].amount''',
      ));
  List? currentTrans(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking[:].currTran''',
        true,
      ) as List?;
  String? driverRequestStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].currTran[:].request_status''',
      ));
  String? vehicleTypeName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_type.name''',
      ));
  int? vehicleTypeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_type.id''',
      ));
  int? driverTransId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].currTran[:].id''',
      ));
  int? dryRun(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].currTran[:].dry_run_charge''',
      ));
  int? surgeCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].surge_charge''',
      ));
  int? nightCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].night_charge''',
      ));
  String? autoSign(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].auto_assign''',
      ));
}

class CargoBookingViewConfirmCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Booking View Confirm',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_booking_view_confirm',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'cargo_booking_id': cargoBookingId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? pickUpLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickup_location''',
      ));
  String? dropLocation(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].drop_location''',
      ));
  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].user_master.name''',
      ));
  int? yourAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].customer_offer_price''',
      ));
  String? bookingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].booking_status''',
      ));
  int? driverId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].vb_driver_master.id''',
      ));
  String? pickupLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pick_latitude''',
      ));
  String? pickupLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pick_longitude''',
      ));
  String? dropLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].dest_latitude''',
      ));
  String? dropLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].dest_longitude''',
      ));
  String? cargoSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_seq''',
      ));
  String? paymentstatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].payment_status''',
      ));
  int? couponprice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].coupon_applied_price''',
      ));
  int? baseFare(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].base_fare''',
      ));
  int? price(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].price''',
      ));
  int? donation(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].donation_amount''',
      ));
  int? cargoPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].lock_price''',
      ));
  String? userSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].user_master.user_seq''',
      ));
  int? pickFloor(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickFloor''',
      ));
  String? pickHelper(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickHelper''',
      ));
  String? pickift(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickLift''',
      ));
  String? pickHelperAmount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickHelperAmount''',
      ));
  int? dropFloor(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].dropFloor''',
      ));
  String? dropHelper(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].dropHelper''',
      ));
  String? dropLift(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].dropLift''',
      ));
  String? dropHelperAmount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].dropHelperAmount''',
      ));
  String? receiverName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].receiver_name''',
      ));
  String? receiverAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].receiver_address''',
      ));
  String? receiverPhoneNumber(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].receiver_phone_number''',
      ));
  String? vehicleTypeName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_type.name''',
      ));
  int? vehicleTypeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_type.id''',
      ));
  String? vehicleCategoryName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].vehicle_category.category_name''',
      ));
  int? formType(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].booking_type.form_type''',
      ));
  String? bookingType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].booking_type.booking_type''',
      ));
  String? pickName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickup_name''',
      ));
  String? pickMobilenumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pickup_phone''',
      ));
  String? beforeDestReasonStatus(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pre_dest_status''',
      ));
  List? attachmentList(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_image_lines''',
        true,
      ) as List?;
  int? waitingCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:]..cargo_waiting_charge''',
      ));
  String? prePickUp(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].pre_pickup_dest_status''',
      ));
  List<int>? attachmetIdlist(dynamic response) => (getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_image_lines[:].cargo_image_line_ir_attachment_rels[:].ir_attachment_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  int? dryRun(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].cargo_bidding_prices[:].dry_run_charge''',
      ));
  int? surgeCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].surge_charge''',
      ));
  int? nightCharge(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].night_charge''',
      ));
  String? starttime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].start_time''',
      ));
  String? droptime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].drop_time''',
      ));
  String? endtime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].end_time''',
      ));
  String? reachtime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_booking[:].reach_time''',
      ));
}

class CargoConfirmListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Confirm List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_confirm_list',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cargoConfirmBook(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking''',
        true,
      ) as List?;
}

class CargoRideStartCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "_booking_id": ${bookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Ride Start',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_ride_start',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoCancelReasonCall {
  Future<ApiCallResponse> call({
    int? cargoBookingId,
    String? cancelBy = '',
    String? authToken = '',
    int? cancelReasonId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId},
  "cancel_by": "${cancelBy}",
  "cancel_reason_id": ${cancelReasonId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Cancel Reason',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_cancel_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoReachedLocationCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    String? location = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId},
  "pickup_reach_location": "${location}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Reached Location',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_location_reach',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoTransitStatusUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    String? startLocation = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId},
  "start_location": "${startLocation}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Transit status update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_transit_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoOTPConfirmCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    int? otp,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo OTP confirm',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_otp_confirm',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'otp': otp,
        'cargo_booking_id': cargoBookingId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking_aggregate.aggregate.count''',
      ));
}

class CargoCompleteChangeCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    String? completeLocation = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId},
  "complete_location": "${completeLocation}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Complete Change',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_complete_change',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoDoneStatusChangeCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    String? paymentMode = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId},
  "payment_mode": "${paymentMode}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Done Status Change',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_done_paid_change',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoPaymentPendingChangeCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo payment Pending Change',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_payment_pending_change',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ResCityGetCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Res City Get',
      apiUrl: '${baseUrl}${graphurl}/api/rest/res_city_get',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? city(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.res_city[:].city_name''',
      ));
  dynamic cityJson(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].resCityByResCity''',
      );
}

class NewCargoBookingLIstCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    int? cityId,
    int? bookTypeId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'New Cargo Booking LIst',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_booking_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id_not_in': driverId,
        'city_id': cityId,
        'book_type_id': bookTypeId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? bookingList(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking''',
        true,
      ) as List?;
}

class NewCargoBookingLIstWOCityCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'New Cargo Booking LIst WO City',
      apiUrl: '${baseUrl}/cargo_driver_request_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? bookingList(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking''',
        true,
      ) as List?;
}

class GetCargoVehicleTypeCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Cargo Vehicle Type',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_cargo_type_get',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? vehicleTypeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_master[:].booking_type''',
      ));
  int? vehicleType(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_master[:].vehicle_type.id''',
      ));
}

class CargoDriverRideHistoryCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Driver Ride History',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_driver_ride_history',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? rOChistory(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking''',
        true,
      ) as List?;
}

class CargoPositionCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Position',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_bids_trans',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'cargo_booking_id': cargoBookingId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<int>? amountList(dynamic response) => (getJsonField(
        response,
        r'''$.cargo_bidding_price[:].amount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? transIdList(dynamic response) => (getJsonField(
        response,
        r'''$.cargo_bidding_price[:].vb_driver_master.id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  int? currentDriverBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.currTrans[:].amount''',
      ));
}

class CitySearchCargoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? cityName = '',
    int? limit,
    int? offset,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'City Search Cargo',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_city_search',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'city_name': cityName,
        'limit': limit,
        'offset': offset,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cargocitySearch(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking''',
        true,
      ) as List?;
}

class UpdateDriverCargoOnlineStatusCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? status = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "status": "${status}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateDriverCargoOnlineStatus',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/update_driver_cargo_online_status',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverDocumentRejectReasonCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? type = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Reject Reason',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_reject_reason',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
        'type': type,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cancelReason(dynamic response) => getJsonField(
        response,
        r'''$.driver_attachment''',
        true,
      ) as List?;
}

class CheckCargoApprovalStatusCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Check Cargo Approval Status',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_cargo_approval_status',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].cargo_state''',
      ));
}

class CargoBookingStatusCountCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Booking Status Count',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_booking_status_count',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking_aggregate.aggregate.count''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cargo_booking[:].id''',
      ));
}

class InsertDriverRequestCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? description = '',
    int? driverId,
    String? name = '',
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "description": "${description}",
  "driver_id": ${driverId},
  "name": "${name}",
  "vehicle_type": "${vehicleType}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Insert Driver Request',
      apiUrl: '${baseUrl}${graphurl}/api/rest/insert_driver_request',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class NameDescriptionListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Name Description List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/name_description_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? descList(dynamic response) => (getJsonField(
        response,
        r'''$.name_description[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class CargoReachedDropUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    String? dropReachLocation = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId},
  "drop_reach_location": "${dropReachLocation}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Reached Drop Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_reached_drop_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UnlinkDriverCargoTransListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverTranId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Unlink Driver Cargo TransList',
      apiUrl: '${baseUrl}${graphurl}/api/rest/uinlink_cargo_transcation',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driverTranId': driverTranId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoWaitingChargeCalculationCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_booking_id": ${cargoBookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Waiting Charge Calculation',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/cargo_booking_waiting_change_calculation',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoPickUpReachedCheckCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    double? pickLatutide,
    double? pickLongitude,
    double? dropLatitude,
    double? dropLongitude,
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "pick_latitude": ${pickLatutide},
  "pick_longitude": ${pickLongitude},
  "drop_latitude": ${dropLatitude},
  "drop_longitude": ${dropLongitude}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Pick Up Reached Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/haversine_lat_and_long',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.HaversineCal.result.status''',
      ));
}

class GeneralAdvertisementCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
    String? authToken = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'General Advertisement',
      apiUrl: '${baseUrl}${graphurl}/api/rest/general_advertisement',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? driverBool(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.km_set[:].image_boolean_driver''',
      ));
}

class PresetImageBooleanCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
    String? authToken = '',
    int? driverId,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Preset Image Boolean',
      apiUrl: '${baseUrl}${graphurl}/api/rest/pre_set_image_boolean',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.PreSetImageReturnGet.result.id''',
      ));
  bool? imageBool(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.PreSetImageReturnGet.result.image_boolean''',
      ));
  String? imageSts(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.PreSetImageReturnGet.result.status''',
      ));
}

class FindVehicleWaitingTimeCall {
  Future<ApiCallResponse> call({
    int? vehicleTypeId,
    String? graphurl = '',
    String? authToken = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Find Vehicle Waiting Time',
      apiUrl: '${baseUrl}${graphurl}/api/rest/find_vehicle_waiting_time',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_type_id': vehicleTypeId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? min(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pre_set_master[:].waiting_time''',
      ));
}

class CargoVehicleViewDriverCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Vehicle View Driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_vehicle_view_driver',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic vehicleMasterByCargoVehicleId(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId''',
      );
  dynamic vehiclecategory(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.vehicle_category''',
      );
  dynamic vehicletype(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.vehicle_type''',
      );
  dynamic bookingTypeByBookingType(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.bookingTypeByBookingType''',
      );
  String? number(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.number''',
      ));
  int? year(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.year''',
      ));
  String? color(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.color''',
      ));
  int? bodyTimeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.body_type.id''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].vehicleMasterByCargoVehicleId.id''',
      ));
}

class DriverBankDetailsCheckCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Bank Details Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_bank_details_check',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master_aggregate.aggregate.count''',
      ));
}

class UpdateDriverAccountDetailsCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
    String? accountNumber = '',
    String? ifscCode = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "account_number": "${accountNumber}",
  "ifsc_code": "${ifscCode}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Driver Account Details',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_driver_account_details',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class WalletRequestListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? limit,
    int? offset,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Wallet Request List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/wallet_request_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'limit': limit,
        'offset': offset,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? walletList(dynamic response) => getJsonField(
        response,
        r'''$.wallet_amount_request''',
        true,
      ) as List?;
}

class WalletTransactionInsertCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
    double? amount,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "amount": ${amount}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Wallet Transaction Insert',
      apiUrl: '${baseUrl}${graphurl}/api/rest/wallet_transaction_insert',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class WalletRequestCountCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Wallet Request Count',
      apiUrl: '${baseUrl}${graphurl}/api/rest/wallet_request_count',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.wallet_amount_request_aggregate.aggregate.count''',
      ));
}

class CargoRechangeToDraftCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
    String? authToken = '',
    int? driverId,
    int? bookingId,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "id": ${bookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Rechange To Draft',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_rechange_to_draft',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoBookConfirmCall {
  Future<ApiCallResponse> call({
    String? graphurl = '',
    String? authToken = '',
    int? cargoLineId,
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cargo_line_id": ${cargoLineId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Book Confirm',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_book_confirm',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cargo_book_conform.result.message''',
      ));
}

class CancelLocationUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? id,
    String? cancelLocation = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "cancel_location": "${cancelLocation}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Cancel Location Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cancel_location_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FirstCancelReasonUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? id,
    String? firstCancelReason = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "first_cancel_reason": "${firstCancelReason}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'First Cancel Reason Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/first_cancel_reason_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverAppDownloadAndroidIosCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    int? driverId,
    String? downloadFrom = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "download_from": "${downloadFrom}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver App Download Android Ios',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_app_download_from',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CargoDescriptionDropdownCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? name = '',
    String? graphurl = '',
  }) async {
    final baseUrl = CargoGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Cargo Description Dropdown',
      apiUrl: '${baseUrl}${graphurl}/api/rest/cargo_description_dropdown',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'name': name,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cargoList(dynamic response) => getJsonField(
        response,
        r'''$.cargo_description''',
        true,
      ) as List?;
}

/// End Cargo Group Code

/// Start Membership Api Group Code

class MembershipApiGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static MembershipListCall membershipListCall = MembershipListCall();
  static ReferredDriverListCall referredDriverListCall =
      ReferredDriverListCall();
  static MembershipSubscriptionCall membershipSubscriptionCall =
      MembershipSubscriptionCall();
  static MembershipPlanViewCall membershipPlanViewCall =
      MembershipPlanViewCall();
  static MemberShipUpdateDriverCall memberShipUpdateDriverCall =
      MemberShipUpdateDriverCall();
  static DriverMembershipExpiryCheckCall driverMembershipExpiryCheckCall =
      DriverMembershipExpiryCheckCall();
  static WalletListDriverCall walletListDriverCall = WalletListDriverCall();
}

class MembershipListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = MembershipApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Membership List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/membership_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? memberShipList(dynamic response) => getJsonField(
        response,
        r'''$.membership_table''',
        true,
      ) as List?;
}

class ReferredDriverListCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = MembershipApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Referred Driver List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/referred_driver_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? driverList(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master''',
        true,
      ) as List?;
}

class MembershipSubscriptionCall {
  Future<ApiCallResponse> call({
    String? description = '',
    double? discount,
    int? driverId,
    String? name = '',
    double? savings,
    String? validity = '',
    String? totalRide = '',
    double? price,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = MembershipApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId},
  "name": "${name}",
  "savings": ${savings},
  "price": ${price},
  "description": "${description}",
  "discount": ${discount},
  "validity": "${validity}",
  "total_ride": "${totalRide}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Membership Subscription',
      apiUrl: '${baseUrl}${graphurl}/api/rest/membership_post_in_driver',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class MembershipPlanViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? planId,
    String? graphurl = '',
  }) async {
    final baseUrl = MembershipApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Membership Plan View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/membership_plan_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'plan_id': planId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic validity(dynamic response) => getJsonField(
        response,
        r'''$.membership_table[:].validity''',
      );
  dynamic totalRide(dynamic response) => getJsonField(
        response,
        r'''$.membership_table[:].total_ride''',
      );
  dynamic savings(dynamic response) => getJsonField(
        response,
        r'''$.membership_table[:].savings''',
      );
  dynamic price(dynamic response) => getJsonField(
        response,
        r'''$.membership_table[:].price''',
      );
  dynamic planName(dynamic response) => getJsonField(
        response,
        r'''$.membership_table[:].name''',
      );
  dynamic pLanId(dynamic response) => getJsonField(
        response,
        r'''$.membership_table[:].id''',
      );
  dynamic discount(dynamic response) => getJsonField(
        response,
        r'''$.membership_table[:].discount''',
      );
  int? description(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.membership_table[:].description''',
      ));
}

class MemberShipUpdateDriverCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    int? membershipId,
    String? graphurl = '',
  }) async {
    final baseUrl = MembershipApiGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"driver_id":${driverId},
"membership_id":  ${membershipId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Member Ship Update Driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/membership_update_in_driver',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverMembershipExpiryCheckCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = MembershipApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Membership Expiry Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_membership_expiry_check',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic nmae(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].membership_table.name''',
      );
  dynamic validity(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].validity''',
      );
  dynamic ride(dynamic response) => getJsonField(
        response,
        r'''$.vb_driver_master[:].total_ride''',
      );
}

class WalletListDriverCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = MembershipApiGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Wallet List Driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/wallet_group_by',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? walletTran(dynamic response) => getJsonField(
        response,
        r'''$.WalletTransaction.result.message''',
        true,
      ) as List?;
}

/// End Membership Api Group Code

/// Start Help And Support Group Code

class HelpAndSupportGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static CreateHelpDriverCall createHelpDriverCall = CreateHelpDriverCall();
  static HelpChatPostCall helpChatPostCall = HelpChatPostCall();
  static QuickChatBookingTypeCall quickChatBookingTypeCall =
      QuickChatBookingTypeCall();
  static GetHelpDeskChannelCall getHelpDeskChannelCall =
      GetHelpDeskChannelCall();
  static QuickChatViewCall quickChatViewCall = QuickChatViewCall();
  static NegotitaionChatCall negotitaionChatCall = NegotitaionChatCall();
  static MailChannelPartnerStatusCountCall mailChannelPartnerStatusCountCall =
      MailChannelPartnerStatusCountCall();
}

class CreateHelpDriverCall {
  Future<ApiCallResponse> call({
    String? issue = '',
    int? driverId,
    String? personEmail = '',
    String? userType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = HelpAndSupportGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "issue": "${issue}",
"driver_id": ${driverId},
"person_email": "${personEmail}",
"user_type": "${userType}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Create Help Driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/create_driver_helpdesk',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic id(dynamic response) => getJsonField(
        response,
        r'''$.insert_helpdesk_ticket.returning[:].id''',
      );
}

class HelpChatPostCall {
  Future<ApiCallResponse> call({
    int? mailChannelId,
    int? partnerId,
    String? body = '',
    String? emailFrom = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = HelpAndSupportGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"mail_channel_id": ${mailChannelId},
"partner_id": ${partnerId},
"body": "${body}",
"email_from": "${emailFrom}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Help Chat Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/chat_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class QuickChatBookingTypeCall {
  Future<ApiCallResponse> call({
    String? question = '',
    String? graphurl = '',
  }) async {
    final baseUrl = HelpAndSupportGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Quick Chat Booking Type',
      apiUrl: '${baseUrl}${graphurl}/api/rest/quickchat_booking_type',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'question': question,
        'user_type': "driver",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? ridetype(dynamic response) => getJsonField(
        response,
        r'''$.ride_quickchat''',
        true,
      ) as List?;
}

class GetHelpDeskChannelCall {
  Future<ApiCallResponse> call({
    int? ticketId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = HelpAndSupportGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Help Desk Channel',
      apiUrl: '${baseUrl}${graphurl}/api/rest/get_helpdesk_channel',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'ticket_id': ticketId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.mail_channel[:].id''',
      ));
}

class QuickChatViewCall {
  Future<ApiCallResponse> call({
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = HelpAndSupportGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Quick Chat View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/quickchat_view',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic des(dynamic response) => getJsonField(
        response,
        r'''$.ride_quickchat[:].description''',
      );
}

class NegotitaionChatCall {
  Future<ApiCallResponse> call({
    int? bidLineId,
    int? bookingId,
    String? message = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = HelpAndSupportGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "bid_line_id": ${bidLineId},
  "booking_id": ${bookingId},
  "user_type": "driver",
  "message": "${message}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Negotitaion Chat',
      apiUrl: '${baseUrl}${graphurl}/api/rest/negotiate_post',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class MailChannelPartnerStatusCountCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? partnerId,
    String? graphurl = '',
  }) async {
    final baseUrl = HelpAndSupportGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Mail Channel Partner Status Count',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/mail_channel_partner_status_count',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'partner_id': partnerId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.mail_channel_partner_aggregate.aggregate.count''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.mail_channel_partner[:].mail_channel.helpdesk_ticket.id''',
      ));
}

/// End Help And Support Group Code

/// Start Driver Document Group Code

class DriverDocumentGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static DocumentLicenseCall documentLicenseCall = DocumentLicenseCall();
  static DocumentRcBookCall documentRcBookCall = DocumentRcBookCall();
  static DriverDocumentInsuranceCall driverDocumentInsuranceCall =
      DriverDocumentInsuranceCall();
  static DriverDocumentNumberPlateCall driverDocumentNumberPlateCall =
      DriverDocumentNumberPlateCall();
  static DriverDocumentProfilePhotoCall driverDocumentProfilePhotoCall =
      DriverDocumentProfilePhotoCall();
  static DriverDocumentVehiclePhotoCall driverDocumentVehiclePhotoCall =
      DriverDocumentVehiclePhotoCall();
  static DriverDocumentFitnessCertificateCall
      driverDocumentFitnessCertificateCall =
      DriverDocumentFitnessCertificateCall();
  static DriverDocumentPollutionCertificateCall
      driverDocumentPollutionCertificateCall =
      DriverDocumentPollutionCertificateCall();
  static DriverDocumentPermitBookCall driverDocumentPermitBookCall =
      DriverDocumentPermitBookCall();
  static DriverPersonalDocumentCall driverPersonalDocumentCall =
      DriverPersonalDocumentCall();
  static DriverBankBookUpdateCall driverBankBookUpdateCall =
      DriverBankBookUpdateCall();
  static UpdateDriverAadharIsuploadCall updateDriverAadharIsuploadCall =
      UpdateDriverAadharIsuploadCall();
  static UpdateOwnerAadharIsuploadCall updateOwnerAadharIsuploadCall =
      UpdateOwnerAadharIsuploadCall();
  static AadharBackImageDriverUpdateCall aadharBackImageDriverUpdateCall =
      AadharBackImageDriverUpdateCall();
  static AadharBackImageOwnerUpdateCall aadharBackImageOwnerUpdateCall =
      AadharBackImageOwnerUpdateCall();
  static CheckLicenceExistCall checkLicenceExistCall = CheckLicenceExistCall();
  static CheckAadhaarExistCall checkAadhaarExistCall = CheckAadhaarExistCall();
  static UpdateOwnerAadharCall updateOwnerAadharCall = UpdateOwnerAadharCall();
}

class DocumentLicenseCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Document License',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_license',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? licenseFrontId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  int? licenseBackId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1]..driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? licenceFrontSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
  bool? licenceBackSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].attachment_success''',
      ));
  String? licenseExpireDate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].license_expiry_date''',
      ));
  String? licenseNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].license_number''',
      ));
}

class DocumentRcBookCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Document RcBook',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_rcbook',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? rCBookFrontId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0]..driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  int? rCBookBackId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1]..driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? rCBookFrontSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
  bool? rCBookBackSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[1].attachment_success''',
      ));
  String? rcBookNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_book_number''',
      ));
  String? rcBookNumberCargo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].rc_book_number_cargo''',
      ));
}

class DriverDocumentInsuranceCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Insurance',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_insurance',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? insuranceId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0]..driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? insuranceSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
  String? insuranceexpirydate(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].insurance_expiry_date''',
      ));
  String? insuranceexpirydateCargo(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.vb_driver_master[:].insurance_expiry_date_cargo''',
      ));
}

class DriverDocumentNumberPlateCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Number Plate',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_number_plate',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? numberPlateId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0]..driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? numberPlateSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
}

class DriverDocumentProfilePhotoCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Profile Photo',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_profile_photo',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? photoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? photoSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
}

class DriverDocumentVehiclePhotoCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Vehicle Photo',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_vehicle_photo',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? photoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? photoSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
}

class DriverDocumentFitnessCertificateCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Fitness Certificate',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/driver_document_fitness_certificate',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? photoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? photoSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
}

class DriverDocumentPollutionCertificateCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Pollution Certificate',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/driver_document_pollution_certificate',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? photoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? photoSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
}

class DriverDocumentPermitBookCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? vehicleType = '',
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver Document Permit Book',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_document_permit_book',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_type': vehicleType,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? photoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].driver_attachment_ir_attachment_rels[0].ir_attachment_id''',
      ));
  bool? photoSuccess(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.vb_driver_master[:].driver_attachments[0].attachment_success''',
      ));
}

class DriverPersonalDocumentCall {
  Future<ApiCallResponse> call({
    int? driverId,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Personal Document',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_personal_document_info',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? registrationType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.registration_type''',
      ));
  String? driverstate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.driver_state''',
      ));
  String? aadarDriver(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.aadhar_card_driver_status''',
      ));
  String? aadarOwner(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.aadhar_card_owner_status''',
      ));
  String? bankBookStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.bank_pass_book_status''',
      ));
  String? pansts(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.pan_card_status''',
      ));
  String? isUploadDriverAadhar(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.is_upload_driver_aadhar''',
      ));
  String? isUploadOwnerAadhar(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.is_upload_owner_aadhar''',
      ));
  String? isUploadDriverAadharBack(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.is_upload_aadhar_driver_back''',
      ));
  String? isUploadOwnerAadharBack(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.is_upload_aadhar_owner_back''',
      ));
  String? aadharNo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.BankPassBookCheck.result.aadhar_number''',
      ));
}

class DriverBankBookUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? base64 = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "bank_pass_book": "${base64}",
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver BankBook Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/bank_passboook_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateDriverAadharIsuploadCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? isUploadAadharDriver = '',
    String? aadharNo = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "is_upload_aadhar_driver": "${isUploadAadharDriver}",
  "aadhar_no": "${aadharNo}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Driver Aadhar Isupload',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_driver_aadhar_is_upload',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateOwnerAadharIsuploadCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? isUploadAadharOwner = '',
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "is_upload_aadhar_owner": "${isUploadAadharOwner}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Owner Aadhar Isupload',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_owner_aadhar_is_upload',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AadharBackImageDriverUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? aadharImageOwnerBack = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "aadhar_image_owner_back": "${aadharImageOwnerBack}",
  "driver_id": ${driverId}

}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Aadhar Back Image Driver Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/aadhar_back_image_driver_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AadharBackImageOwnerUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? aadharImageDriverBack = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "aadhar_image_driver_back": "${aadharImageDriverBack}",
  "driver_id": ${driverId}

}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Aadhar Back Image Owner Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/aadhar_back_image_owner_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CheckLicenceExistCall {
  Future<ApiCallResponse> call({
    String? licenseNumber = '',
    String? graphurl = '',
    String? authToken = '',
    int? driverId,
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Check Licence Exist',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_licence_exist',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'license_number': licenseNumber,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master_aggregate.aggregate.count''',
      ));
}

class CheckAadhaarExistCall {
  Future<ApiCallResponse> call({
    String? aadharNo = '',
    String? graphurl = '',
    String? authToken = '',
    int? driverId,
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Check Aadhaar Exist ',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_aadhar_number_exist',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'aadhar_no': aadharNo,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vb_driver_master_aggregate.aggregate.count''',
      ));
}

class UpdateOwnerAadharCall {
  Future<ApiCallResponse> call({
    String? aadharNo = '',
    String? graphurl = '',
    String? authToken = '',
    int? id,
  }) async {
    final baseUrl = DriverDocumentGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
 "aadhar_no": "${aadharNo}",
  "id": ${id}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Owner Aadhar',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_owner_aadhar',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Driver Document Group Code

/// Start Outstation Group Code

class OutstationGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static OutstationBookingListCall outstationBookingListCall =
      OutstationBookingListCall();
  static OutstationCitySearchCall outstationCitySearchCall =
      OutstationCitySearchCall();
  static OutstationSendListCall outstationSendListCall =
      OutstationSendListCall();
  static OutstationConfirmListCall outstationConfirmListCall =
      OutstationConfirmListCall();
  static OutstationViewCall outstationViewCall = OutstationViewCall();
  static OutstationDriverAmountUpdateCall outstationDriverAmountUpdateCall =
      OutstationDriverAmountUpdateCall();
  static OutstationDriverLinesInsertCall outstationDriverLinesInsertCall =
      OutstationDriverLinesInsertCall();
  static OutstationBidListCall outstationBidListCall = OutstationBidListCall();
  static UpdateOutstationStatusReadyToRideCall
      updateOutstationStatusReadyToRideCall =
      UpdateOutstationStatusReadyToRideCall();
  static UpdateOutstationStatusReachedCall updateOutstationStatusReachedCall =
      UpdateOutstationStatusReachedCall();
  static OutstationCheckOTPCall outstationCheckOTPCall =
      OutstationCheckOTPCall();
  static UpdateOutstationStatusTransitCall updateOutstationStatusTransitCall =
      UpdateOutstationStatusTransitCall();
  static UpdateOutstationStatusCompleteCall updateOutstationStatusCompleteCall =
      UpdateOutstationStatusCompleteCall();
  static OutstationStatusPaidChangeCall outstationStatusPaidChangeCall =
      OutstationStatusPaidChangeCall();
  static OutstationCancelWithReasonCall outstationCancelWithReasonCall =
      OutstationCancelWithReasonCall();
  static OutstationBidsTransCall outstationBidsTransCall =
      OutstationBidsTransCall();
  static DriverOutstationUpdateCall driverOutstationUpdateCall =
      DriverOutstationUpdateCall();
  static OutstationHistoryListCall outstationHistoryListCall =
      OutstationHistoryListCall();
  static DriverScratchUpdateCall driverScratchUpdateCall =
      DriverScratchUpdateCall();
  static DriverScratchCall driverScratchCall = DriverScratchCall();
  static ScratchCardLinesLiewCall scratchCardLinesLiewCall =
      ScratchCardLinesLiewCall();
  static ScratchActiveDriverCall scratchActiveDriverCall =
      ScratchActiveDriverCall();
  static OutstationDailyEarningCall outstationDailyEarningCall =
      OutstationDailyEarningCall();
  static OutstationBookingStatusCountCall outstationBookingStatusCountCall =
      OutstationBookingStatusCountCall();
}

class OutstationBookingListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cityId,
    int? driverIdNotIn,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Booking List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/out_station_booking_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'city_id': cityId,
        'driver_id_not_in': driverIdNotIn,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? outstationList(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking''',
        true,
      ) as List?;
}

class OutstationCitySearchCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? cityName = '',
    int? limit,
    int? offset,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation City Search',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_city_search',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'city_name': cityName,
        'limit': limit,
        'offset': offset,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? outstationCitySearch(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking''',
        true,
      ) as List?;
}

class OutstationSendListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Send List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_send_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? outstationSendList(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking''',
        true,
      ) as List?;
}

class OutstationConfirmListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Confirm List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_confirm_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? outstationConfirmList(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking''',
        true,
      ) as List?;
}

class OutstationViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstaionBookingId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_book_view_driver',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'outstaion_booking_id': outstaionBookingId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? pickup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].pickup_location''',
      ));
  String? drop(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].drop_location''',
      ));
  String? tripType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].trip_type''',
      ));
  String? totalHours(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].total_hours''',
      ));
  String? seqNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].out_seq''',
      ));
  double? km(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.out_station_booking[:].km''',
      ));
  String? tripStart(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].leave_on''',
      ));
  String? tripEnd(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].return_by''',
      ));
  int? minBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].min_bid_amount''',
      ));
  int? maxBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].max_bid_amount''',
      ));
  String? startTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].start_time''',
      ));
  String? endTime(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].end_time''',
      ));
  String? bookingDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].create_date''',
      ));
  int? baseFare(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].base_fare''',
      ));
  int? customerOffer(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].customer_offer_price''',
      ));
  int? finalPrice(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].lock_price''',
      ));
  int? price(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].price''',
      ));
  String? paymentStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].payment_status''',
      ));
  String? paymentMode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].payment_mode''',
      ));
  int? donation(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].donation_amount''',
      ));
  String? rating(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].overall_rating''',
      ));
  String? bookingStatus(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].booking_status''',
      ));
  String? vehiclecategory(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].vehicle_category.category_name''',
      ));
  String? vehicleType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].vehicle_type.name''',
      ));
  int? bidCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].TotalRequest.aggregate.count''',
      ));
  int? driverTranscationid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].out_station_prices[:].id''',
      ));
  int? yourAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].out_station_prices[:].amount''',
      ));
  int? statusRequest(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].StatusReqeust.aggregate.count''',
      ));
  int? sentstatus(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].SentCount.aggregate.count''',
      ));
  int? coupon(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].coupon_applied_price''',
      ));
  String? pickLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].pick_latitude''',
      ));
  String? pickLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].pick_longitude''',
      ));
  String? destLatitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].dest_latitude''',
      ));
  String? destLongitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].dest_longitude''',
      ));
  int? walletReductionAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].vb_driver_master.wallet_wallets[:].wallet_transaction_lines[0].debit_price''',
      ));
}

class OutstationDriverAmountUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? transId,
    double? amount,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "trans_id": ${transId},
  "amount": ${amount}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Driver Amount Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_driver_amount_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OutstationDriverLinesInsertCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    double? amount,
    int? driverId,
    String? km = '',
    int? outStationBookingId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "amount": ${amount},
  "driver_id": ${driverId},
  "km": "${km}",
  "out_station_booking_id": ${outStationBookingId},
  "request_status":"yes"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Driver Lines Insert',
      apiUrl: '${baseUrl}${graphurl}/api/rest/out_station_driver_lines_insert',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OutstationBidListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstaionBookingId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Bid List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_bid_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'outstaion_booking_id': outstaionBookingId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? outstationSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].out_seq''',
      ));
  int? customerOffer(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].customer_offer_price''',
      ));
  List? outstationPriceList(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking[:].out_station_prices''',
        true,
      ) as List?;
  int? km(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].km''',
      ));
  int? minBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].min_bid_amount''',
      ));
  int? maxBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].max_bid_amount''',
      ));
  int? baseFAre(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].base_fare''',
      ));
  String? userSeq(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.out_station_booking[:].user_master.user_seq''',
      ));
  int? currentTransAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].currTran[:].amount''',
      ));
  List? curentTransList(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking[:].currTran''',
        true,
      ) as List?;
  int? currentTransId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].currTran[:].id''',
      ));
}

class UpdateOutstationStatusReadyToRideCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "outstation_id": ${outstationId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Outstation Status Ready To Ride',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/update_outstation_status_ready_to_ride',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateOutstationStatusReachedCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "outstation_id": ${outstationId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Outstation Status Reached',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_outstation_status_reached',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OutstationCheckOTPCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    int? otp,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Check OTP',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_check_otp',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'outstation_id': outstationId,
        'otp': otp,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking_aggregate.aggregate.count''',
      ));
}

class UpdateOutstationStatusTransitCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "outstation_id": ${outstationId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Outstation Status transit',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_outstation_status_transit',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateOutstationStatusCompleteCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "outstation_id": ${outstationId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Outstation Status Complete',
      apiUrl:
          '${baseUrl}${graphurl}/api/rest/update_outstation_status_complete',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OutstationStatusPaidChangeCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    String? paymentMode = '',
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "outstation_id": ${outstationId},
  "payment_mode": "${paymentMode}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Status Paid Change',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_status_paid_change',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OutstationCancelWithReasonCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    String? cancelBy = '',
    int? cancelReasonId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "outstation_id": ${outstationId},
  "cancel_by": "${cancelBy}",
"cancel_reason_id": ${cancelReasonId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Cancel With Reason',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_cancel_with_reason',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OutstationBidsTransCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? outstationId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Bids Trans',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_bids_trans',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'outstation_id': outstationId,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? currentDriverBidAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.currdriverBiding[:].amount''',
      ));
  List<int>? amountList(dynamic response) => (getJsonField(
        response,
        r'''$.out_station_price[:].amount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? transIdList(dynamic response) => (getJsonField(
        response,
        r'''$.out_station_price[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class DriverOutstationUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Outstation Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_outstation_update',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OutstationHistoryListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation History List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/outstation_driver_list',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? outstationListId(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking''',
        true,
      ) as List?;
}

class DriverScratchUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    int? scratchType,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"id": ${id},
"scratch_type": ${scratchType}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Scratch Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_scratch_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.update_vb_driver_master.returning[:].name''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.update_vb_driver_master.returning[:].id''',
      ));
}

class DriverScratchCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_id": ${driverId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Driver Scratch',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_scratch',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.ScratchCard.result.message''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.ScratchCard.result.status''',
      ));
}

class ScratchCardLinesLiewCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Scratch Card Lines Liew',
      apiUrl: '${baseUrl}${graphurl}/api/rest/scratch_card_lines_liew',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? desc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.scratch_card_lines[:].description''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.scratch_card_lines[:].id''',
      ));
}

class ScratchActiveDriverCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
    bool? inActive,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "id": ${id},
  "in_active": ${inActive}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Scratch Active Driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/scratch_active_driver',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? desc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.scratch_card_lines[:].description''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.scratch_card_lines[:].id''',
      ));
}

class OutstationDailyEarningCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? startDate = '',
    String? endDate = '',
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Daily Earning',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_outstation_daily_earning',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
        'start_date': startDate,
        'end_date': endDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? totalCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking_aggregate.aggregate.count''',
      ));
  int? totalAmount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking_aggregate.nodes[:].price''',
      ));
  List? outstationEarnList(dynamic response) => getJsonField(
        response,
        r'''$.out_station_booking_aggregate.nodes''',
        true,
      ) as List?;
}

class OutstationBookingStatusCountCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = OutstationGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Outstation Booking Status Count',
      apiUrl: '${baseUrl}${graphurl}/api/rest/out_station_booking_status_count',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking_aggregate.aggregate.count''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.out_station_booking[:].id''',
      ));
}

/// End Outstation Group Code

/// Start SOS Group Code

class SosGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static SOSListCall sOSListCall = SOSListCall();
  static SOSContentTypeGetCall sOSContentTypeGetCall = SOSContentTypeGetCall();
  static SOSContactViewCall sOSContactViewCall = SOSContactViewCall();
  static SOSGetShareLinkCall sOSGetShareLinkCall = SOSGetShareLinkCall();
  static SOSContactPostCall sOSContactPostCall = SOSContactPostCall();
  static SOSExistDriverCheckCall sOSExistDriverCheckCall =
      SOSExistDriverCheckCall();
  static SOSUpdateCall sOSUpdateCall = SOSUpdateCall();
  static SOSDeleteCall sOSDeleteCall = SOSDeleteCall();
  static SOSUpdateTypeCall sOSUpdateTypeCall = SOSUpdateTypeCall();
}

class SOSListCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverMasterId,
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'SOS List',
      apiUrl: '${baseUrl}${graphurl}/api/rest/sos_contact_list_driver',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'driver_master_id': driverMasterId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.sos_master_aggregate.aggregate.count''',
      ));
}

class SOSContentTypeGetCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'SOS Content type get',
      apiUrl: '${baseUrl}${graphurl}/api/rest/content_type_get',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'type_users': "driver",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
  String? content(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.content_type[:].content''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.content_type[:].id''',
      ));
}

class SOSContactViewCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'SOS Contact View',
      apiUrl: '${baseUrl}${graphurl}/api/rest/sos_contact_view',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.sos_master[:].id''',
      ));
  String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sos_master[:].name''',
      ));
  String? phone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.sos_master[:].phone_number''',
      ));
}

class SOSGetShareLinkCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? type = '',
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'SOS get share link',
      apiUrl: '${baseUrl}${graphurl}/api/rest/get_share_link',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'type': type,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? link(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.share_link[:].name''',
      ));
  String? content(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.share_link[:].content''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.share_link[:].id''',
      ));
}

class SOSContactPostCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? driverMasterId,
    String? name = '',
    String? phoneNumber = '',
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "driver_master_id": ${driverMasterId},
  "name": "${name}",
  "phone_number": "${phoneNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SOS Contact Post',
      apiUrl: '${baseUrl}${graphurl}/api/rest/sos_contact_post_driver',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
}

class SOSExistDriverCheckCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? phoneNumber = '',
    int? driverMasterId,
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "phone_number": "${phoneNumber}",
  "driver_master_id": ${driverMasterId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SOS Exist Driver Check',
      apiUrl: '${baseUrl}${graphurl}/api/rest/sos_exist_check_driver',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.sos_master_aggregate.aggregate.count''',
      ));
  int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.sos_master[:].id''',
      ));
}

class SOSUpdateCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    int? name,
    String? phoneNumber = '',
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"id": ${id},
"name": "${name}",
"phone_number": "${phoneNumber}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SOS Update',
      apiUrl: '${baseUrl}${graphurl}/api/rest/sos_contact_update',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
}

class SOSDeleteCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"id": ${id}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SOS Delete',
      apiUrl: '${baseUrl}${graphurl}/api/rest/delete_sos_contact_list',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
}

class SOSUpdateTypeCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? bookingId,
    String? raisedSosRequestDriver = '',
    String? graphurl = '',
  }) async {
    final baseUrl = SosGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
"booking_id": ${bookingId},
"raised_sos_request_driver": "${raisedSosRequestDriver}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SOS update type',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_sos_type_driver',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? master(dynamic response) => getJsonField(
        response,
        r'''$.sos_master''',
        true,
      ) as List?;
}

/// End SOS Group Code

/// Start New Cargo Booking Group Code

class NewCargoBookingGroup {
  static String getBaseUrl() => 'https://';
  static Map<String, String> headers = {};
  static UpdateCargoRingStatsCall updateCargoRingStatsCall =
      UpdateCargoRingStatsCall();
  static GetCargoBookingWithIdCall getCargoBookingWithIdCall =
      GetCargoBookingWithIdCall();
  static CheckVehicleExistWithDriverCall checkVehicleExistWithDriverCall =
      CheckVehicleExistWithDriverCall();
  static UpdateVehicleNumberCall updateVehicleNumberCall =
      UpdateVehicleNumberCall();
  static DriverSOSCall driverSOSCall = DriverSOSCall();
}

class UpdateCargoRingStatsCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? transId,
    int? bookingId,
    String? graphurl = '',
  }) async {
    final baseUrl = NewCargoBookingGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "trans_id": ${transId},
  "booking_id": ${bookingId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Cargo Ring Stats',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_cargo_ring_status',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetCargoBookingWithIdCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? cargoBookingId,
    int? driverId,
    String? graphurl = '',
  }) async {
    final baseUrl = NewCargoBookingGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Cargo Booking With Id',
      apiUrl: '${baseUrl}${graphurl}/api/rest/get_cargo_booking_with_id',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'cargo_booking_id': cargoBookingId,
        'driverId': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic cargoBooking(dynamic response) => getJsonField(
        response,
        r'''$.cargo_booking[0]''',
      );
}

class CheckVehicleExistWithDriverCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
    String? vehicleNumber = '',
    int? driverId,
  }) async {
    final baseUrl = NewCargoBookingGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'check Vehicle Exist With driver',
      apiUrl: '${baseUrl}${graphurl}/api/rest/check_vehicle_exist_with_driver',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'vehicle_number': vehicleNumber,
        'driver_id': driverId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_master_aggregate.aggregate.count''',
      ));
  int? vehicleId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.vehicle_master[:].id''',
      ));
}

class UpdateVehicleNumberCall {
  Future<ApiCallResponse> call({
    int? vehicleId,
    int? vehicletypeId,
    int? year,
    String? number = '',
    bool? cargoBoolean,
    bool? rideBoolean,
    String? color = '',
    int? bodyTypeId,
    int? bookingType,
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = NewCargoBookingGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "vehicle_id": ${vehicleId},
  "vehicletype_id": ${vehicletypeId},
  "year": ${year},
  "number": "${number}",
  "cargo_boolean": ${cargoBoolean},
  "ride_boolean": ${rideBoolean},
  "color": "${color}",
  "body_type_id": ${bodyTypeId},
  "booking_type": ${bookingType}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Vehicle Number',
      apiUrl: '${baseUrl}${graphurl}/api/rest/update_driver_vehicle',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DriverSOSCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    String? graphurl = '',
  }) async {
    final baseUrl = NewCargoBookingGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Driver SOS',
      apiUrl: '${baseUrl}${graphurl}/api/rest/driver_sos',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? sos(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.km_set[:].driver_sos_number''',
      ));
}

/// End New Cargo Booking Group Code

/// Start Place Group Code

class PlaceGroup {
  static String getBaseUrl() => 'https://location.semja.in/';
  static Map<String, String> headers = {};
  static PlaceDetailsCall placeDetailsCall = PlaceDetailsCall();
}

class PlaceDetailsCall {
  Future<ApiCallResponse> call({
    String? placeId = '',
  }) async {
    final baseUrl = PlaceGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Place Details',
      apiUrl: '${baseUrl}place_details',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'place_id': placeId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  double? lat(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.business_details.latitude''',
      ));
  double? lon(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.business_details.longitude''',
      ));
}

/// End Place Group Code

class ChangeLanguageCall {
  static Future<ApiCallResponse> call({
    String? input = '',
    String? key = 'AIzaSyDyN6xCNA_t1eFVCrCHHSA5wlFcaPWqTzw',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Change Language',
      apiUrl:
          'https://translation.googleapis.com/language/translate/v2?q=${input}&source=en&target=ta&key=${key}',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'input': input,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? translate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.translations[:].translatedText''',
      ));
}

class AutoCompleteFormCall {
  static Future<ApiCallResponse> call({
    String? input = '',
    double? latitude,
    double? longitude,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Auto complete form',
      apiUrl: 'https://location.semja.in/auto_complete_from',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'query': input,
        'user_lat': latitude,
        'user_lon': longitude,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? data(dynamic response) => getJsonField(
        response,
        r'''$.business_details''',
        true,
      ) as List?;
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
