// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'package:webviewx_plus/webviewx_plus.dart';

import 'index.dart'; // Imports other custom widgets

import 'package:semja_partner/backend/api_requests/api_calls.dart';
import 'package:semja_partner/backend/api_requests/api_manager.dart';

import 'index.dart'; // Imports other custom widgets

import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart'
    as permission_handler;
import '/book_ride/location_always_on/location_always_on_widget.dart';
import 'package:back_button_interceptor/back_button_interceptor.dart';
import '/custom_code/actions/index.dart' as actions;
import '/components/get_all_time_location_widget.dart';
import 'package:permission_handler/permission_handler.dart';

class OnlineOffline extends StatefulWidget {
  const OnlineOffline({
    Key? key,
    this.width,
    this.height,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future Function(bool? status)? refreshAction;

  @override
  _OnlineOfflineState createState() => _OnlineOfflineState();
}

class _OnlineOfflineState extends State<OnlineOffline> {
  bool positive = false;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    BackButtonInterceptor.add(myInterceptor);

    var driver_status = FFAppState().driverStatus;

    print('print initState: $driver_status');

    if (driver_status) {
      _driverLocationEnableProcess();
    } else {
      setState(() {
        positive = false;
      });
    }
  }

  Future<bool> myInterceptor(
      bool stopDefaultButtonEvent, RouteInfo info) async {
    // if navigation can pop then pop
    if (Navigator.of(context).canPop()) {
      return false;
    } else {
      // else show dialog
      // get result from dialog
      // if result is true then pop
      // else return false
      var result = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          actionsPadding: EdgeInsets.fromLTRB(12, 12, 12, 12),
          title: Text('Exit App'),
          content: Text('Are you sure you want to exit the app?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: Text('Yes'),
            ),
          ],
        ),
      ).then((result) {
        print('result: $result');
        if (result == true) {
          return false;
        } else {
          return true;
        }
      });
      print('result stopDefaultButtonEvent: $result');
      return result;
    }
  }

  @override
  void dispose() {
    super.dispose();
    BackButtonInterceptor.remove(myInterceptor);
  }

  @override
  Widget build(BuildContext context) {
    // Generated code for this Column Widget...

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
            FFAppState().driverStatus ? Colors.green : Colors.white,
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
              color: FFAppState().driverStatus ? Colors.black : Colors.white)
          : Icon(Icons.brightness_2_outlined, size: 12),
      textBuilder: (value) => value
          ? Center(
              child: Text('Online',
                  style: TextStyle(
                      fontSize: 12,
                      color: FFAppState().driverStatus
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
      if (FFAppState().drivercargostatus == true) {
        await actions.showToastMessage(
          context,
          'You can not go online while you have a cargo online',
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
          if (DriverAPIGroup.checkWalletStatusCall.check(
                (checkWallert?.jsonBody ?? ''),
              ) ==
              false) {
            bool alltimePermission = await checkAlltimeLocation();
            if (alltimePermission) {
              _driverOnlineProcess(onlineStatus);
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
              'Your wallet balance is low to get ride',
              'error',
              2,
            );
            setState(() {
              loading = false;
            });
          }
        }
      }
    } else {
      _driverOfflineProcess(onlineStatus);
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

  _driverOnlineProcess(onlineStatus) async {
    // DriverChangeStatus action
    setState(() {
      loading = false;
      positive = onlineStatus;
    });
    FFAppState().update(() {
      FFAppState().driverStatus = true;
      FFAppState().cargoRequestList = [];
    });
    // RideTypeUpdate action
    await action_blocks.rideTypeUpdate(context);
    print("Ride Updated");
    // await enableBackendLocation();

    await action_blocks.driverChangeStatus(context, status: onlineStatus);
    print("Driver Status Update");
    await actions.getLocationContinuously();
    print("Get Location Contionusly");

    widget.refreshAction!(onlineStatus);
  }

  _driverOfflineProcess(onlineStatus) async {
    print('Stop');
    // background.BackgroundLocation.stopLocationService();
    setState(() {
      loading = false;
      positive = onlineStatus;
    });
    print("print offline process");
    FFAppState().update(() {
      FFAppState().driverStatus = false;
    });
    // DriverChangeStatus action
    await action_blocks.driverChangeStatus(context, status: onlineStatus);
    // RideTypeUpdate action

    print("print offline " + FFAppState().driverStatus.toString());

    // await disableBackendLocation();

    Location location = new Location();
    location.enableBackgroundMode(enable: false);

    widget.refreshAction!(onlineStatus);
  }

  _driverLocationEnableProcess() async {
    bool alltimePermission = await checkAlltimeLocation();
    if (alltimePermission) {
      setState(() {
        positive = true;
      });
      await actions.getLocationContinuously();
      widget.refreshAction!(true);
    } else {
      setState(() {
        positive = false;
      });
      FFAppState().update(() {
        FFAppState().driverStatus = false;
      });
      widget.refreshAction!(false);
    }
  }
}
