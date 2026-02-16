import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _authtoken = prefs.getString('ff_authtoken') ?? _authtoken;
    });
    _safeInit(() {
      _userid = prefs.getInt('ff_userid') ?? _userid;
    });
    _safeInit(() {
      _username = prefs.getString('ff_username') ?? _username;
    });
    _safeInit(() {
      _email = prefs.getString('ff_email') ?? _email;
    });
    _safeInit(() {
      _partnerid = prefs.getInt('ff_partnerid') ?? _partnerid;
    });
    _safeInit(() {
      _usertype = prefs.getString('ff_usertype') ?? _usertype;
    });
    _safeInit(() {
      _OnboardScreen = prefs.getBool('ff_OnboardScreen') ?? _OnboardScreen;
    });
    _safeInit(() {
      _DriverId = prefs.getInt('ff_DriverId') ?? _DriverId;
    });
    _safeInit(() {
      _progressPage = prefs.getString('ff_progressPage') ?? _progressPage;
    });
    _safeInit(() {
      _Connected = prefs.getBool('ff_Connected') ?? _Connected;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_oldLocation')) {
        try {
          _oldLocation = jsonDecode(prefs.getString('ff_oldLocation') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _mobilenumber = prefs.getString('ff_mobilenumber') ?? _mobilenumber;
    });
    _safeInit(() {
      _amountsymbol = prefs.getString('ff_amountsymbol') ?? _amountsymbol;
    });
    _safeInit(() {
      _driverStatus = prefs.getBool('ff_driverStatus') ?? _driverStatus;
    });
    _safeInit(() {
      _rideOrCargo = prefs.getString('ff_rideOrCargo') ?? _rideOrCargo;
    });
    _safeInit(() {
      _isCargo = prefs.getBool('ff_isCargo') ?? _isCargo;
    });
    _safeInit(() {
      _isRide = prefs.getBool('ff_isRide') ?? _isRide;
    });
    _safeInit(() {
      _mapInteraction = prefs.getBool('ff_mapInteraction') ?? _mapInteraction;
    });
    _safeInit(() {
      _profileImagePath =
          prefs.getString('ff_profileImagePath') ?? _profileImagePath;
    });
    _safeInit(() {
      _bookingRequestList =
          prefs.getStringList('ff_bookingRequestList')?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _bookingRequestList;
    });
    _safeInit(() {
      _bookingOutstationRequestList =
          prefs.getStringList('ff_bookingOutstationRequestList')?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _bookingOutstationRequestList;
    });
    _safeInit(() {
      _profileBase64 = prefs.getString('ff_profileBase64') ?? _profileBase64;
    });
    _safeInit(() {
      _bookingConversationSubscription =
          prefs.getStringList('ff_bookingConversationSubscription')?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _bookingConversationSubscription;
    });
    _safeInit(() {
      _canSendRideOfferAgain =
          prefs.getBool('ff_canSendRideOfferAgain') ?? _canSendRideOfferAgain;
    });
    _safeInit(() {
      _ifDriverEngaged =
          prefs.getBool('ff_ifDriverEngaged') ?? _ifDriverEngaged;
    });
    _safeInit(() {
      _oneSignalUserId = prefs.getInt('ff_oneSignalUserId') ?? _oneSignalUserId;
    });
    _safeInit(() {
      _customerBidingOffer =
          prefs.getInt('ff_customerBidingOffer') ?? _customerBidingOffer;
    });
    _safeInit(() {
      _language = prefs.getString('ff_language') ?? _language;
    });
    _safeInit(() {
      _OtherDriverBids = prefs.getStringList('ff_OtherDriverBids')?.map((x) {
            try {
              return jsonDecode(x);
            } catch (e) {
              print("Can't decode persisted json. Error: $e.");
              return {};
            }
          }).toList() ??
          _OtherDriverBids;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_registerStep2')) {
        try {
          _registerStep2 =
              jsonDecode(prefs.getString('ff_registerStep2') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _RideType = prefs.getString('ff_RideType') ?? _RideType;
    });
    _safeInit(() {
      _vehicleCategoryId =
          prefs.getInt('ff_vehicleCategoryId') ?? _vehicleCategoryId;
    });
    _safeInit(() {
      _OnesignalAppId = prefs.getString('ff_OnesignalAppId') ?? _OnesignalAppId;
    });
    _safeInit(() {
      _helpandsupportsubscription =
          prefs.getStringList('ff_helpandsupportsubscription')?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _helpandsupportsubscription;
    });
    _safeInit(() {
      _currentLocation =
          latLngFromString(prefs.getString('ff_currentLocation')) ??
              _currentLocation;
    });
    _safeInit(() {
      _Base64typeimage =
          prefs.getString('ff_Base64typeimage') ?? _Base64typeimage;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_DriverIncome')) {
        try {
          _DriverIncome = jsonDecode(prefs.getString('ff_DriverIncome') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _driverApproval = prefs.getBool('ff_driverApproval') ?? _driverApproval;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_Vehicleinfoedit')) {
        try {
          _Vehicleinfoedit =
              jsonDecode(prefs.getString('ff_Vehicleinfoedit') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_CityIDNAME')) {
        try {
          _CityIDNAME = jsonDecode(prefs.getString('ff_CityIDNAME') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _cargoVehicleType =
          prefs.getInt('ff_cargoVehicleType') ?? _cargoVehicleType;
    });
    _safeInit(() {
      _drivercargoapprove =
          prefs.getBool('ff_drivercargoapprove') ?? _drivercargoapprove;
    });
    _safeInit(() {
      _drivercargostatus =
          prefs.getBool('ff_drivercargostatus') ?? _drivercargostatus;
    });
    _safeInit(() {
      _DriverStateCheckNew =
          prefs.getString('ff_DriverStateCheckNew') ?? _DriverStateCheckNew;
    });
    _safeInit(() {
      _DriverStateCheckCargoNew =
          prefs.getString('ff_DriverStateCheckCargoNew') ??
              _DriverStateCheckCargoNew;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_updateLicence')) {
        try {
          _updateLicence =
              jsonDecode(prefs.getString('ff_updateLicence') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_CargoIncome')) {
        try {
          _CargoIncome = jsonDecode(prefs.getString('ff_CargoIncome') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_OutstationCity')) {
        try {
          _OutstationCity =
              jsonDecode(prefs.getString('ff_OutstationCity') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _RideTypeBookingId =
          prefs.getInt('ff_RideTypeBookingId') ?? _RideTypeBookingId;
    });
    _safeInit(() {
      _OutstationUpdate =
          prefs.getBool('ff_OutstationUpdate') ?? _OutstationUpdate;
    });
    _safeInit(() {
      _isLive = prefs.getBool('ff_isLive') ?? _isLive;
    });
    _safeInit(() {
      _backgroundSTS = prefs.getString('ff_backgroundSTS') ?? _backgroundSTS;
    });
    _safeInit(() {
      _dateAndTimePickLicence = prefs.containsKey('ff_dateAndTimePickLicence')
          ? DateTime.fromMillisecondsSinceEpoch(
              prefs.getInt('ff_dateAndTimePickLicence')!)
          : _dateAndTimePickLicence;
    });
    _safeInit(() {
      _cargoRequestList = prefs.getStringList('ff_cargoRequestList')?.map((x) {
            try {
              return jsonDecode(x);
            } catch (e) {
              print("Can't decode persisted json. Error: $e.");
              return {};
            }
          }).toList() ??
          _cargoRequestList;
    });
    _safeInit(() {
      _cargovehicleTypeList = prefs
              .getStringList('ff_cargovehicleTypeList')
              ?.map(int.parse)
              .toList() ??
          _cargovehicleTypeList;
    });
    _safeInit(() {
      _cargoVehicleTypeDriver =
          prefs.getInt('ff_cargoVehicleTypeDriver') ?? _cargoVehicleTypeDriver;
    });
    _safeInit(() {
      _rideNotAvaliable =
          prefs.getBool('ff_rideNotAvaliable') ?? _rideNotAvaliable;
    });
    _safeInit(() {
      _drivertrackduration =
          prefs.getInt('ff_drivertrackduration') ?? _drivertrackduration;
    });
    _safeInit(() {
      _Isdeviceinfoupdated =
          prefs.getBool('ff_Isdeviceinfoupdated') ?? _Isdeviceinfoupdated;
    });
    _safeInit(() {
      _FlutterUpgradeVersion =
          prefs.getString('ff_FlutterUpgradeVersion') ?? _FlutterUpgradeVersion;
    });
    _safeInit(() {
      _currentaddress = prefs.getString('ff_currentaddress') ?? _currentaddress;
    });
    _safeInit(() {
      _favcurrentaddress =
          prefs.getString('ff_favcurrentaddress') ?? _favcurrentaddress;
    });
    _safeInit(() {
      _favcurrentloaction =
          latLngFromString(prefs.getString('ff_favcurrentloaction')) ??
              _favcurrentloaction;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_cargolist')) {
        try {
          _cargolist = jsonDecode(prefs.getString('ff_cargolist') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _PickCurrentAddress =
          prefs.getString('ff_PickCurrentAddress') ?? _PickCurrentAddress;
    });
    _safeInit(() {
      _PickCurrentLocation =
          latLngFromString(prefs.getString('ff_PickCurrentLocation')) ??
              _PickCurrentLocation;
    });
    _safeInit(() {
      _PickDestinationAddress = prefs.getString('ff_PickDestinationAddress') ??
          _PickDestinationAddress;
    });
    _safeInit(() {
      _PickDestinationLocation =
          latLngFromString(prefs.getString('ff_PickDestinationLocation')) ??
              _PickDestinationLocation;
    });
    _safeInit(() {
      _PickUnloadingAddress =
          prefs.getString('ff_PickUnloadingAddress') ?? _PickUnloadingAddress;
    });
    _safeInit(() {
      _PickUnloadingLocation =
          latLngFromString(prefs.getString('ff_PickUnloadingLocation')) ??
              _PickUnloadingLocation;
    });
    _safeInit(() {
      _currentAddressSelection =
          prefs.getString('ff_currentAddressSelection') ??
              _currentAddressSelection;
    });
    _safeInit(() {
      _currentLocationSelection =
          latLngFromString(prefs.getString('ff_currentLocationSelection')) ??
              _currentLocationSelection;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _authtoken = '';
  String get authtoken => _authtoken;
  set authtoken(String value) {
    _authtoken = value;
    prefs.setString('ff_authtoken', value);
  }

  int _userid = 0;
  int get userid => _userid;
  set userid(int value) {
    _userid = value;
    prefs.setInt('ff_userid', value);
  }

  String _username = '';
  String get username => _username;
  set username(String value) {
    _username = value;
    prefs.setString('ff_username', value);
  }

  String _email = '';
  String get email => _email;
  set email(String value) {
    _email = value;
    prefs.setString('ff_email', value);
  }

  int _partnerid = 0;
  int get partnerid => _partnerid;
  set partnerid(int value) {
    _partnerid = value;
    prefs.setInt('ff_partnerid', value);
  }

  String _usertype = '';
  String get usertype => _usertype;
  set usertype(String value) {
    _usertype = value;
    prefs.setString('ff_usertype', value);
  }

  bool _OnboardScreen = false;
  bool get OnboardScreen => _OnboardScreen;
  set OnboardScreen(bool value) {
    _OnboardScreen = value;
    prefs.setBool('ff_OnboardScreen', value);
  }

  int _DriverId = 0;
  int get DriverId => _DriverId;
  set DriverId(int value) {
    _DriverId = value;
    prefs.setInt('ff_DriverId', value);
  }

  String _progressPage = '';
  String get progressPage => _progressPage;
  set progressPage(String value) {
    _progressPage = value;
    prefs.setString('ff_progressPage', value);
  }

  bool _Connected = false;
  bool get Connected => _Connected;
  set Connected(bool value) {
    _Connected = value;
    prefs.setBool('ff_Connected', value);
  }

  dynamic _oldLocation;
  dynamic get oldLocation => _oldLocation;
  set oldLocation(dynamic value) {
    _oldLocation = value;
    prefs.setString('ff_oldLocation', jsonEncode(value));
  }

  String _mobilenumber = '';
  String get mobilenumber => _mobilenumber;
  set mobilenumber(String value) {
    _mobilenumber = value;
    prefs.setString('ff_mobilenumber', value);
  }

  String _amountsymbol = '₹';
  String get amountsymbol => _amountsymbol;
  set amountsymbol(String value) {
    _amountsymbol = value;
    prefs.setString('ff_amountsymbol', value);
  }

  bool _driverStatus = false;
  bool get driverStatus => _driverStatus;
  set driverStatus(bool value) {
    _driverStatus = value;
    prefs.setBool('ff_driverStatus', value);
  }

  String _rideOrCargo = '';
  String get rideOrCargo => _rideOrCargo;
  set rideOrCargo(String value) {
    _rideOrCargo = value;
    prefs.setString('ff_rideOrCargo', value);
  }

  bool _isCargo = false;
  bool get isCargo => _isCargo;
  set isCargo(bool value) {
    _isCargo = value;
    prefs.setBool('ff_isCargo', value);
  }

  bool _isRide = false;
  bool get isRide => _isRide;
  set isRide(bool value) {
    _isRide = value;
    prefs.setBool('ff_isRide', value);
  }

  bool _mapInteraction = false;
  bool get mapInteraction => _mapInteraction;
  set mapInteraction(bool value) {
    _mapInteraction = value;
    prefs.setBool('ff_mapInteraction', value);
  }

  String _profileImagePath = '';
  String get profileImagePath => _profileImagePath;
  set profileImagePath(String value) {
    _profileImagePath = value;
    prefs.setString('ff_profileImagePath', value);
  }

  List<dynamic> _bookingRequestList = [];
  List<dynamic> get bookingRequestList => _bookingRequestList;
  set bookingRequestList(List<dynamic> value) {
    _bookingRequestList = value;
    prefs.setStringList(
        'ff_bookingRequestList', value.map((x) => jsonEncode(x)).toList());
  }

  void addToBookingRequestList(dynamic value) {
    bookingRequestList.add(value);
    prefs.setStringList('ff_bookingRequestList',
        _bookingRequestList.map((x) => jsonEncode(x)).toList());
  }

  void removeFromBookingRequestList(dynamic value) {
    bookingRequestList.remove(value);
    prefs.setStringList('ff_bookingRequestList',
        _bookingRequestList.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromBookingRequestList(int index) {
    bookingRequestList.removeAt(index);
    prefs.setStringList('ff_bookingRequestList',
        _bookingRequestList.map((x) => jsonEncode(x)).toList());
  }

  void updateBookingRequestListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    bookingRequestList[index] = updateFn(_bookingRequestList[index]);
    prefs.setStringList('ff_bookingRequestList',
        _bookingRequestList.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInBookingRequestList(int index, dynamic value) {
    bookingRequestList.insert(index, value);
    prefs.setStringList('ff_bookingRequestList',
        _bookingRequestList.map((x) => jsonEncode(x)).toList());
  }

  List<dynamic> _bookingOutstationRequestList = [];
  List<dynamic> get bookingOutstationRequestList =>
      _bookingOutstationRequestList;
  set bookingOutstationRequestList(List<dynamic> value) {
    _bookingOutstationRequestList = value;
    prefs.setStringList('ff_bookingOutstationRequestList',
        value.map((x) => jsonEncode(x)).toList());
  }

  void addToBookingOutstationRequestList(dynamic value) {
    bookingOutstationRequestList.add(value);
    prefs.setStringList('ff_bookingOutstationRequestList',
        _bookingOutstationRequestList.map((x) => jsonEncode(x)).toList());
  }

  void removeFromBookingOutstationRequestList(dynamic value) {
    bookingOutstationRequestList.remove(value);
    prefs.setStringList('ff_bookingOutstationRequestList',
        _bookingOutstationRequestList.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromBookingOutstationRequestList(int index) {
    bookingOutstationRequestList.removeAt(index);
    prefs.setStringList('ff_bookingOutstationRequestList',
        _bookingOutstationRequestList.map((x) => jsonEncode(x)).toList());
  }

  void updateBookingOutstationRequestListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    bookingOutstationRequestList[index] =
        updateFn(_bookingOutstationRequestList[index]);
    prefs.setStringList('ff_bookingOutstationRequestList',
        _bookingOutstationRequestList.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInBookingOutstationRequestList(int index, dynamic value) {
    bookingOutstationRequestList.insert(index, value);
    prefs.setStringList('ff_bookingOutstationRequestList',
        _bookingOutstationRequestList.map((x) => jsonEncode(x)).toList());
  }

  String _profileBase64 = '';
  String get profileBase64 => _profileBase64;
  set profileBase64(String value) {
    _profileBase64 = value;
    prefs.setString('ff_profileBase64', value);
  }

  List<dynamic> _bookingConversationSubscription = [];
  List<dynamic> get bookingConversationSubscription =>
      _bookingConversationSubscription;
  set bookingConversationSubscription(List<dynamic> value) {
    _bookingConversationSubscription = value;
    prefs.setStringList('ff_bookingConversationSubscription',
        value.map((x) => jsonEncode(x)).toList());
  }

  void addToBookingConversationSubscription(dynamic value) {
    bookingConversationSubscription.add(value);
    prefs.setStringList('ff_bookingConversationSubscription',
        _bookingConversationSubscription.map((x) => jsonEncode(x)).toList());
  }

  void removeFromBookingConversationSubscription(dynamic value) {
    bookingConversationSubscription.remove(value);
    prefs.setStringList('ff_bookingConversationSubscription',
        _bookingConversationSubscription.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromBookingConversationSubscription(int index) {
    bookingConversationSubscription.removeAt(index);
    prefs.setStringList('ff_bookingConversationSubscription',
        _bookingConversationSubscription.map((x) => jsonEncode(x)).toList());
  }

  void updateBookingConversationSubscriptionAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    bookingConversationSubscription[index] =
        updateFn(_bookingConversationSubscription[index]);
    prefs.setStringList('ff_bookingConversationSubscription',
        _bookingConversationSubscription.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInBookingConversationSubscription(
      int index, dynamic value) {
    bookingConversationSubscription.insert(index, value);
    prefs.setStringList('ff_bookingConversationSubscription',
        _bookingConversationSubscription.map((x) => jsonEncode(x)).toList());
  }

  bool _canSendRideOfferAgain = false;
  bool get canSendRideOfferAgain => _canSendRideOfferAgain;
  set canSendRideOfferAgain(bool value) {
    _canSendRideOfferAgain = value;
    prefs.setBool('ff_canSendRideOfferAgain', value);
  }

  bool _ifDriverEngaged = false;
  bool get ifDriverEngaged => _ifDriverEngaged;
  set ifDriverEngaged(bool value) {
    _ifDriverEngaged = value;
    prefs.setBool('ff_ifDriverEngaged', value);
  }

  int _oneSignalUserId = 0;
  int get oneSignalUserId => _oneSignalUserId;
  set oneSignalUserId(int value) {
    _oneSignalUserId = value;
    prefs.setInt('ff_oneSignalUserId', value);
  }

  int _customerBidingOffer = 0;
  int get customerBidingOffer => _customerBidingOffer;
  set customerBidingOffer(int value) {
    _customerBidingOffer = value;
    prefs.setInt('ff_customerBidingOffer', value);
  }

  String _language = '';
  String get language => _language;
  set language(String value) {
    _language = value;
    prefs.setString('ff_language', value);
  }

  List<dynamic> _OtherDriverBids = [];
  List<dynamic> get OtherDriverBids => _OtherDriverBids;
  set OtherDriverBids(List<dynamic> value) {
    _OtherDriverBids = value;
    prefs.setStringList(
        'ff_OtherDriverBids', value.map((x) => jsonEncode(x)).toList());
  }

  void addToOtherDriverBids(dynamic value) {
    OtherDriverBids.add(value);
    prefs.setStringList('ff_OtherDriverBids',
        _OtherDriverBids.map((x) => jsonEncode(x)).toList());
  }

  void removeFromOtherDriverBids(dynamic value) {
    OtherDriverBids.remove(value);
    prefs.setStringList('ff_OtherDriverBids',
        _OtherDriverBids.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromOtherDriverBids(int index) {
    OtherDriverBids.removeAt(index);
    prefs.setStringList('ff_OtherDriverBids',
        _OtherDriverBids.map((x) => jsonEncode(x)).toList());
  }

  void updateOtherDriverBidsAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    OtherDriverBids[index] = updateFn(_OtherDriverBids[index]);
    prefs.setStringList('ff_OtherDriverBids',
        _OtherDriverBids.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInOtherDriverBids(int index, dynamic value) {
    OtherDriverBids.insert(index, value);
    prefs.setStringList('ff_OtherDriverBids',
        _OtherDriverBids.map((x) => jsonEncode(x)).toList());
  }

  dynamic _registerStep2;
  dynamic get registerStep2 => _registerStep2;
  set registerStep2(dynamic value) {
    _registerStep2 = value;
    prefs.setString('ff_registerStep2', jsonEncode(value));
  }

  String _RideType = 'Ride';
  String get RideType => _RideType;
  set RideType(String value) {
    _RideType = value;
    prefs.setString('ff_RideType', value);
  }

  int _vehicleCategoryId = 0;
  int get vehicleCategoryId => _vehicleCategoryId;
  set vehicleCategoryId(int value) {
    _vehicleCategoryId = value;
    prefs.setInt('ff_vehicleCategoryId', value);
  }

  String _cropedBase64 = '';
  String get cropedBase64 => _cropedBase64;
  set cropedBase64(String value) {
    _cropedBase64 = value;
  }

  int _kafkaUpdate = 0;
  int get kafkaUpdate => _kafkaUpdate;
  set kafkaUpdate(int value) {
    _kafkaUpdate = value;
  }

  String _OnesignalAppId = '';
  String get OnesignalAppId => _OnesignalAppId;
  set OnesignalAppId(String value) {
    _OnesignalAppId = value;
    prefs.setString('ff_OnesignalAppId', value);
  }

  String _rideReachTime = '';
  String get rideReachTime => _rideReachTime;
  set rideReachTime(String value) {
    _rideReachTime = value;
  }

  List<dynamic> _helpandsupportsubscription = [];
  List<dynamic> get helpandsupportsubscription => _helpandsupportsubscription;
  set helpandsupportsubscription(List<dynamic> value) {
    _helpandsupportsubscription = value;
    prefs.setStringList('ff_helpandsupportsubscription',
        value.map((x) => jsonEncode(x)).toList());
  }

  void addToHelpandsupportsubscription(dynamic value) {
    helpandsupportsubscription.add(value);
    prefs.setStringList('ff_helpandsupportsubscription',
        _helpandsupportsubscription.map((x) => jsonEncode(x)).toList());
  }

  void removeFromHelpandsupportsubscription(dynamic value) {
    helpandsupportsubscription.remove(value);
    prefs.setStringList('ff_helpandsupportsubscription',
        _helpandsupportsubscription.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromHelpandsupportsubscription(int index) {
    helpandsupportsubscription.removeAt(index);
    prefs.setStringList('ff_helpandsupportsubscription',
        _helpandsupportsubscription.map((x) => jsonEncode(x)).toList());
  }

  void updateHelpandsupportsubscriptionAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    helpandsupportsubscription[index] =
        updateFn(_helpandsupportsubscription[index]);
    prefs.setStringList('ff_helpandsupportsubscription',
        _helpandsupportsubscription.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInHelpandsupportsubscription(int index, dynamic value) {
    helpandsupportsubscription.insert(index, value);
    prefs.setStringList('ff_helpandsupportsubscription',
        _helpandsupportsubscription.map((x) => jsonEncode(x)).toList());
  }

  LatLng? _currentLocation;
  LatLng? get currentLocation => _currentLocation;
  set currentLocation(LatLng? value) {
    _currentLocation = value;
    value != null
        ? prefs.setString('ff_currentLocation', value.serialize())
        : prefs.remove('ff_currentLocation');
  }

  String _Base64typeimage = '';
  String get Base64typeimage => _Base64typeimage;
  set Base64typeimage(String value) {
    _Base64typeimage = value;
    prefs.setString('ff_Base64typeimage', value);
  }

  List<dynamic> _bookingNegotiationSubscription = [];
  List<dynamic> get bookingNegotiationSubscription =>
      _bookingNegotiationSubscription;
  set bookingNegotiationSubscription(List<dynamic> value) {
    _bookingNegotiationSubscription = value;
  }

  void addToBookingNegotiationSubscription(dynamic value) {
    bookingNegotiationSubscription.add(value);
  }

  void removeFromBookingNegotiationSubscription(dynamic value) {
    bookingNegotiationSubscription.remove(value);
  }

  void removeAtIndexFromBookingNegotiationSubscription(int index) {
    bookingNegotiationSubscription.removeAt(index);
  }

  void updateBookingNegotiationSubscriptionAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    bookingNegotiationSubscription[index] =
        updateFn(_bookingNegotiationSubscription[index]);
  }

  void insertAtIndexInBookingNegotiationSubscription(int index, dynamic value) {
    bookingNegotiationSubscription.insert(index, value);
  }

  String _dummyTextExecallback = '';
  String get dummyTextExecallback => _dummyTextExecallback;
  set dummyTextExecallback(String value) {
    _dummyTextExecallback = value;
  }

  dynamic _DriverIncome;
  dynamic get DriverIncome => _DriverIncome;
  set DriverIncome(dynamic value) {
    _DriverIncome = value;
    prefs.setString('ff_DriverIncome', jsonEncode(value));
  }

  bool _driverApproval = false;
  bool get driverApproval => _driverApproval;
  set driverApproval(bool value) {
    _driverApproval = value;
    prefs.setBool('ff_driverApproval', value);
  }

  dynamic _Vehicleinfoedit;
  dynamic get Vehicleinfoedit => _Vehicleinfoedit;
  set Vehicleinfoedit(dynamic value) {
    _Vehicleinfoedit = value;
    prefs.setString('ff_Vehicleinfoedit', jsonEncode(value));
  }

  dynamic _dummyJsonExeCallback;
  dynamic get dummyJsonExeCallback => _dummyJsonExeCallback;
  set dummyJsonExeCallback(dynamic value) {
    _dummyJsonExeCallback = value;
  }

  List<dynamic> _dummyJsonListExeCallBack = [];
  List<dynamic> get dummyJsonListExeCallBack => _dummyJsonListExeCallBack;
  set dummyJsonListExeCallBack(List<dynamic> value) {
    _dummyJsonListExeCallBack = value;
  }

  void addToDummyJsonListExeCallBack(dynamic value) {
    dummyJsonListExeCallBack.add(value);
  }

  void removeFromDummyJsonListExeCallBack(dynamic value) {
    dummyJsonListExeCallBack.remove(value);
  }

  void removeAtIndexFromDummyJsonListExeCallBack(int index) {
    dummyJsonListExeCallBack.removeAt(index);
  }

  void updateDummyJsonListExeCallBackAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    dummyJsonListExeCallBack[index] =
        updateFn(_dummyJsonListExeCallBack[index]);
  }

  void insertAtIndexInDummyJsonListExeCallBack(int index, dynamic value) {
    dummyJsonListExeCallBack.insert(index, value);
  }

  int _currBookingId = 0;
  int get currBookingId => _currBookingId;
  set currBookingId(int value) {
    _currBookingId = value;
  }

  int _notificationCount = 0;
  int get notificationCount => _notificationCount;
  set notificationCount(int value) {
    _notificationCount = value;
  }

  dynamic _CityIDNAME;
  dynamic get CityIDNAME => _CityIDNAME;
  set CityIDNAME(dynamic value) {
    _CityIDNAME = value;
    prefs.setString('ff_CityIDNAME', jsonEncode(value));
  }

  int _cargoVehicleType = 0;
  int get cargoVehicleType => _cargoVehicleType;
  set cargoVehicleType(int value) {
    _cargoVehicleType = value;
    prefs.setInt('ff_cargoVehicleType', value);
  }

  bool _drivercargoapprove = false;
  bool get drivercargoapprove => _drivercargoapprove;
  set drivercargoapprove(bool value) {
    _drivercargoapprove = value;
    prefs.setBool('ff_drivercargoapprove', value);
  }

  bool _drivercargostatus = false;
  bool get drivercargostatus => _drivercargostatus;
  set drivercargostatus(bool value) {
    _drivercargostatus = value;
    prefs.setBool('ff_drivercargostatus', value);
  }

  String _DriverStateCheckNew = '';
  String get DriverStateCheckNew => _DriverStateCheckNew;
  set DriverStateCheckNew(String value) {
    _DriverStateCheckNew = value;
    prefs.setString('ff_DriverStateCheckNew', value);
  }

  String _DriverStateCheckCargoNew = '';
  String get DriverStateCheckCargoNew => _DriverStateCheckCargoNew;
  set DriverStateCheckCargoNew(String value) {
    _DriverStateCheckCargoNew = value;
    prefs.setString('ff_DriverStateCheckCargoNew', value);
  }

  dynamic _updateLicence;
  dynamic get updateLicence => _updateLicence;
  set updateLicence(dynamic value) {
    _updateLicence = value;
    prefs.setString('ff_updateLicence', jsonEncode(value));
  }

  dynamic _CargoIncome;
  dynamic get CargoIncome => _CargoIncome;
  set CargoIncome(dynamic value) {
    _CargoIncome = value;
    prefs.setString('ff_CargoIncome', jsonEncode(value));
  }

  dynamic _OutstationCity;
  dynamic get OutstationCity => _OutstationCity;
  set OutstationCity(dynamic value) {
    _OutstationCity = value;
    prefs.setString('ff_OutstationCity', jsonEncode(value));
  }

  int _RideTypeBookingId = 0;
  int get RideTypeBookingId => _RideTypeBookingId;
  set RideTypeBookingId(int value) {
    _RideTypeBookingId = value;
    prefs.setInt('ff_RideTypeBookingId', value);
  }

  bool _OutstationUpdate = false;
  bool get OutstationUpdate => _OutstationUpdate;
  set OutstationUpdate(bool value) {
    _OutstationUpdate = value;
    prefs.setBool('ff_OutstationUpdate', value);
  }

  bool _isLive = false;
  bool get isLive => _isLive;
  set isLive(bool value) {
    _isLive = value;
    prefs.setBool('ff_isLive', value);
  }

  String _backgroundSTS = '';
  String get backgroundSTS => _backgroundSTS;
  set backgroundSTS(String value) {
    _backgroundSTS = value;
    prefs.setString('ff_backgroundSTS', value);
  }

  DateTime? _dateAndTimePickLicence;
  DateTime? get dateAndTimePickLicence => _dateAndTimePickLicence;
  set dateAndTimePickLicence(DateTime? value) {
    _dateAndTimePickLicence = value;
    value != null
        ? prefs.setInt(
            'ff_dateAndTimePickLicence', value.millisecondsSinceEpoch)
        : prefs.remove('ff_dateAndTimePickLicence');
  }

  List<dynamic> _cargoRequestList = [];
  List<dynamic> get cargoRequestList => _cargoRequestList;
  set cargoRequestList(List<dynamic> value) {
    _cargoRequestList = value;
    prefs.setStringList(
        'ff_cargoRequestList', value.map((x) => jsonEncode(x)).toList());
  }

  void addToCargoRequestList(dynamic value) {
    cargoRequestList.add(value);
    prefs.setStringList('ff_cargoRequestList',
        _cargoRequestList.map((x) => jsonEncode(x)).toList());
  }

  void removeFromCargoRequestList(dynamic value) {
    cargoRequestList.remove(value);
    prefs.setStringList('ff_cargoRequestList',
        _cargoRequestList.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromCargoRequestList(int index) {
    cargoRequestList.removeAt(index);
    prefs.setStringList('ff_cargoRequestList',
        _cargoRequestList.map((x) => jsonEncode(x)).toList());
  }

  void updateCargoRequestListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    cargoRequestList[index] = updateFn(_cargoRequestList[index]);
    prefs.setStringList('ff_cargoRequestList',
        _cargoRequestList.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInCargoRequestList(int index, dynamic value) {
    cargoRequestList.insert(index, value);
    prefs.setStringList('ff_cargoRequestList',
        _cargoRequestList.map((x) => jsonEncode(x)).toList());
  }

  List<int> _cargovehicleTypeList = [];
  List<int> get cargovehicleTypeList => _cargovehicleTypeList;
  set cargovehicleTypeList(List<int> value) {
    _cargovehicleTypeList = value;
    prefs.setStringList(
        'ff_cargovehicleTypeList', value.map((x) => x.toString()).toList());
  }

  void addToCargovehicleTypeList(int value) {
    cargovehicleTypeList.add(value);
    prefs.setStringList('ff_cargovehicleTypeList',
        _cargovehicleTypeList.map((x) => x.toString()).toList());
  }

  void removeFromCargovehicleTypeList(int value) {
    cargovehicleTypeList.remove(value);
    prefs.setStringList('ff_cargovehicleTypeList',
        _cargovehicleTypeList.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromCargovehicleTypeList(int index) {
    cargovehicleTypeList.removeAt(index);
    prefs.setStringList('ff_cargovehicleTypeList',
        _cargovehicleTypeList.map((x) => x.toString()).toList());
  }

  void updateCargovehicleTypeListAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    cargovehicleTypeList[index] = updateFn(_cargovehicleTypeList[index]);
    prefs.setStringList('ff_cargovehicleTypeList',
        _cargovehicleTypeList.map((x) => x.toString()).toList());
  }

  void insertAtIndexInCargovehicleTypeList(int index, int value) {
    cargovehicleTypeList.insert(index, value);
    prefs.setStringList('ff_cargovehicleTypeList',
        _cargovehicleTypeList.map((x) => x.toString()).toList());
  }

  int _cargoVehicleTypeDriver = 0;
  int get cargoVehicleTypeDriver => _cargoVehicleTypeDriver;
  set cargoVehicleTypeDriver(int value) {
    _cargoVehicleTypeDriver = value;
    prefs.setInt('ff_cargoVehicleTypeDriver', value);
  }

  bool _rideNotAvaliable = true;
  bool get rideNotAvaliable => _rideNotAvaliable;
  set rideNotAvaliable(bool value) {
    _rideNotAvaliable = value;
    prefs.setBool('ff_rideNotAvaliable', value);
  }

  int _drivertrackduration = 120;
  int get drivertrackduration => _drivertrackduration;
  set drivertrackduration(int value) {
    _drivertrackduration = value;
    prefs.setInt('ff_drivertrackduration', value);
  }

  bool _Isdeviceinfoupdated = false;
  bool get Isdeviceinfoupdated => _Isdeviceinfoupdated;
  set Isdeviceinfoupdated(bool value) {
    _Isdeviceinfoupdated = value;
    prefs.setBool('ff_Isdeviceinfoupdated', value);
  }

  String _FlutterUpgradeVersion = '1.0.23';
  String get FlutterUpgradeVersion => _FlutterUpgradeVersion;
  set FlutterUpgradeVersion(String value) {
    _FlutterUpgradeVersion = value;
    prefs.setString('ff_FlutterUpgradeVersion', value);
  }

  String _currentaddress = '';
  String get currentaddress => _currentaddress;
  set currentaddress(String value) {
    _currentaddress = value;
    prefs.setString('ff_currentaddress', value);
  }

  String _favcurrentaddress = '';
  String get favcurrentaddress => _favcurrentaddress;
  set favcurrentaddress(String value) {
    _favcurrentaddress = value;
    prefs.setString('ff_favcurrentaddress', value);
  }

  LatLng? _favcurrentloaction;
  LatLng? get favcurrentloaction => _favcurrentloaction;
  set favcurrentloaction(LatLng? value) {
    _favcurrentloaction = value;
    value != null
        ? prefs.setString('ff_favcurrentloaction', value.serialize())
        : prefs.remove('ff_favcurrentloaction');
  }

  dynamic _cargolist;
  dynamic get cargolist => _cargolist;
  set cargolist(dynamic value) {
    _cargolist = value;
    prefs.setString('ff_cargolist', jsonEncode(value));
  }

  String _PickCurrentAddress = '';
  String get PickCurrentAddress => _PickCurrentAddress;
  set PickCurrentAddress(String value) {
    _PickCurrentAddress = value;
    prefs.setString('ff_PickCurrentAddress', value);
  }

  LatLng? _PickCurrentLocation;
  LatLng? get PickCurrentLocation => _PickCurrentLocation;
  set PickCurrentLocation(LatLng? value) {
    _PickCurrentLocation = value;
    value != null
        ? prefs.setString('ff_PickCurrentLocation', value.serialize())
        : prefs.remove('ff_PickCurrentLocation');
  }

  String _PickDestinationAddress = '';
  String get PickDestinationAddress => _PickDestinationAddress;
  set PickDestinationAddress(String value) {
    _PickDestinationAddress = value;
    prefs.setString('ff_PickDestinationAddress', value);
  }

  LatLng? _PickDestinationLocation;
  LatLng? get PickDestinationLocation => _PickDestinationLocation;
  set PickDestinationLocation(LatLng? value) {
    _PickDestinationLocation = value;
    value != null
        ? prefs.setString('ff_PickDestinationLocation', value.serialize())
        : prefs.remove('ff_PickDestinationLocation');
  }

  String _PickUnloadingAddress = '';
  String get PickUnloadingAddress => _PickUnloadingAddress;
  set PickUnloadingAddress(String value) {
    _PickUnloadingAddress = value;
    prefs.setString('ff_PickUnloadingAddress', value);
  }

  LatLng? _PickUnloadingLocation;
  LatLng? get PickUnloadingLocation => _PickUnloadingLocation;
  set PickUnloadingLocation(LatLng? value) {
    _PickUnloadingLocation = value;
    value != null
        ? prefs.setString('ff_PickUnloadingLocation', value.serialize())
        : prefs.remove('ff_PickUnloadingLocation');
  }

  String _currentAddressSelection = '';
  String get currentAddressSelection => _currentAddressSelection;
  set currentAddressSelection(String value) {
    _currentAddressSelection = value;
    prefs.setString('ff_currentAddressSelection', value);
  }

  LatLng? _currentLocationSelection;
  LatLng? get currentLocationSelection => _currentLocationSelection;
  set currentLocationSelection(LatLng? value) {
    _currentLocationSelection = value;
    value != null
        ? prefs.setString('ff_currentLocationSelection', value.serialize())
        : prefs.remove('ff_currentLocationSelection');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
