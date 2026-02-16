import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/actions/actions.dart' as action_blocks;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'rideor_cargo_register_model.dart';
export 'rideor_cargo_register_model.dart';

class RideorCargoRegisterWidget extends StatefulWidget {
  const RideorCargoRegisterWidget({
    super.key,
    required this.rideorcargo,
  });

  final String? rideorcargo;

  static String routeName = 'RideorCargoRegister';
  static String routePath = '/rideorCargoRegister';

  @override
  State<RideorCargoRegisterWidget> createState() =>
      _RideorCargoRegisterWidgetState();
}

class _RideorCargoRegisterWidgetState extends State<RideorCargoRegisterWidget> {
  late RideorCargoRegisterModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RideorCargoRegisterModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'RideorCargoRegister'});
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Text(
              FFLocalizations.of(context).getText(
                '41axnmkc' /* Registration */,
              ),
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    font: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).textHead,
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Builder(
                        builder: (context) {
                          if (widget.rideorcargo == 'ride') {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'uvq29c3h' /* Cargo */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            );
                          } else {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'h4aus98o' /* Ride */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            );
                          }
                        },
                      ),
                      Builder(
                        builder: (context) {
                          if (widget.rideorcargo == 'ride') {
                            return Lottie.asset(
                              'assets/jsons/Animation_-_1707226178503.json',
                              width: 300.0,
                              height: 200.0,
                              fit: BoxFit.contain,
                              animate: true,
                            );
                          } else {
                            return Lottie.asset(
                              'assets/jsons/Animation_-_1708078668966.json',
                              width: 300.0,
                              height: 200.0,
                              fit: BoxFit.contain,
                              animate: true,
                            );
                          }
                        },
                      ),
                      Builder(
                        builder: (context) {
                          if (widget.rideorcargo == 'ride') {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'qqfb4nqe' /* Do you also want to register f... */,
                              ),
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            );
                          } else {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'o2tobkuf' /* Do you also want to register f... */,
                              ),
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            );
                          }
                        },
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent(
                                    'RIDEOR_CARGO_REGISTER_YES_BTN_ON_TAP');
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(
                                  DriverRegister2CargoWidget.routeName,
                                  queryParameters: {
                                    'rideorcargo': serializeParam(
                                      widget.rideorcargo == 'ride'
                                          ? 'cargo'
                                          : 'ride',
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              text: FFLocalizations.of(context).getText(
                                '1dpmqiw2' /* Yes */,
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
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      fontSize: 19.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 0.0,
                                ),
                                borderRadius: BorderRadius.circular(11.0),
                              ),
                            ),
                          ),
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent(
                                    'RIDEOR_CARGO_REGISTER_SKIP_BTN_ON_TAP');
                                logFirebaseEvent('Button_hide_snack_bar');
                                ScaffoldMessenger.of(context).clearSnackBars();
                                logFirebaseEvent('Button_action_block');
                                _model.locationResult =
                                    await action_blocks.checkAppLocation(
                                  context,
                                  pageType: 'register',
                                );
                                logFirebaseEvent('Button_action_block');
                                await action_blocks.updateLicenseDate(context);
                                if (_model.locationResult!) {
                                  if (FFAppState().isLive) {
                                    logFirebaseEvent('Button_navigate_to');

                                    context.goNamed(NoBookingWidget.routeName);
                                  } else {
                                    if (widget.rideorcargo == 'ride') {
                                      logFirebaseEvent('Button_action_block');
                                      await action_blocks
                                          .rideTypeUpdate(context);
                                      logFirebaseEvent('Button_action_block');
                                      await action_blocks
                                          .driverStatusUpdate(context);
                                      logFirebaseEvent('Button_navigate_to');

                                      context
                                          .goNamed(DashboardWidget.routeName);
                                    } else {
                                      logFirebaseEvent('Button_navigate_to');

                                      context
                                          .goNamed(CargoListWidget.routeName);
                                    }
                                  }
                                }

                                safeSetState(() {});
                              },
                              text: FFLocalizations.of(context).getText(
                                'pyeikh28' /* Skip */,
                              ),
                              options: FFButtonOptions(
                                height: 51.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 0.0, 24.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFF909090),
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      fontSize: 19.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 0.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 15.0)),
                      ),
                    ],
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
