import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 's_m_s_code_model.dart';
export 's_m_s_code_model.dart';

class SMSCodeWidget extends StatefulWidget {
  const SMSCodeWidget({
    super.key,
    required this.phonenumber,
  });

  final String? phonenumber;

  static String routeName = 'SMSCode';
  static String routePath = '/sMSCode';

  @override
  State<SMSCodeWidget> createState() => _SMSCodeWidgetState();
}

class _SMSCodeWidgetState extends State<SMSCodeWidget> {
  late SMSCodeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SMSCodeModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'SMSCode'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('S_M_S_CODE_PAGE_SMSCode_ON_INIT_STATE');
      logFirebaseEvent('SMSCode_timer');
      _model.timerController.onStartTimer();
    });

    _model.pinCodeFocusNode ??= FocusNode();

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
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              logFirebaseEvent('S_M_S_CODE_PAGE_Icon_j46olo0u_ON_TAP');
              logFirebaseEvent('Icon_navigate_back');
              context.safePop();
            },
            child: Icon(
              Icons.arrow_back_ios_rounded,
              color: FlutterFlowTheme.of(context).backArrowColor,
              size: 24,
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0,
        ),
        body: SafeArea(
          top: true,
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(0),
                      child: Image.asset(
                        'assets/images/Group_1000003993.png',
                        width: MediaQuery.sizeOf(context).width,
                        height: 200,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 50.0, 15.0, 0.0),
                    child: Text(
                      FFLocalizations.of(context).getText(
                        '3lr0sw5k' /* SMS Code  */,
                      ),
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FontWeight.normal,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 24.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 20.0, 15.0, 0.0),
                    child: RichText(
                      textScaler: MediaQuery.of(context).textScaler,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: FFLocalizations.of(context).getText(
                              '8bxate6c' /* Enter 4 digit code which was s... */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  letterSpacing: 0,
                                  fontWeight: FontWeight.normal,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          TextSpan(
                            text: widget!.phonenumber!,
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        ],
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Form(
                    key: _model.formKey,
                    autovalidateMode: AutovalidateMode.disabled,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 30.0, 15.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              PinCodeTextField(
                                autoDisposeControllers: false,
                                appContext: context,
                                length: 4,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .buttonGreen,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                    ),
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                enableActiveFill: false,
                                autoFocus: true,
                                focusNode: _model.pinCodeFocusNode,
                                enablePinAutofill: true,
                                errorTextSpace: 16,
                                showCursor: true,
                                obscureText: false,
                                hintCharacter: '●',
                                keyboardType: TextInputType.number,
                                pinTheme: PinTheme(
                                  fieldHeight: 60.0,
                                  fieldWidth: 60.0,
                                  borderWidth: 2.0,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(12.0),
                                    bottomRight: Radius.circular(12.0),
                                    topLeft: Radius.circular(12.0),
                                    topRight: Radius.circular(12.0),
                                  ),
                                  activeFillColor: Colors.transparent,
                                  inactiveFillColor: Colors.transparent,
                                  selectedFillColor: Colors.transparent,
                                  shape: PinCodeFieldShape.box,
                                  activeColor: FlutterFlowTheme.of(context)
                                      .inputBackground,
                                  inactiveColor: FlutterFlowTheme.of(context)
                                      .inputBackground,
                                  selectedColor:
                                      FlutterFlowTheme.of(context).buttonGreen,
                                ),
                                controller: _model.pinCodeController,
                                onChanged: (_) {},
                                autovalidateMode: AutovalidateMode.disabled,
                                validator: _model.pinCodeControllerValidator
                                    .asValidator(context),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 30.0, 15.0, 0.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              logFirebaseEvent(
                                  'S_M_S_CODE_PAGE_SubmitButton_ON_TAP');
                              logFirebaseEvent('SubmitButton_hide_snack_bar');
                              ScaffoldMessenger.of(context).clearSnackBars();
                              logFirebaseEvent('SubmitButton_validate_form');
                              if (_model.formKey.currentState == null ||
                                  !_model.formKey.currentState!.validate()) {
                                return;
                              }
                              logFirebaseEvent('SubmitButton_backend_call');
                              _model.otpConfirmationResponse =
                                  await AuthGroup.confirmOtpCall.call(
                                phoneNumber: widget!.phonenumber,
                                otp: _model.pinCodeController!.text,
                                type: 'driver',
                                graphurl: FFAppConstants.graphqlurl,
                              );

                              if ((_model.otpConfirmationResponse?.succeeded ??
                                  true)) {
                                if (AuthGroup.confirmOtpCall.status(
                                      (_model.otpConfirmationResponse
                                              ?.jsonBody ??
                                          ''),
                                    ) ==
                                    'success') {
                                  logFirebaseEvent(
                                      'SubmitButton_update_app_state');
                                  FFAppState().authtoken =
                                      AuthGroup.confirmOtpCall.accessToken(
                                    (_model.otpConfirmationResponse?.jsonBody ??
                                        ''),
                                  )!;
                                  FFAppState().userid =
                                      AuthGroup.confirmOtpCall.userId(
                                    (_model.otpConfirmationResponse?.jsonBody ??
                                        ''),
                                  )!;
                                  FFAppState().username =
                                      AuthGroup.confirmOtpCall.name(
                                    (_model.otpConfirmationResponse?.jsonBody ??
                                        ''),
                                  )!;
                                  FFAppState().email =
                                      AuthGroup.confirmOtpCall.email(
                                    (_model.otpConfirmationResponse?.jsonBody ??
                                        ''),
                                  )!;
                                  FFAppState().partnerid =
                                      AuthGroup.confirmOtpCall.partnerId(
                                    (_model.otpConfirmationResponse?.jsonBody ??
                                        ''),
                                  )!;
                                  FFAppState().usertype =
                                      AuthGroup.confirmOtpCall.userType(
                                    (_model.otpConfirmationResponse?.jsonBody ??
                                        ''),
                                  )!;
                                  FFAppState().DriverId = getJsonField(
                                    (_model.otpConfirmationResponse?.jsonBody ??
                                        ''),
                                    r'''$.Otplogin.result.data.driver_id''',
                                  );
                                  FFAppState().mobilenumber =
                                      widget!.phonenumber!;
                                  FFAppState().progressPage = 'completed';
                                  FFAppState().update(() {});
                                  logFirebaseEvent('SubmitButton_action_block');
                                  await action_blocks
                                      .checkDiverRegistrationStatus(context);
                                  if (FFAppState().progressPage ==
                                      'completed') {
                                    logFirebaseEvent(
                                        'SubmitButton_backend_call');
                                    _model.registrationtypeCheck =
                                        await DriverDetailApisGroup
                                            .driverVehicleTypeCheckCall
                                            .call(
                                      driverId: FFAppState().DriverId,
                                      authToken: FFAppState().authtoken,
                                      graphurl: FFAppConstants.graphqlurl,
                                    );

                                    logFirebaseEvent(
                                        'SubmitButton_update_app_state');
                                    FFAppState().isCargo = functions
                                        .jsontoBoolCheck(DriverDetailApisGroup
                                            .driverVehicleTypeCheckCall
                                            .isCargo(
                                      (_model.registrationtypeCheck?.jsonBody ??
                                          ''),
                                    ))!;
                                    FFAppState().isRide = functions
                                        .jsontoBoolCheck(DriverDetailApisGroup
                                            .driverVehicleTypeCheckCall
                                            .isRide(
                                      (_model.registrationtypeCheck?.jsonBody ??
                                          ''),
                                    ))!;
                                    FFAppState().update(() {});
                                    if (!isWeb) {
                                      logFirebaseEvent(
                                          'SubmitButton_backend_call');
                                      _model.oneSignalPostResult =
                                          await DriverAPIGroup
                                              .oneSignalDriverPostCall
                                              .call(
                                        driverId: FFAppState().DriverId,
                                        key: FFAppState().OnesignalAppId,
                                        signalType:
                                            isAndroid ? 'android' : 'ios',
                                        authToken: FFAppState().authtoken,
                                        graphurl: FFAppConstants.graphqlurl,
                                      );

                                      if ((_model
                                              .oneSignalPostResult?.succeeded ??
                                          true)) {
                                        logFirebaseEvent(
                                            'SubmitButton_update_app_state');
                                        FFAppState().oneSignalUserId =
                                            DriverAPIGroup
                                                        .oneSignalDriverPostCall
                                                        .oneSignalUserId(
                                                      (_model.oneSignalPostResult
                                                              ?.jsonBody ??
                                                          ''),
                                                    ) !=
                                                    null
                                                ? DriverAPIGroup
                                                    .oneSignalDriverPostCall
                                                    .oneSignalUserId(
                                                    (_model.oneSignalPostResult
                                                            ?.jsonBody ??
                                                        ''),
                                                  )!
                                                : 0;
                                        FFAppState().update(() {});
                                      }
                                    }
                                    logFirebaseEvent(
                                        'SubmitButton_action_block');
                                    await action_blocks
                                        .driverStatusUpdate(context);
                                    logFirebaseEvent(
                                        'SubmitButton_action_block');
                                    await action_blocks.rideTypeUpdate(context);
                                    logFirebaseEvent(
                                        'SubmitButton_action_block');
                                    await action_blocks
                                        .updateLicenseDate(context);
                                    logFirebaseEvent(
                                        'SubmitButton_custom_action');
                                    await actions.notificationSubscription();
                                    logFirebaseEvent(
                                        'SubmitButton_action_block');
                                    await action_blocks.checkAppLocation(
                                      context,
                                      pageType: 'login',
                                    );
                                    logFirebaseEvent(
                                        'SubmitButton_custom_action');
                                    await actions.networkListen(
                                      context,
                                    );
                                    if (FFAppState().isLive == true) {
                                      logFirebaseEvent(
                                          'SubmitButton_navigate_to');

                                      context
                                          .goNamed(NoBookingWidget.routeName);
                                    } else {
                                      logFirebaseEvent(
                                          'SubmitButton_custom_action');
                                      await actions.updatelocalstore(
                                        FFAppState().authtoken,
                                        FFAppState().DriverId,
                                        FFAppState().language,
                                      );
                                      if (FFAppState().isRide) {
                                        logFirebaseEvent(
                                            'SubmitButton_navigate_to');

                                        context
                                            .goNamed(DashboardWidget.routeName);
                                      } else if (FFAppState().isCargo) {
                                        logFirebaseEvent(
                                            'SubmitButton_navigate_to');

                                        context
                                            .goNamed(DashboardWidget.routeName);
                                      } else {
                                        logFirebaseEvent(
                                            'SubmitButton_navigate_to');

                                        context
                                            .goNamed(DashboardWidget.routeName);
                                      }
                                    }
                                  } else {
                                    logFirebaseEvent(
                                        'SubmitButton_navigate_to');

                                    context.goNamed(
                                        DriverRegister2Widget.routeName);
                                  }
                                } else if (AuthGroup.confirmOtpCall.status(
                                      (_model.otpConfirmationResponse
                                              ?.jsonBody ??
                                          ''),
                                    ) ==
                                    'invalid') {
                                  logFirebaseEvent(
                                      'SubmitButton_custom_action');
                                  await actions.showToastMessage(
                                    context,
                                    'Invalid OTP...',
                                    'danger',
                                    5,
                                  );
                                  logFirebaseEvent(
                                      'SubmitButton_google_analytics_event');
                                  logFirebaseEvent(
                                    'Invalid OTP...',
                                    parameters: {
                                      'Param 1': widget!.phonenumber,
                                    },
                                  );
                                } else if (AuthGroup.confirmOtpCall.status(
                                      (_model.otpConfirmationResponse
                                              ?.jsonBody ??
                                          ''),
                                    ) ==
                                    'failure') {
                                  logFirebaseEvent(
                                      'SubmitButton_update_app_state');
                                  FFAppState().progressPage = 'register1';
                                  FFAppState().mobilenumber =
                                      widget!.phonenumber!;
                                  FFAppState().update(() {});
                                  logFirebaseEvent('SubmitButton_navigate_to');

                                  context.goNamed(
                                    VerifiedSuccessfullyWidget.routeName,
                                    queryParameters: {
                                      'phonenumber': serializeParam(
                                        widget!.phonenumber,
                                        ParamType.String,
                                      ),
                                    }.withoutNulls,
                                  );

                                  logFirebaseEvent(
                                      'SubmitButton_hide_snack_bar');
                                  ScaffoldMessenger.of(context)
                                      .hideCurrentSnackBar();
                                } else if ((functions.jsonToString(getJsonField(
                                          (_model.otpConfirmationResponse
                                                  ?.jsonBody ??
                                              ''),
                                          r'''$.Otplogin.result.data.state''',
                                        )) ==
                                        'on_hold') ||
                                    (functions.jsonToString(getJsonField(
                                          (_model.otpConfirmationResponse
                                                  ?.jsonBody ??
                                              ''),
                                          r'''$.Otplogin.result.data.state''',
                                        )) ==
                                        'rejected')) {
                                  logFirebaseEvent(
                                      'SubmitButton_custom_action');
                                  await actions.showToastMessage(
                                    context,
                                    functions.jsonToString(getJsonField(
                                              (_model.otpConfirmationResponse
                                                      ?.jsonBody ??
                                                  ''),
                                              r'''$.Otplogin.result.data.state''',
                                            )) ==
                                            'on_hold'
                                        ? 'Your account is Hold, please contact admin.'
                                        : 'Your account is Rejected, please contact admin.',
                                    'success',
                                    5,
                                  );
                                  logFirebaseEvent(
                                      'SubmitButton_google_analytics_event');
                                  logFirebaseEvent(
                                    functions.jsonToString(getJsonField(
                                              (_model.otpConfirmationResponse
                                                      ?.jsonBody ??
                                                  ''),
                                              r'''$.Otplogin.result.data.state''',
                                            )) ==
                                            'on_hold'
                                        ? 'Your account_is Hold, please_contact admin.'
                                        : 'Your_account_is_Rejected,_please_contact_admin.',
                                    parameters: {
                                      'Param 1': widget!.phonenumber,
                                    },
                                  );
                                }
                              } else {
                                logFirebaseEvent('SubmitButton_custom_action');
                                await actions.showToastMessage(
                                  context,
                                  'Error while getting data..',
                                  'error',
                                  5,
                                );
                                logFirebaseEvent(
                                    'SubmitButton_google_analytics_event');
                                logFirebaseEvent(
                                  'OTP_Submit_Event_Error',
                                  parameters: {
                                    'Param 1': widget!.phonenumber,
                                  },
                                );
                              }

                              safeSetState(() {});
                            },
                            text: FFLocalizations.of(context).getText(
                              'pybvt7ca' /* Continue */,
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
                                    fontSize: 19,
                                    letterSpacing: 0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                              borderSide: BorderSide(
                                color: Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 30.0, 15.0, 0.0),
                          child: Builder(
                            builder: (context) {
                              if (!_model.isResend) {
                                return Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 25.0, 0.0, 0.0),
                                      child: Text(
                                        FFLocalizations.of(context).getText(
                                          'knngnddm' /* Resend in  */,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .inputHintColor,
                                              fontSize: 16,
                                              letterSpacing: 0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                    FlutterFlowTimer(
                                      initialTime: _model.timerInitialTimeMs,
                                      getDisplayTime: (value) =>
                                          StopWatchTimer.getDisplayTime(
                                        value,
                                        hours: false,
                                        milliSecond: false,
                                      ),
                                      controller: _model.timerController,
                                      updateStateInterval:
                                          Duration(milliseconds: 1000),
                                      onChanged:
                                          (value, displayTime, shouldUpdate) {
                                        _model.timerMilliseconds = value;
                                        _model.timerValue = displayTime;
                                        if (shouldUpdate) safeSetState(() {});
                                      },
                                      onEnded: () async {
                                        logFirebaseEvent(
                                            'S_M_S_CODE_Timer_68mmt79a_ON_TIMER_END');
                                        logFirebaseEvent(
                                            'Timer_update_page_state');
                                        _model.isResend = true;
                                        safeSetState(() {});
                                      },
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontStyle,
                                            ),
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                  ],
                                );
                              } else {
                                return FFButtonWidget(
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'S_M_S_CODE_PAGE_RESEND_O_T_P_BTN_ON_TAP');
                                    logFirebaseEvent(
                                        'Button_clear_text_fields_pin_codes');
                                    safeSetState(() {
                                      _model.pinCodeController?.clear();
                                    });
                                    logFirebaseEvent('Button_backend_call');
                                    _model.sentOtpResponse =
                                        await AuthGroup.sendOtpCall.call(
                                      smsCode: '2342s',
                                      phoneNumber: widget!.phonenumber,
                                      type: 'driver',
                                      graphurl: FFAppConstants.graphqlurl,
                                    );

                                    if ((_model.sentOtpResponse?.succeeded ??
                                        true)) {
                                      logFirebaseEvent('Button_custom_action');
                                      await actions.showToastMessage(
                                        context,
                                        'OTP Sent Successfully!!!',
                                        'success',
                                        5,
                                      );
                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.isResend = false;
                                      safeSetState(() {});
                                      logFirebaseEvent('Button_timer');
                                      _model.timerController.onResetTimer();

                                      logFirebaseEvent('Button_timer');
                                      _model.timerController.onStartTimer();
                                    } else {
                                      logFirebaseEvent('Button_custom_action');
                                      await actions.showToastMessage(
                                        context,
                                        'Error while sent OTP...',
                                        'success',
                                        5,
                                      );
                                    }

                                    safeSetState(() {});
                                  },
                                  text: FFLocalizations.of(context).getText(
                                    'yv6s6e7p' /* Resend OTP */,
                                  ),
                                  options: FFButtonOptions(
                                    height: 30.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 0.0, 24.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Color(0x00FFFFFF),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                );
                              }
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
      ),
    );
  }
}
