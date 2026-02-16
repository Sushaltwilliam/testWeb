import 'dart:developer';
import 'dart:ui';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:flutter/services.dart';

import 'package:hasura_connect/hasura_connect.dart';
import 'package:semja_partner/app_state.dart';
import '/backend/api_requests/api_calls.dart';
import 'dart:async';
import 'package:auto_size_text/auto_size_text.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:alarmplayer/alarmplayer.dart';
import '/flutter_flow/custom_functions.dart' as functions;

import 'package:external_app_launcher/external_app_launcher.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:localstore/localstore.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';

class OverLaypageWidget extends StatefulWidget {
  const OverLaypageWidget({Key? key}) : super(key: key);

  static String routeName = 'OverLaypage';
  static String routePath = '/overLaypage';

  @override
  State<OverLaypageWidget> createState() => _OverLaypageWidgetState();

  static final GlobalKey<_OverLaypageWidgetState> overlayKey =
      GlobalKey<_OverLaypageWidgetState>();
}

class _OverLaypageWidgetState extends State<OverLaypageWidget>
    with WidgetsBindingObserver {
  // Initial and current position of the overlay
  Offset _initialPosition = Offset.zero;
  Offset _currentPosition = Offset.zero;
  double? overlay_x;
  double? overlay_y;

  bool requestRaised = false;
  dynamic bookingdata = {};
  late Timer _timer;
  Alarmplayer? alarmplayer;
  String language = "english";
  double? xPosition;
  double? yPosition;
  double? screenWidth;
  double? screenHeight;
  bool firsttime = true;
  bool isOnline = false;
  bool isConnecteddriver = false;
  late HasuraConnect hasuraConnect;
  StreamSubscription<dynamic>? _eventSubscription; // Add this line
  bool _isServiceRunning = false;
  late final MethodChannel platform;

  @override
  void initState() {
    super.initState();
    
    // Initialize platform channel
    platform = const MethodChannel('com.semja.partner/overlay');
    
    // Add observer for app lifecycle events
    WidgetsBinding.instance.addObserver(this);
    
    // Initialize background service
    _initializeService();
    _setupRestartListener();
    _checkServiceStatus();

    _hasuraconnet(0, "", "language");
    _timer = Timer.periodic(const Duration(seconds: 30), (timer) {
      checkhahuraConnection();
    });
  }

  Future<void> _checkServiceStatus() async {
    try {
      // Try to check if service is running by pinging it
      final bool isRunning = await platform.invokeMethod('isServiceRunning');
      if (mounted) {
        setState(() {
          _isServiceRunning = isRunning;
        });
      }

      if (!isRunning) {
        // If service is not running, restart it
        await _restartService();
      }
    } catch (e) {
      print('Error checking service status: $e');
      // If we can't check, assume it's not running and try to restart
      await _restartService();
    }
  }

  Future<void> _restartService() async {
    if (!mounted) return;
    
    try {
      print('Attempting to start background service...');
      final result = await platform.invokeMethod('startBackgroundService');
      print('Background service start result: $result');
      
      if (mounted) {
        setState(() {
          _isServiceRunning = true;
        });
      }
    } on PlatformException catch (e) {
      print('Platform error restarting service: ${e.message}');
      print('Details: ${e.details}');
      print('Code: ${e.code}');
      
      // If the service is not found, try to reinitialize the platform channel
      if (e.code == 'not_implemented') {
        print('Reinitializing platform channel...');
        await Future.delayed(const Duration(seconds: 1));
        platform = const MethodChannel('com.semja.partner/overlay');
        // Retry once
        try {
          await platform.invokeMethod('startBackgroundService');
        } catch (retryError) {
          print('Retry failed: $retryError');
          rethrow;
        }
      }
    } catch (e) {
      print('Unexpected error restarting service: $e');
      rethrow;
    }
  }

  // void _setupRestartListener() {
  //   _eventSubscription = EventChannel('com.semja.partner/overlay_events')
  //       .receiveBroadcastStream()
  //       .listen((event) async {
  //     if (event == 'RESTART_OVERLAY') {
  //       if (mounted) {
  //         // Add a small delay to ensure the service is fully started
  //         await Future.delayed(Duration(seconds: 1));

  //         // Recreate the overlay based on current state
  //         if (isOnline) {
  //           // When driver goes online
  //           setState(() {
  //             isOnline = true;
  //           });
  //           await raiseOnlineOverlay();
  //         } else if (requestRaised) {
  //           await raiseRequestOverlay();
  //         }

  //         if (mounted) {
  //           setState(() {
  //             _isServiceRunning = true;
  //           });
  //         }
  //       }
  //     }
  //   }, onError: (error) {
  //     print('Error in event channel: $error');
  //     // Try to restart the service if we get an error
  //     _restartService();
  //   });
  // }

  void _setupRestartListener() {
    _eventSubscription = EventChannel('com.semja.partner/overlay_events')
        .receiveBroadcastStream()
        .listen((event) async {
      if (event == 'RESTART_OVERLAY' && mounted) {
        try {
          // Add a small delay to ensure the service is fully started
          await Future.delayed(Duration(seconds: 1));

          // Recreate the overlay based on current state
          if (isOnline) {
            await raiseOnlineOverlay();
          } else if (requestRaised) {
            await raiseRequestOverlay();
          }

          if (mounted) {
            setState(() {
              _isServiceRunning = true;
            });
          }
        } catch (e) {
          print('Error in restart listener: $e');
          await _restartService();
        }
      }
    }, onError: (error) {
      print('Error in event channel: $error');
      _restartService();
    });
  }

  // Future<void> _initializeService() async {
  //   try {
  //     // Request necessary permissions
  //     final status = await FlutterOverlayWindow.isPermissionGranted();
  //     if (!status) {
  //       await FlutterOverlayWindow.requestPermission();
  //     }

  //     // // Request ignore battery optimization
  //     // final platform = const MethodChannel('com.semja.partner/overlay');
  //     // try {
  //     //   await platform.invokeMethod('requestIgnoreBatteryOptimization');
  //     // } catch (e) {
  //     //   print('Error requesting battery optimization: $e');
  //     // }

  //     // Close any existing overlay
  //     await FlutterOverlayWindow.closeOverlay();

  //     // Show initial overlay
  //     await raiseOnlineOverlay();
  bool _isInitialized = false;
  int _initializationAttempts = 0;
  static const int _maxInitializationAttempts = 3;

  Future<void> _initializeService() async {
    if (_isInitialized || _initializationAttempts >= _maxInitializationAttempts) {
      return;
    }
    
    _initializationAttempts++;
    
    try {
      if (!mounted) {
        _scheduleRetry();
        return;
      }
      
      // Add a small delay to ensure the context is ready
      await Future.delayed(const Duration(milliseconds: 500));
      
      if (!mounted) {
        _scheduleRetry();
        return;
      }
      
      // Check and request overlay permission
      try {
        final status = await FlutterOverlayWindow.isPermissionGranted();
        if (!status) {
          await FlutterOverlayWindow.requestPermission();
        }
      } catch (e) {
        print('Error handling overlay permissions: $e');
        _scheduleRetry();
        return;
      }

      // Close any existing overlay
      try {
        await FlutterOverlayWindow.closeOverlay();
        await Future.delayed(const Duration(milliseconds: 300));
      } catch (e) {
        print('Error closing existing overlay: $e');
        // Continue even if closing fails
      }
      
      if (!mounted) {
        _scheduleRetry();
        return;
      }
      
      // Set initial state
      if (mounted) {
        setState(() {
          isOnline = true;
          requestRaised = false;
        });
      }

      // Show initial overlay after a small delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      if (mounted) {
        await _showInitialOverlay();
      }
      
      _isInitialized = true;
    } catch (e) {
      print('Error initializing overlay service (attempt $_initializationAttempts): $e');
      _scheduleRetry();
    }
  }
  
  void _scheduleRetry() {
    if (_initializationAttempts < _maxInitializationAttempts && mounted) {
      Future.delayed(const Duration(seconds: 2), _initializeService);
    }
  }
  
  Future<void> _showInitialOverlay() async {
    try {
      await raiseOnlineOverlay();
    } catch (e) {
      print('Error showing initial overlay: $e');
      // Don't retry here, let the main initialization retry
    }
  }

  @override
  void dispose() {
    // Remove observer and cancel timer
    _eventSubscription?.cancel();

    _timer.cancel();
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  // Start alarm sound
  startAlarm() async {
    alarmplayer = Alarmplayer();
    alarmplayer!.Alarm(
        url: "assets/audios/ringtone.mp3",
        volume: 1.0, // optional, set the volume, default 1.
        looping: false // optional, if you want to loop you're alarm or not
        // is done playing. Note if you're alarm is on loop you're callback won't be executed
        );
  }

  // Stop alarm sound
  stopAlarm() async {
    alarmplayer = Alarmplayer();

    alarmplayer!.StopAlarm();
  }

  // Check Hasura connection and reconnect if necessary
  checkhahuraConnection() async {
    final db = Localstore.instance;
    final item = await db.collection('your_collection').doc('driver').get();
    if (item != null) {
      var driverid = item['id'];
      var authToken = item['authtoken'];
      var language = item['language'];
      if (driverid != null && driverid != 0) {
        print("Bookingdata driverid" + driverid.toString());
        if (!isConnecteddriver) {
          if (hasuraConnect != null) {
            hasuraConnect.dispose();
          }
          _hasuraconnet(driverid, authToken, language);
          setState(() {
            isConnecteddriver = true;
          });
        } else {
          if (hasuraConnect!.isConnected == false) {
            _hasuraconnet(driverid, authToken, language);
          }
        }
      } else {
        setState(() {
          isConnecteddriver = false;
        });
      }
    } else {
      setState(() {
        isConnecteddriver = false;
      });
    }

    print("Bookingdata data" + item.toString());

    // dispose the previous connection
  }

  // Translate text using Google Translate API
  Future<String> _translateText(String text) async {
    final response = await http.get(
      Uri.parse(
        'https://translation.googleapis.com/language/translate/v2?q=$text&source=en&target=ta&key=AIzaSyDyN6xCNA_t1eFVCrCHHSA5wlFcaPWqTzw',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      print(data['data']['translations'][0]['translatedText']);
      return data['data']['translations'][0]['translatedText'];
    } else {
      return "";
    }
  }

  // Connect to Hasura and listen for updates
  Future<void> _hasuraconnet(driverid, authToken, language) async {
    print('initatehasuraconnet 12 ');

    String url = 'https://bookgraph.semja.in/v1/graphql';
    hasuraConnect = HasuraConnect(
      url,
      headers: {
        "x-hasura-admin-secret": "Solution@456",
      },
      reconnectionAttempt: 5,
    );

    // await setLogPosition(_count, locationDto);
    // Perform custom action based on the app state

    String driverRequestSubscription = """
      subscription overlayWidgetSubscription {
            cargo_booking(where: {booking_status: {_eq: "draft"}, cargo_bidding_prices: {driver_id: {_eq: $driverid}}}, order_by: {id: desc}) {
              id
              cargo_seq
              base_fare
            }
          }
    """;

    print(driverRequestSubscription);
    Snapshot driverRequestsnapshot =
        await hasuraConnect!.subscription(driverRequestSubscription);
    driverRequestsnapshot.listen((data) async {
      print('overlay Data: $data');
      print(data.toString());
      print('first time: $firsttime');
      if (!firsttime) {
        if (data['data']['cargo_booking'].length > 0) {
          print('overlay Data1: $data');

          // set data
          var newBooking = data["data"]["cargo_booking"][0];

          if (requestRaised) {
            stopAlarm();
            if (bookingdata['id'] != newBooking['id']) {
              raiseOnlineOverlay();
            }
          }

          // Add new bookings
          // Add new booking to the list
          var getCargoResult =
              await NewCargoBookingGroup.getCargoBookingWithIdCall.call(
            authToken: authToken,
            cargoBookingId: newBooking['id'],
            driverId: driverid,
            graphurl: FFAppConstants.bookgraphqlurl,
          );
          if ((getCargoResult?.succeeded ?? true)) {
            var booking =
                NewCargoBookingGroup.getCargoBookingWithIdCall.cargoBooking(
              (getCargoResult?.jsonBody ?? ''),
            );
            if (language == "tamil") {
              final pickupLocation = booking['pickup_location'];
              final dropLocation = booking['drop_location'];

              var translatedPickup = await _translateText(pickupLocation);
              var translatedDrop = await _translateText(dropLocation);

              booking['pickup_location'] = translatedPickup;
              booking['drop_location'] = translatedDrop;
            }
            setState(() {
              bookingdata = booking;
            });
            if (requestRaised == false) {
              raiseRequestOverlay();
            }
            final bookingId = booking['id'];
            final transId = booking['cargo_bidding_prices'][0]['id'];

            await NewCargoBookingGroup.updateCargoRingStatsCall.call(
              authToken: authToken,
              transId: transId,
              bookingId: bookingId,
              graphurl: FFAppConstants.bookgraphqlurl,
            );
          } else {
            print('Error fetching cargo booking: ${getCargoResult?.jsonBody}');
          }

          return data;
        } else {
          stopAlarm();

          raiseOnlineOverlay();
        }
      }
      setState(() {
        firsttime = false;
      });

      print('first time: $firsttime');
    }).onError((error) {
      print("overlay Error: $error");
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        // Start background service when app is not in foreground
        // const platform = MethodChannel('com.semja.partner/overlay');
        // platform.invokeMethod('startBackgroundService');
        _restoreOverlay();
        break;
      case AppLifecycleState.resumed:
        _checkAndRestoreOverlay();
        break;
      default:
        break;
    }
  }

  Future<void> _restoreOverlay() async {
    try {
      if (requestRaised) {
        await raiseRequestOverlay();
      } else {
        await raiseOnlineOverlay();
      }
    } catch (e) {
      print('Error restoring overlay: $e');
    }
  }

  Future<void> _checkAndRestoreOverlay() async {
    try {
      final isActive = await FlutterOverlayWindow.isActive();
      if (!isActive) {
        await _restoreOverlay();
      }
    } catch (e) {
      print('Error checking overlay status: $e');
    }
  }

  // Raise overlay for new request
  Future<void> raiseRequestOverlay() async {
    try {
      stopAlarm();
      startAlarm();

      // Close any existing overlay first
      await FlutterOverlayWindow.closeOverlay();

      await FlutterOverlayWindow.showOverlay(
        enableDrag: true,
        overlayTitle: "Semja Partner",
        overlayContent: 'Request Received',
        flag: OverlayFlag.defaultFlag,
        visibility: NotificationVisibility.visibilityPublic,
        positionGravity: PositionGravity.auto,
        height: 180, // Changed from 800
        width: 180, // Changed from WindowSize.matchParent
      );

      print('bookingdata: $requestRaised');

      // update overlay_x and overlay_y
      var overlayPosition = await FlutterOverlayWindow.getOverlayPosition();
      overlay_x = overlayPosition.x;
      overlay_y = overlayPosition.y;
      setState(() {});
      final db = Localstore.instance;
      final lifecycle_item =
          await db.collection('your_collection').doc('lifecycle').get();
      if (lifecycle_item != null) {
        var lifecyclestatus = lifecycle_item['status'];
        print('lifecyclestatus: $lifecyclestatus');
        if (lifecyclestatus != "onResume") {
          setState(() {
            requestRaised = true;
          });
          setState(() {});

          await FlutterOverlayWindow.resizeOverlay(
              80, 80, false); // Changed from WindowSize.matchParent, 800
          await FlutterOverlayWindow.moveOverlay(OverlayPosition(0, 20));
        }
      } else {
        setState(() {
          requestRaised = true;
        });
        setState(() {});
        await FlutterOverlayWindow.resizeOverlay(
            80, 80, false); // Changed from WindowSize.matchParent, 800
        await FlutterOverlayWindow.moveOverlay(OverlayPosition(0, 20));
      }
    } catch (e) {
      print('Error showing request overlay: $e');
    }
  }

  // // Raise overlay for online status
  // Future<void> raiseOnlineOverlay() async {
  //   try {
  //     stopAlarm();

  //     // Close any existing overlay first
  //     await FlutterOverlayWindow.closeOverlay();

  //     await FlutterOverlayWindow.showOverlay(
  //       enableDrag: true,
  //       overlayTitle: "Semja Partner",
  //       overlayContent: 'Waiting For Orders...',
  //       flag: OverlayFlag.defaultFlag,
  //       visibility: NotificationVisibility.visibilityPublic,
  //       positionGravity: PositionGravity.auto,
  //       height: 80,
  //       width: 80,
  //     );
  //     setState(() {
  //       requestRaised = false;
  //     });
  //     await FlutterOverlayWindow.resizeOverlay(80, 80, true);

  //     // update overlay_x and overlay_y
  //     await FlutterOverlayWindow.moveOverlay(
  //         OverlayPosition(overlay_x ?? 0, overlay_y ?? 20));
  Future<void> raiseOnlineOverlay() async {
    try {
      stopAlarm();

      // Close any existing overlay first
      await FlutterOverlayWindow.closeOverlay();

      // Add a small delay to ensure the overlay is properly closed
      await Future.delayed(Duration(milliseconds: 300));

      // Show the overlay
      await FlutterOverlayWindow.showOverlay(
        enableDrag: true,
        overlayTitle: "Semja Partner",
        overlayContent: 'Waiting For Orders...',
        flag: OverlayFlag.defaultFlag,
        visibility: NotificationVisibility.visibilityPublic,
        positionGravity: PositionGravity.auto,
        height: 80,
        width: 80,
      );

      // Update state
      if (mounted) {
        setState(() {
          requestRaised = false;
          isOnline = true;
        });
      }

      // Resize and position the overlay
      await FlutterOverlayWindow.resizeOverlay(80, 80, true);
      await FlutterOverlayWindow.moveOverlay(
        OverlayPosition(overlay_x ?? 0, overlay_y ?? 20),
      );
    } catch (e) {
      print('Error showing online overlay: $e');
      // Try to restart the service if showing overlay fails
      await _restartService();
    }
  }

  // Update overlay position
  overlayPositionupdate() async {
    print('Text Size ${MediaQuery.textScalerOf(context)}');

    final overlayPosition = await FlutterOverlayWindow.getOverlayPosition();
    print("Overlay Position: $overlayPosition");
    xPosition = overlayPosition.x;
    yPosition = overlayPosition.y;
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    print("Width: $width, Height: $height");

    if (xPosition! < 0.0) {
      await FlutterOverlayWindow.moveOverlay(OverlayPosition(0.0, yPosition!));
    } else if (yPosition! < 30.0) {
      await FlutterOverlayWindow.moveOverlay(OverlayPosition(xPosition!, 30.0));
    } else if (yPosition! < 30.0 || xPosition! < 0.0) {
      await FlutterOverlayWindow.moveOverlay(OverlayPosition(0.0, 30.0));
    } else if (xPosition! > 340.0) {
      await FlutterOverlayWindow.moveOverlay(
          OverlayPosition(340.0, yPosition!));
    } else if (yPosition! > 690.0) {
      await FlutterOverlayWindow.moveOverlay(
          OverlayPosition(xPosition!, 690.0));
    }
  }

  @override
  Widget build(BuildContext context) {
    print('OverLaypageWidget is building');

    return GestureDetector(
      onPanStart: (details) {
        _initialPosition = details.globalPosition;
      },
      onVerticalDragEnd: (details) async {
        print('drag end');
      },
      onTap: () async {
        print('tapped');
        if (requestRaised) {
          raiseOnlineOverlay();
        } else {}

        await LaunchApp.openApp(androidPackageName: 'com.semja.partner');
      },
      onVerticalDragUpdate: (details) async {
        overlayPositionupdate();
      },
      onPanUpdate: (details) async {
        overlayPositionupdate();
      },
      onPanEnd: (details) async {
        overlayPositionupdate();
      },
      child: requestRaised
          ? SingleChildScrollView(
              child: Column(children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(15, 0, 15, 0),
                  child: Container(
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(2),
                      border: Border.all(
                        color: functions.jsonToString(getJsonField(
                                  bookingdata,
                                  r'''$.cargo_bidding_prices[0].request_status''',
                                )) ==
                                'yes'
                            ? FlutterFlowTheme.of(context).locationGreen
                            : FlutterFlowTheme.of(context).containerBorder,
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(10, 10, 10, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Builder(
                                  builder: (context) {
                                    if (((functions.jsonToInteger(getJsonField(
                                              bookingdata,
                                              r'''$.night_charge''',
                                            ))!) +
                                            (functions
                                                .jsonToInteger(getJsonField(
                                              bookingdata,
                                              r'''$.surge_charge''',
                                            ))!)) >
                                        0) {
                                      return Text(
                                        '${valueOrDefault<String>(
                                          functions.amountSymbol(
                                              functions
                                                  .subractValues(
                                                      functions.jsonToInteger(
                                                          getJsonField(
                                                        bookingdata,
                                                        r'''$.customer_offer_price''',
                                                      )),
                                                      (functions.jsonToInteger(
                                                              getJsonField(
                                                            bookingdata,
                                                            r'''$.night_charge''',
                                                          ))!) +
                                                          (functions
                                                              .jsonToInteger(
                                                                  getJsonField(
                                                            bookingdata,
                                                            r'''$.surge_charge''',
                                                          ))!))
                                                  ?.toString(),
                                              FFAppState().amountsymbol),
                                          '-',
                                        )} + ${functions.amountSymbol(((functions.jsonToInteger(getJsonField(
                                              bookingdata,
                                              r'''$.night_charge''',
                                            ))!) + (functions.jsonToInteger(getJsonField(
                                              bookingdata,
                                              r'''$.surge_charge''',
                                            ))!)).toString(), FFAppState().amountsymbol)}',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Roboto',
                                              fontSize: 22,
                                              letterSpacing: 0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      );
                                    } else {
                                      return Text(
                                        valueOrDefault<String>(
                                          functions.amountSymbol(
                                              getJsonField(
                                                bookingdata,
                                                r'''$.customer_offer_price''',
                                              ).toString(),
                                              FFAppState().amountsymbol),
                                          '-',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Roboto',
                                              fontSize: 22,
                                              letterSpacing: 0,
                                              fontWeight: FontWeight.w600,
                                              decoration: TextDecoration.none,
                                            ),
                                      );
                                    }
                                  },
                                ),
                                Flexible(
                                  child: Align(
                                    alignment: AlignmentDirectional(1, -1),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        functions.imageConverterFAQ(
                                            getJsonField(
                                              bookingdata,
                                              r'''$.vehicle_type.id''',
                                            ),
                                            'vehicle.type',
                                            FFAppConstants.weburl,
                                            'image')!,
                                        width: 40,
                                        height: 40,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 10)),
                            ),
                          ),
                          Divider(
                            thickness: 1,
                            color: FlutterFlowTheme.of(context).containerBorder,
                          ),
                          if (functions.jsonToInteger(getJsonField(
                                bookingdata,
                                r'''$.cargo_bidding_prices[0].dry_run_charge''',
                              ))! >
                              0)
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10, 0, 10, 0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                language == "tamil"
                                                    ? "செம்ஜா ஊக்கத்தொகை : "
                                                    : "Extra Ride Amount : ",
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          fontSize: 17,
                                                          letterSpacing: 0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          decoration:
                                                              TextDecoration
                                                                  .none,
                                                        ),
                                              ),
                                            ),
                                            Flexible(
                                              child: Text(
                                                valueOrDefault<String>(
                                                  functions.amountSymbol(
                                                      getJsonField(
                                                        bookingdata,
                                                        r'''$.cargo_bidding_prices[0].dry_run_charge''',
                                                      ).toString(),
                                                      FFAppState()
                                                          .amountsymbol),
                                                  '-',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Roboto',
                                                          fontSize: 17,
                                                          letterSpacing: 0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          decoration:
                                                              TextDecoration
                                                                  .none,
                                                        ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 10)),
                                  ),
                                ),
                                Divider(
                                  thickness: 1,
                                  color: FlutterFlowTheme.of(context)
                                      .containerBorder,
                                ),
                              ],
                            ),
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(10, 0, 10, 5),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: language == "tamil"
                                            ? "பிக் அப் தூரம் : "
                                            : "Pickup Distance : ",
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Poppins',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                      TextSpan(
                                        text: '${valueOrDefault<String>(
                                          getJsonField(
                                            bookingdata,
                                            r'''$.cargo_bidding_prices[0].km''',
                                          )?.toString(),
                                          '0',
                                        )} km',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'Poppins',
                                          letterSpacing: 0,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 15)),
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(10, 0, 10, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color:
                                        FlutterFlowTheme.of(context).tertiary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0, 0),
                                    child: Text(
                                      "A",
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: FlutterFlowTheme.of(context)
                                                .white,
                                            fontSize: 11,
                                            letterSpacing: 0,
                                          ),
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    child: AutoSizeText(
                                      valueOrDefault<String>(
                                        getJsonField(
                                          bookingdata,
                                          r'''$.pickup_location''',
                                        )?.toString(),
                                        '-',
                                      ).maybeHandleOverflow(
                                        maxChars: 80,
                                        replacement: '…',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            letterSpacing: 0,
                                            fontWeight: FontWeight.w500,
                                            decoration: TextDecoration.none,
                                          ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 15)),
                            ),
                          ),
                          Divider(
                            thickness: 1,
                            color: FlutterFlowTheme.of(context).containerBorder,
                          ),
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(10, 0, 10, 5),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: language == "tamil"
                                            ? "டிராப் தூரம் : "
                                            : "Drop Distance : ",
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Poppins',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                      TextSpan(
                                        text: '${getJsonField(
                                          bookingdata,
                                          r'''$.km''',
                                        ).toString()} km',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'Poppins',
                                          letterSpacing: 0,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 15)),
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(10, 0, 10, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .buttonGreen,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0, 0),
                                    child: Text(
                                      "B",
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: FlutterFlowTheme.of(context)
                                                .white,
                                            fontSize: 11,
                                            letterSpacing: 0,
                                          ),
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    child: AutoSizeText(
                                      valueOrDefault<String>(
                                        getJsonField(
                                          bookingdata,
                                          r'''$.drop_location''',
                                        )?.toString(),
                                        '-',
                                      ).maybeHandleOverflow(
                                        maxChars: 80,
                                        replacement: '…',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Poppins',
                                            letterSpacing: 0,
                                            fontWeight: FontWeight.w500,
                                            decoration: TextDecoration.none,
                                          ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 15)),
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsetsDirectional.fromSTEB(10, 10, 10, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      stopAlarm();
                                      var authToken = "";
                                      final db = Localstore.instance;
                                      final item = await db
                                          .collection('your_collection')
                                          .doc('driver')
                                          .get();
                                      if (item != null) {
                                        authToken = item['authtoken'];
                                      }

                                      await CargoGroup
                                          .unlinkDriverCargoTransListCall
                                          .call(
                                        authToken: authToken,
                                        driverTranId: getJsonField(
                                          bookingdata,
                                          r'''$.cargo_bidding_prices[0].id''',
                                        ),
                                        graphurl: FFAppConstants.graphqlurl,
                                      );
                                      raiseOnlineOverlay();
                                      setState(() {});
                                    },
                                    text: language == "tamil"
                                        ? "புறக்கணிக்கவும்"
                                        : "Ignore",
                                    options: FFButtonOptions(
                                      height: 30,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24, 0, 24, 0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0, 0, 0, 0),
                                      color: FlutterFlowTheme.of(context)
                                          .locationRed,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: Colors.white,
                                            letterSpacing: 0,
                                          ),
                                      elevation: 0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      // open  current app
                                      try {
                                        stopAlarm();

                                        raiseOnlineOverlay();
                                        await LaunchApp.openApp(
                                            androidPackageName:
                                                'com.semja.partner');
                                      } catch (e) {
                                        print(e);
                                      }
                                      setState(() {});
                                    },
                                    text: language == "tamil"
                                        ? "பேரம் பேசு"
                                        : "Negotiate",
                                    options: FFButtonOptions(
                                      height: 30,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          10, 0, 10, 0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0, 0, 0, 0),
                                      color: FlutterFlowTheme.of(context)
                                          .buttonGreen,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: Colors.white,
                                            letterSpacing: 0,
                                          ),
                                      elevation: 0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 5)),
                            ),
                          ),
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, // Centers the content in the row
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      15, 15, 15, 5),
                                  child: SwipeButton.expand(
                                    thumb: Icon(
                                      Icons.double_arrow_rounded,
                                      color: Colors.white,
                                    ),
                                    width: 200,
                                    height: 40, // Set the width as required
                                    child: Text(
                                      "Swipe to hide",
                                      style: TextStyle(
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                      ),
                                    ),
                                    activeThumbColor:
                                        FlutterFlowTheme.of(context)
                                            .locationGreen,
                                    activeTrackColor: Colors.grey.shade300,
                                    onSwipe: () {
                                      raiseOnlineOverlay();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
            )
          : Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.contain,
                  image: Image.asset(
                    'assets/images/overlay_logo.png',
                  ).image,
                ),
                shape: BoxShape.circle,
              ),
            ),
    );
  }
}
