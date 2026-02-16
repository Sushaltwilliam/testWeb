// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart'
    as permission_handler;
import '/book_ride/location_always_on/location_always_on_widget.dart';

import 'package:semja_partner/backend/api_requests/api_calls.dart';
import 'package:semja_partner/backend/api_requests/api_manager.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:permission_handler/permission_handler.dart';
import '/components/get_all_time_location_widget.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'dart:async';

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart' as geolocator;
import 'dart:ui';

class OnlineOfflineCargo extends StatefulWidget {
  const OnlineOfflineCargo({
    Key? key,
    this.width,
    this.height,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future Function(bool? status)? refreshAction;

  @override
  _OnlineOfflineCargoState createState() => _OnlineOfflineCargoState();
}

class _OnlineOfflineCargoState extends State<OnlineOfflineCargo> {
  bool positive = false;
  bool loading = false;

  @override
  void initState() {
    super.initState();

    var driver_status = FFAppState().drivercargostatus;
    print('print initState: $driver_status');

    if (driver_status) {
      setState(() {
        positive = true;
      });
      _driverLocationEnableProcess();
    } else {
      setState(() {
        positive = false;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    // BackButtonInterceptor.remove(myInterceptor);
  }

  Future<void> alltimeLocationTrack() async {
    var prefs = await SharedPreferences.getInstance();

    var driver_id = prefs.getInt('ff_DriverId') ?? 0;
    bool cargoStatus = prefs.getBool('ff_drivercargostatus') ?? false;
    var authToken = prefs.getString('ff_authtoken') ?? "";

    if (cargoStatus) {
      LatLng? currentUserLocationValue;
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      var driverTrackUpdate =
          await DriverAPIGroup.driverTrackValueUpdateCall.call(
        authToken: authToken,
        trackLatitude: getJsonField(
          functions.getLatLngByLocation(currentUserLocationValue),
          r'''$.lat''',
        ).toString(),
        trackLongitude: getJsonField(
          functions.getLatLngByLocation(currentUserLocationValue),
          r'''$.lng''',
        ).toString(),
        driverId: driver_id,
        trackRotation: 0.0,
        graphurl: FFAppConstants.bookgraphqlurl,
      );
      if ((driverTrackUpdate?.succeeded ?? true)) {
        print("CargoTrack Updated");
      }
    }
    await initializeService();
    // Add your function code here!
  }

  @pragma('vm:entry-point')
  static void onStart(ServiceInstance service) async {
    DartPluginRegistrant.ensureInitialized();
    print('service starteds');
    if (service is AndroidServiceInstance) {
      service.on('setAsForeground').listen((event) {
        service.setAsForegroundService();
      });

      service.on('setAsBackground').listen((event) {
        service.setAsBackgroundService();
      });
    }

    service.on('stopService').listen((event) {
      print('service stopped');
      service.stopSelf();
    });

    // Periodic task for face detection with location
    print('service started 1');
    Timer.periodic(const Duration(seconds: 5), (timer) async {
      try {
        print('Location Update');
        geolocator.Position position =
            await geolocator.Geolocator.getCurrentPosition(
          desiredAccuracy: geolocator.LocationAccuracy.high,
        );
        double lat = position.latitude;
        double lng = position.longitude;
        print('Location: $lat, $lng'); // Print location
        var prefs = await SharedPreferences.getInstance();

        // await setLogPosition(_count, locationDto);
        // Perform custom action based on the app state
        var driver_id = prefs.getInt('ff_DriverId') ?? 0;
        var driverTrackUpdate =
            await DriverAPIGroup.driverTrackValueUpdateCall.call(
          trackLatitude: lat.toString(),
          trackLongitude: lng.toString(),
          driverId: driver_id,
          trackRotation: 0.0,
          authToken: prefs.getString('ff_authtoken') ?? "",
          graphurl: FFAppConstants.bookgraphqlurl,
        );
        print('Responce: ${driver_id}');
        print('Responce: ${FFAppConstants.bookgraphqlurl}');

        if ((driverTrackUpdate?.succeeded ?? true)) {
          print("Location Updated");
        } else {
          // responce error
          print(driverTrackUpdate.jsonBody);
        }
      } catch (e) {
        print('Error getting location: $e');
      }
    });
  }

// -------------------------------------------------------------------------------------------------------------------
  Future<void> initializeService() async {
    final service = FlutterBackgroundService();

    // Configure notifications
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'location_tracking_service',
      'Track Your Current Location',
      description: 'Running in the background',
      importance: Importance.high,
    );

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    await service.configure(
      iosConfiguration: IosConfiguration(
        autoStart: true,
        onForeground: onStart,
        onBackground: onIosBackground,
      ),
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: true,
        isForegroundMode: true,
        notificationChannelId: 'location_tracking_service',
        initialNotificationTitle: 'Track Your Current Location',
        initialNotificationContent: 'Running in the background',
        foregroundServiceNotificationId: 888,
        foregroundServiceTypes: [AndroidForegroundType.specialUse],
      ),
    );
  }

  @pragma('vm:entry-point')
  Future<bool> onIosBackground(ServiceInstance service) async {
    WidgetsFlutterBinding.ensureInitialized();
    DartPluginRegistrant.ensureInitialized();
    return true;
  }

// Function to get current location
  Future<geolocator.Position> getCurrentLocation() async {
    // Get the current position with high accuracy
    return await geolocator.Geolocator.getCurrentPosition(
      desiredAccuracy: geolocator.LocationAccuracy.high,
    );
  }

  Future<void> allTimeLocationTurnOff() async {
    final service = FlutterBackgroundService();
    bool isServiceRunning = await service.isRunning();

    if (isServiceRunning) {
      service.invoke("stopService");
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedToggleSwitch<bool>.dual(
      current: positive,
      loading: loading,
      first: false,
      second: true,
      spacing: 40.0,
      style: ToggleStyle(
        borderColor: Colors.transparent,
        borderRadius: BorderRadius.circular(10.0),
        backgroundColor:
            FFAppState().drivercargostatus ? Colors.green : Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 1.5),
          ),
        ],
      ),
      borderWidth: 5.0,
      height: 35,
      onChanged: (b) {
        print('Toggle is: $b');
        _checkLocaionEnable(b);
      },
      styleBuilder: (b) =>
          ToggleStyle(indicatorColor: b ? Colors.white : Colors.red),
      iconBuilder: (value) => value
          ? Icon(Icons.online_prediction,
              size: 12,
              color:
                  FFAppState().drivercargostatus ? Colors.black : Colors.white)
          : Icon(Icons.brightness_2_outlined, size: 12),
      textBuilder: (value) => value
          ? Center(
              child: Text('Online',
                  style: TextStyle(
                      fontSize: 12,
                      color: FFAppState().drivercargostatus
                          ? Colors.white
                          : Colors.black,
                      fontWeight: FontWeight.w600)))
          : Center(
              child: Text('Offline',
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight: FontWeight.w600))),
    );
  }

  _checkLocaionEnable(onlineStatus) async {
    setState(() {
      loading = true;
    });

    if (onlineStatus) {
      if (FFAppState().driverStatus == true) {
        await actions.showToastMessage(
          context,
          'You can not go online while you have a ride online',
          'error',
          5,
        );
        setState(() {
          loading = false;
        });
      } else {
        var license = getJsonField(
          FFAppState().updateLicence,
          r'''$.status''',
        );
        print(license);
        if (license == "expired") {
          await actions.showToastMessage(
            context,
            'Your License has been Expired',
            'error',
            2,
          );
          setState(() {
            loading = false;
          });
        } else {
          var checkWallert;
          checkWallert = await DriverAPIGroup.checkWalletStatusCall.call(
            authToken: FFAppState().authtoken,
            driverId: FFAppState().DriverId,
            graphurl: FFAppConstants.graphqlurl,
          );
          if ((checkWallert?.succeeded ?? true)) {
            if (DriverAPIGroup.checkWalletStatusCall.check(
                  (checkWallert?.jsonBody ?? ''),
                ) ==
                false) {
              bool alltimePermission = await checkAlltimeLocation();
              if (alltimePermission) {
                setState(() {
                  loading = false;
                });
                bool overlay = await overlayPermissonaccess();

                if (overlay) {
                  _driverOnlineProcess(onlineStatus);
                  await actions.showOverlay(context);
                } else {
                  await actions.showToastMessage(
                    context,
                    'Please allow overlay permission to go online',
                    'error',
                    2,
                  );
                }
              } else {
                setState(() {
                  loading = false;
                });
                await showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  enableDrag: false,
                  useSafeArea: true,
                  context: context,
                  builder: (context) {
                    return WebViewAware(
                      child: GestureDetector(
                        child: Padding(
                          padding: MediaQuery.viewInsetsOf(context),
                          child: LocationAlwaysOnWidget(),
                        ),
                      ),
                    );
                  },
                ).then((value) => safeSetState(() {}));
              }
            } else {
              await actions.showToastMessage(
                context,
                'Your wallet balance is low',
                'error',
                2,
              );
              setState(() {
                loading = false;
              });
            }
          } else {
            setState(() {
              loading = false;
            });
            await actions.showToastMessage(
              context,
              'Something Went Wrong Please try Again later',
              'error',
              2,
            );
          }
        }
      }
    } else {
      _driverOfflineProcess(onlineStatus);
    }
  }

  _driverOnlineProcess(onlineStatus) async {
    // DriverChangeStatus action
    setState(() {
      loading = false;
      positive = onlineStatus;
    });
    FFAppState().update(() {
      FFAppState().drivercargostatus = true;
    });
    // RideTypeUpdate action
    await action_blocks.rideTypeUpdate(context);

    // await enableBackendLocation();

    // await actions.getLocationContinuously();
    print("I am here");
    await alltimeLocationTrack();
    final service = FlutterBackgroundService();

    service.startService();

    await action_blocks.driverChangeStatusCargo(context, status: onlineStatus);

    // await getLocationContinuously();
    // await actions.cargoDraftRequestListner();

    widget.refreshAction!(onlineStatus);
  }

  _driverOfflineProcess(onlineStatus) async {
    // background.BackgroundLocation.stopLocationService();
    setState(() {
      loading = false;
      positive = onlineStatus;
    });
    print('Stop');
    await actions.audioControl(
      'stop',
    );
    FFAppState().update(() {
      FFAppState().drivercargostatus = false;
    });
    var overlayactivestatus = await FlutterOverlayWindow.isActive();
    if (overlayactivestatus) {
      await actions.closeOverlay();
    }
    // DriverChangeStatus action

    action_blocks.driverChangeStatusCargo(context, status: onlineStatus);
    // RideTypeUpdate action

    print("print offline " + FFAppState().drivercargostatus.toString());

    // await disableBackendLocation();
    await allTimeLocationTurnOff();
    // Location location = new Location();
    // location.enableBackgroundMode(enable: false);

    widget.refreshAction!(onlineStatus);
  }

  Future<bool> overlayPermissonaccess() async {
    bool status = await FlutterOverlayWindow.isPermissionGranted();
    if (!status) {
      status = (await FlutterOverlayWindow.requestPermission())!;
    }
    if (status) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> checkoverlayPermissonaccess() async {
    bool status = await FlutterOverlayWindow.isPermissionGranted();

    if (status) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> checkAlltimeLocation() async {
    if (!isWeb) {
      Location location = new Location();
      bool _serviceEnabled;

      _serviceEnabled = await location.serviceEnabled();
      print('Service enabled: $_serviceEnabled');
      if (!_serviceEnabled) {
        _serviceEnabled = await location.requestService();
        if (!_serviceEnabled) {
          return false;
        } else {
          var status = await Permission.locationAlways.status;
          print('Location status: $status');
          if (status.isDenied) {
            return false;
          } else if (status.isPermanentlyDenied) {
            return false;
          } else {
            return true;
          }
        }
      } else {
        var status = await Permission.locationAlways.status;
        print('Location status: $status');
        if (status.isDenied) {
          return false;
        } else if (status.isPermanentlyDenied) {
          return false;
        } else {
          return true;
        }
      }
    } else {
      return true;
    }
  }

  _driverLocationEnableProcess() async {
    bool alltimePermission = await checkAlltimeLocation();
    bool overlay = await checkoverlayPermissonaccess();

    if (alltimePermission && overlay) {
      setState(() {
        positive = true;
      });
      await alltimeLocationTrack();

      var overlayactivestatus = await FlutterOverlayWindow.isActive();
      if (!overlayactivestatus) {
        await actions.showOverlay(context);
      }

      // await actions.getLocationContinuously();

      widget.refreshAction!(true);
    } else {
      setState(() {
        positive = false;
      });
      FFAppState().update(() {
        FFAppState().drivercargostatus = false;
      });
      widget.refreshAction!(false);
      await actions.showToastMessage(
        context,
        'Please check location and overlay permission',
        'error',
        5,
      );
    }
  }
}
