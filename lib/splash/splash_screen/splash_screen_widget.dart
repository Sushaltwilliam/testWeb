import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'splash_screen_model.dart';
export 'splash_screen_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenWidget extends StatefulWidget {
  const SplashScreenWidget({super.key});

  static String routeName = 'SplashScreen';
  static String routePath = '/splashScreen';

  @override
  State<SplashScreenWidget> createState() => _SplashScreenWidgetState();
}

class _SplashScreenWidgetState extends State<SplashScreenWidget>
    with TickerProviderStateMixin {
  late SplashScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  Future<void> _checkDriverOnlineStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isDriverOnline = prefs.getBool('isDriverOnline') ?? false;
    if (isDriverOnline) {
      // Ensure overlay remains active
      // Add logic to keep the overlay active
    }
  }

  void initState() {
    super.initState();
    _checkDriverOnlineStatus();
    _model = createModel(context, () => SplashScreenModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'SplashScreen'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('SPLASH_SCREEN_SplashScreen_ON_INIT_STATE');
      logFirebaseEvent('SplashScreen_custom_action');
      logFirebaseEvent('SplashScreen_wait__delay');
      await Future.delayed(const Duration(milliseconds: 1000));
      logFirebaseEvent('SplashScreen_custom_action');
      _model.checkInternet = await actions.checkInternetConnection(
        context,
      );
      if (_model.checkInternet == 'yes') {
        if (isAndroid || isiOS) {
          logFirebaseEvent('SplashScreen_custom_action');
          await actions.appUpdateRequest(
            context,
          );
        }
        logFirebaseEvent('SplashScreen_action_block');
        await action_blocks.languageSet(context);
        logFirebaseEvent('SplashScreen_action_block');
        await action_blocks.checkDiverRegistrationStatus(context);
        if (!FFAppState().OnboardScreen) {
          logFirebaseEvent('SplashScreen_navigate_to');

          context.goNamed(OnboadingCopyWidget.routeName);
        } else {
          if (FFAppState().progressPage == 'completed') {
            if ((FFAppState().authtoken != '') &&
                (FFAppState().authtoken != 'null')) {
              logFirebaseEvent('SplashScreen_action_block');
              _model.internetStatus =
                  await action_blocks.internetStatusCheck(context);
              if (_model.internetStatus == 'yes') {
                logFirebaseEvent('SplashScreen_action_block');
                _model.token = await action_blocks.tokenList(context);
                if (_model.token!) {
                  logFirebaseEvent('SplashScreen_action_block');
                  await action_blocks.driverStatusUpdate(context);
                  logFirebaseEvent('SplashScreen_action_block');
                  unawaited(
                    () async {
                      await action_blocks.updateLicenseDate(context);
                    }(),
                  );
                  logFirebaseEvent('SplashScreen_custom_action');
                  unawaited(
                    () async {
                      await actions.notificationSubscription();
                    }(),
                  );
                  logFirebaseEvent('SplashScreen_action_block');
                  _model.locationresult = await action_blocks.checkAppLocation(
                    context,
                    pageType: 'login',
                  );
                  logFirebaseEvent('SplashScreen_custom_action');
                  await actions.networkListen(
                    context,
                  );
                  logFirebaseEvent('SplashScreen_backend_call');
                  _model.getTrackDuration =
                      await DriverAPIGroup.getTrackDurationCall.call(
                    authToken: FFAppState().authtoken,
                    graphurl: FFAppConstants.graphqlurl,
                  );

                  logFirebaseEvent('SplashScreen_update_app_state');
                  FFAppState().drivertrackduration =
                      DriverAPIGroup.getTrackDurationCall.duration(
                                (_model.getTrackDuration?.jsonBody ?? ''),
                              ) !=
                              null
                          ? DriverAPIGroup.getTrackDurationCall.duration(
                              (_model.getTrackDuration?.jsonBody ?? ''),
                            )!
                          : 120;
                  FFAppState().update(() {});
                  if (_model.locationresult!) {
                    if (!FFAppState().isRide) {
                      if (FFAppState().isLive == true) {
                        logFirebaseEvent('SplashScreen_navigate_to');

                        context.goNamed(NoBookingWidget.routeName);
                      } else {
                        logFirebaseEvent('SplashScreen_custom_action');
                        await actions.updatelocalstore(
                          FFAppState().authtoken,
                          FFAppState().DriverId,
                          FFAppState().language,
                        );
                        logFirebaseEvent('SplashScreen_navigate_to');

                        context.goNamed(DashboardWidget.routeName);
                      }
                    } else {
                      if (FFAppState().isLive) {
                        logFirebaseEvent('SplashScreen_navigate_to');

                        context.goNamed(NoBookingWidget.routeName);
                      } else {
                        logFirebaseEvent('SplashScreen_custom_action');
                        await actions.updatelocalstore(
                          FFAppState().authtoken,
                          FFAppState().DriverId,
                          FFAppState().language,
                        );
                        logFirebaseEvent('SplashScreen_navigate_to');

                        context.goNamed(DashboardWidget.routeName);
                      }
                    }
                  }
                } else {
                  if (!isWeb) {
                    logFirebaseEvent('SplashScreen_backend_call');
                    await CommonApiGroup.oneSignalDeleteCall.call(
                      id: FFAppState().oneSignalUserId.toString(),
                      authToken: FFAppState().authtoken,
                      graphurl: FFAppConstants.graphqlurl,
                    );

                    logFirebaseEvent('SplashScreen_update_app_state');
                    FFAppState().authtoken = '';
                    FFAppState().isCargo = false;
                    FFAppState().isRide = false;
                    FFAppState().oneSignalUserId = 0;
                    FFAppState().update(() {});
                  }
                  logFirebaseEvent('SplashScreen_custom_action');
                  await actions.showToastMessage(
                    context,
                    'Session expired. Please login again',
                    'Error',
                    5,
                  );
                  logFirebaseEvent('SplashScreen_navigate_to');

                  context.goNamed(LoginWidget.routeName);
                }
              } else {
                logFirebaseEvent('SplashScreen_navigate_to');
                if (Navigator.of(context).canPop()) {
                  context.pop();
                }
                context.pushNamed(NoInterNetWidget.routeName);
              }
            } else {
              logFirebaseEvent('SplashScreen_navigate_to');

              context.goNamed(LoginWidget.routeName);
            }
          } else if (FFAppState().progressPage == 'register1') {
            logFirebaseEvent('SplashScreen_navigate_to');

            context.goNamed(
              DriverRegister1Widget.routeName,
              queryParameters: {
                'mobilenumber': serializeParam(
                  FFAppState().mobilenumber,
                  ParamType.String,
                ),
              }.withoutNulls,
            );
          } else if ((FFAppState().progressPage == 'register2') ||
              (FFAppState().progressPage == 'register3')) {
            logFirebaseEvent('SplashScreen_navigate_to');

            context.goNamed(DriverRegister2Widget.routeName);
          } else {
            logFirebaseEvent('SplashScreen_navigate_to');

            context.goNamed(LoginWidget.routeName);
          }
        }
      } else {
        logFirebaseEvent('SplashScreen_navigate_to');

        context.goNamed(NoInterNetWidget.routeName);
      }
    });

    animationsMap.addAll({
      'iconOnPageLoadAnimation': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 0.0, 20.0, 0.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            'assets/images/Group_1000003983_(1).png',
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: 250.0,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      if (!FFAppState().OnboardScreen)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 50.0, 20.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(
                                    child: Text(
                                      FFLocalizations.of(context).getText(
                                        'w5npy1jz' /* First time will take some time... */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.sync_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .buttonGreen,
                                    size: 30.0,
                                  ).animateOnPageLoad(animationsMap[
                                      'iconOnPageLoadAnimation']!),
                                ],
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  height: 200.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: Image.asset(
                        'assets/images/bg_1.png',
                      ).image,
                    ),
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'up7t9bfu' /* Made in India */,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              fontSize: 15.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
