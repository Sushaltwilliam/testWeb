import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'other_device_logoutpage_model.dart';
export 'other_device_logoutpage_model.dart';

class OtherDeviceLogoutpageWidget extends StatefulWidget {
  const OtherDeviceLogoutpageWidget({super.key});

  static String routeName = 'OtherDeviceLogoutpage';
  static String routePath = '/otherDeviceLogoutpage';

  @override
  State<OtherDeviceLogoutpageWidget> createState() =>
      _OtherDeviceLogoutpageWidgetState();
}

class _OtherDeviceLogoutpageWidgetState
    extends State<OtherDeviceLogoutpageWidget> {
  late OtherDeviceLogoutpageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OtherDeviceLogoutpageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'OtherDeviceLogoutpage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('OTHER_DEVICE_LOGOUTOtherDeviceLogoutpage');
      logFirebaseEvent('OtherDeviceLogoutpage_wait__delay');
      await Future.delayed(const Duration(milliseconds: 5000));
      logFirebaseEvent('OtherDeviceLogoutpage_navigate_to');

      context.pushNamed(SplashScreenWidget.routeName);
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
      child: WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          body: SafeArea(
            top: true,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: 100.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Lottie.asset(
                              'assets/jsons/Animation_-_1707221245801.json',
                              width: 300.0,
                              height: 200.0,
                              fit: BoxFit.contain,
                              animate: true,
                            ),
                            Text(
                              FFLocalizations.of(context).getText(
                                'hykwonhv' /* Your session is expired, pleas... */,
                              ),
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).textHead,
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(height: 30.0)),
                        ),
                      ),
                    ),
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FFButtonWidget(
                            onPressed: () async {
                              logFirebaseEvent(
                                  'OTHER_DEVICE_LOGOUTOK_BTN_ON_TAP');
                              if (!isWeb) {
                                logFirebaseEvent('Button_backend_call');
                                await CommonApiGroup.oneSignalDeleteCall.call(
                                  id: FFAppState().oneSignalUserId.toString(),
                                  authToken: FFAppState().authtoken,
                                  graphurl: FFAppConstants.graphqlurl,
                                );

                                logFirebaseEvent('Button_custom_action');
                                await actions.disableBackendLocation();
                              }
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState().authtoken = '';
                              FFAppState().isCargo = false;
                              FFAppState().isRide = false;
                              FFAppState().oneSignalUserId = 0;
                              FFAppState().driverStatus = false;
                              FFAppState().update(() {});
                              logFirebaseEvent('Button_navigate_to');

                              context.goNamed(SplashScreenWidget.routeName);

                              logFirebaseEvent('Button_custom_action');
                              await actions.showToastMessage(
                                context,
                                'Logout Successfully',
                                'success',
                                5,
                              );
                            },
                            text: FFLocalizations.of(context).getText(
                              'u1vpfhvl' /* OK */,
                            ),
                            options: FFButtonOptions(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 51.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0, 0.0, 24.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).buttonGreen,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).white,
                                    fontSize: 19.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                              elevation: 0.0,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ].divide(SizedBox(height: 20.0)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
