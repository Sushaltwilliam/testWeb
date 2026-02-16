import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'register_confirm_dialog_model.dart';
export 'register_confirm_dialog_model.dart';

class RegisterConfirmDialogWidget extends StatefulWidget {
  const RegisterConfirmDialogWidget({
    super.key,
    required this.email,
    required this.name,
    required this.city,
    required this.aadhar,
    required this.pan,
    required this.referral,
    required this.gender,
    required this.pinckyponnu,
    required this.gstno,
    required this.agent,
    required this.vendor,
    required this.ownerName,
    required this.ownerNumber,
  });

  final String? email;
  final String? name;
  final int? city;
  final String? aadhar;
  final String? pan;
  final String? referral;
  final String? gender;
  final String? pinckyponnu;
  final String? gstno;
  final String? agent;
  final String? vendor;
  final String? ownerName;
  final String? ownerNumber;

  @override
  State<RegisterConfirmDialogWidget> createState() =>
      _RegisterConfirmDialogWidgetState();
}

class _RegisterConfirmDialogWidgetState
    extends State<RegisterConfirmDialogWidget> {
  late RegisterConfirmDialogModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RegisterConfirmDialogModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Padding(
      padding: EdgeInsets.all(15.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(15.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Icon(
                    Icons.info_outlined,
                    color: FlutterFlowTheme.of(context).locationRed,
                    size: 24.0,
                  ),
                  Text(
                    FFLocalizations.of(context).getText(
                      '912y72x9' /* Info */,
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ].divide(SizedBox(width: 10.0)),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 20.0),
                child: Text(
                  FFLocalizations.of(context).getText(
                    'o2yrnlqy' /* Are you sure you want to confi... */,
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'REGISTER_CONFIRM_DIALOG_CANCEL_BTN_ON_TA');
                        logFirebaseEvent('Button_close_dialog_drawer_etc');
                        Navigator.pop(context);
                      },
                      text: FFLocalizations.of(context).getText(
                        '5w66em85' /* Cancel */,
                      ),
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).locationRed,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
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
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'REGISTER_CONFIRM_DIALOG_OK_BTN_ON_TAP');
                        currentUserLocationValue = await getCurrentUserLocation(
                            defaultLocation: LatLng(0.0, 0.0));
                        logFirebaseEvent('Button_backend_call');
                        _model.driverRegistrationResponse =
                            await DriverAPIGroup.driverPostCall.call(
                          email: widget.email,
                          mobileno: FFAppState().mobilenumber,
                          name: widget.name,
                          city: widget.city,
                          latitude: getJsonField(
                            functions
                                .getLatLngByLocation(currentUserLocationValue),
                            r'''$.lat''',
                          ).toString(),
                          longitude: getJsonField(
                            functions
                                .getLatLngByLocation(currentUserLocationValue),
                            r'''$.lng''',
                          ).toString(),
                          aadharnumber: widget.aadhar,
                          pannumber: widget.pan,
                          referralCode: widget.referral,
                          gender: widget.gender,
                          pinkyPonnu: widget.gender == 'female'
                              ? (widget.pinckyponnu != null &&
                                      widget.pinckyponnu != ''
                                  ? widget.pinckyponnu
                                  : 'false')
                              : 'false',
                          gstNo: widget.gstno,
                          registrationType: widget.agent,
                          vendor: widget.vendor,
                          ownerContact: widget.ownerNumber,
                          ownerName: widget.ownerName,
                          graphurl: FFAppConstants.graphqlurl,
                        );

                        if ((_model.driverRegistrationResponse?.succeeded ??
                                true) &&
                            (functions.jsonToString(
                                    DriverAPIGroup.driverPostCall.message(
                                  (_model.driverRegistrationResponse
                                          ?.jsonBody ??
                                      ''),
                                )) !=
                                'Server error')) {
                          if (functions.jsonToString(
                                  DriverAPIGroup.driverPostCall.success(
                                (_model.driverRegistrationResponse?.jsonBody ??
                                    ''),
                              )) !=
                              'failure') {
                            logFirebaseEvent('Button_update_app_state');
                            FFAppState().authtoken =
                                DriverAPIGroup.driverPostCall
                                    .authToken(
                                      (_model.driverRegistrationResponse
                                              ?.jsonBody ??
                                          ''),
                                    )
                                    .toString();
                            FFAppState().userid =
                                DriverAPIGroup.driverPostCall.userId(
                              (_model.driverRegistrationResponse?.jsonBody ??
                                  ''),
                            );
                            FFAppState().username =
                                DriverAPIGroup.driverPostCall
                                    .name(
                                      (_model.driverRegistrationResponse
                                              ?.jsonBody ??
                                          ''),
                                    )
                                    .toString();
                            FFAppState().email = DriverAPIGroup.driverPostCall
                                .email(
                                  (_model.driverRegistrationResponse
                                          ?.jsonBody ??
                                      ''),
                                )
                                .toString();
                            FFAppState().partnerid =
                                DriverAPIGroup.driverPostCall.partnerId(
                              (_model.driverRegistrationResponse?.jsonBody ??
                                  ''),
                            );
                            FFAppState().DriverId =
                                DriverAPIGroup.driverPostCall.driverId(
                              (_model.driverRegistrationResponse?.jsonBody ??
                                  ''),
                            );
                            FFAppState().progressPage = 'register2';
                            FFAppState().update(() {});
                            logFirebaseEvent('Button_action_block');
                            await action_blocks.updatedriverregistrationstatus(
                              context,
                              status: 'register2',
                            );
                            if (!isWeb) {
                              logFirebaseEvent('Button_backend_call');
                              _model.oneSignalPostResult = await DriverAPIGroup
                                  .oneSignalDriverPostCall
                                  .call(
                                driverId: FFAppState().DriverId,
                                key: FFAppState().OnesignalAppId,
                                signalType: isAndroid ? 'android' : 'ios',
                                authToken: FFAppState().authtoken,
                                graphurl: FFAppConstants.graphqlurl,
                              );

                              if ((_model.oneSignalPostResult?.succeeded ??
                                  true)) {
                                logFirebaseEvent('Button_update_app_state');
                                FFAppState().oneSignalUserId = DriverAPIGroup
                                    .oneSignalDriverPostCall
                                    .oneSignalUserId(
                                  (_model.oneSignalPostResult?.jsonBody ?? ''),
                                )!;
                                FFAppState().update(() {});
                              }
                            }
                            logFirebaseEvent('Button_navigate_to');

                            context.goNamed(DriverRegister2Widget.routeName);
                          } else {
                            logFirebaseEvent('Button_custom_action');
                            await actions.showToastMessage(
                              context,
                              DriverAPIGroup.driverPostCall
                                  .message(
                                    (_model.driverRegistrationResponse
                                            ?.jsonBody ??
                                        ''),
                                  )
                                  .toString(),
                              'success',
                              5,
                            );
                          }
                        } else {
                          logFirebaseEvent('Button_custom_action');
                          await actions.showToastMessage(
                            context,
                            'Unable to Register...',
                            'success',
                            5,
                          );
                          logFirebaseEvent('Button_dismiss_dialog');
                          Navigator.pop(context);
                        }

                        safeSetState(() {});
                      },
                      text: FFLocalizations.of(context).getText(
                        '8lw1jw67' /* Ok */,
                      ),
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).buttonGreen,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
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
    );
  }
}
