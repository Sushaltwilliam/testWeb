import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'login_model.dart';
export 'login_model.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  static String routeName = 'Login';
  static String routePath = '/login';

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  late LoginModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoginModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Login'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('LOGIN_PAGE_Login_ON_INIT_STATE');
      if (!isWeb) {
        logFirebaseEvent('Login_custom_action');
        await actions.storeOnesignalKey(
          FFAppConstants.oneSignalAppId,
        );
      }
      if (isAndroid) {}
      logFirebaseEvent('Login_update_app_state');
      FFAppState().registerStep2 = functions.registerForm2Json(
          'vehicleSearch', _model.emptyJson, FFAppState().registerStep2)!;
      FFAppState().update(() {});
      logFirebaseEvent('Login_update_app_state');
      FFAppState().registerStep2 = functions.registerForm2Json(
          'Year', _model.emptyJson, FFAppState().registerStep2)!;
      FFAppState().update(() {});
      logFirebaseEvent('Login_update_app_state');
      FFAppState().registerStep2 = functions.registerForm2Json(
          'Color', _model.emptyJson, FFAppState().registerStep2)!;
      FFAppState().update(() {});
      logFirebaseEvent('Login_update_app_state');
      FFAppState().registerStep2 = functions.registerForm2Json(
          'number', _model.emptyJson, FFAppState().registerStep2)!;
      FFAppState().update(() {});
    });

    _model.phoneNumberTextController ??= TextEditingController();
    _model.phoneNumberFocusNode ??= FocusNode();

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
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/images/Group_1000003993.png',
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: 200.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 50.0, 15.0, 0.0),
                    child: Text(
                      FFLocalizations.of(context).getText(
                        'nf5o7b41' /* Log into your account */,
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
                    child: Text(
                      FFLocalizations.of(context).getText(
                        'wxv9uwff' /* Welcome to SEMJA, enter your d... */,
                      ),
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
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
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 10.0),
                                child: Text(
                                  FFLocalizations.of(context).getText(
                                    '9or67e3c' /* Phone Number */,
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
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              TextFormField(
                                controller: _model.phoneNumberTextController,
                                focusNode: _model.phoneNumberFocusNode,
                                onChanged: (_) => EasyDebounce.debounce(
                                  '_model.phoneNumberTextController',
                                  Duration(milliseconds: 0),
                                  () async {
                                    logFirebaseEvent(
                                        'LOGIN_PhoneNumber_ON_TEXTFIELD_CHANGE');
                                    if (functions.strToLng(_model
                                            .phoneNumberTextController.text) ==
                                        10) {
                                      logFirebaseEvent(
                                          'PhoneNumber_custom_action');
                                      await actions.keyboardClose(
                                        context,
                                      );
                                    }
                                  },
                                ),
                                autofocus: false,
                                textInputAction: TextInputAction.done,
                                obscureText: false,
                                decoration: InputDecoration(
                                  hintText: FFLocalizations.of(context).getText(
                                    'y7ili5hv' /* Enter your phone number */,
                                  ),
                                  hintStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .inputHintColor,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color(0x00000000),
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  filled: true,
                                  fillColor: FlutterFlowTheme.of(context)
                                      .inputBackground,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .inputHintColor,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                maxLength: 10,
                                maxLengthEnforcement:
                                    MaxLengthEnforcement.enforced,
                                buildCounter: (context,
                                        {required currentLength,
                                        required isFocused,
                                        maxLength}) =>
                                    null,
                                keyboardType: TextInputType.number,
                                validator: _model
                                    .phoneNumberTextControllerValidator
                                    .asValidator(context),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9]'))
                                ],
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 15.0, 15.0, 0.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              print('🔵 DEBUG: Login button pressed!');
                              print(
                                  '🔵 DEBUG: Phone number: ${_model.phoneNumberTextController.text}');

                              logFirebaseEvent(
                                  'LOGIN_PAGE_SubmitButton_ON_TAP');
                              logFirebaseEvent('SubmitButton_validate_form');

                              print('🔵 DEBUG: Checking form validation...');
                              if (_model.formKey.currentState == null ||
                                  !_model.formKey.currentState!.validate()) {
                                print('🔴 DEBUG: Form validation FAILED!');
                                await actions.showToastMessage(
                                  context,
                                  'Please enter a valid 10-digit phone number',
                                  'error',
                                  5,
                                );
                                return;
                              }
                              print('✅ DEBUG: Form validation PASSED!');

                              logFirebaseEvent('SubmitButton_action_block');
                              print(
                                  '🔵 DEBUG: Checking internet connection...');
                              _model.internetStatus = await action_blocks
                                  .internetStatusCheck(context);
                              print(
                                  '🔵 DEBUG: Internet status: ${_model.internetStatus}');

                              if (_model.internetStatus == 'yes') {
                                print(
                                    '✅ DEBUG: Internet available, calling sendOTP API...');
                                logFirebaseEvent('SubmitButton_backend_call');
                                _model.sentOtpResponse =
                                    await AuthGroup.sendOtpCall.call(
                                  smsCode: '2342s',
                                  phoneNumber:
                                      _model.phoneNumberTextController.text,
                                  type: 'driver',
                                  graphurl: FFAppConstants.graphqlurl,
                                );

                                print('🔵 DEBUG: API Response received');
                                print(
                                    '🔵 DEBUG: API succeeded: ${_model.sentOtpResponse?.succeeded}');
                                print(
                                    '🔵 DEBUG: API response body: ${_model.sentOtpResponse?.jsonBody}');

                                if ((_model.sentOtpResponse?.succeeded ??
                                    true)) {
                                  print(
                                      '✅ DEBUG: OTP sent successfully, navigating to SMS verification...');
                                  logFirebaseEvent('SubmitButton_navigate_to');

                                  context.pushNamed(
                                    SMSCodeWidget.routeName,
                                    queryParameters: {
                                      'phonenumber': serializeParam(
                                        _model.phoneNumberTextController.text,
                                        ParamType.String,
                                      ),
                                    }.withoutNulls,
                                  );

                                  if (FFAppState().isLive == true) {
                                    logFirebaseEvent(
                                        'SubmitButton_custom_action');
                                    await actions.showToastMessage(
                                      context,
                                      'OTP Sent Successfully!!!',
                                      'success',
                                      5,
                                    );
                                  } else {
                                    logFirebaseEvent(
                                        'SubmitButton_custom_action');
                                    await actions.showToastMessage(
                                      context,
                                      'OTP Sent Successfully!!!',
                                      'success',
                                      5,
                                    );
                                  }
                                } else {
                                  print('🔴 DEBUG: API call failed!');
                                  logFirebaseEvent(
                                      'SubmitButton_custom_action');
                                  await actions.showToastMessage(
                                    context,
                                    'Error While Send OTP...',
                                    'error',
                                    5,
                                  );
                                  logFirebaseEvent('SubmitButton_backend_call');
                                  _model.insertotpissue = await DriverAPIGroup
                                      .insertOtpIssuesCall
                                      .call(
                                    authToken: FFAppState().authtoken,
                                    graphurl: FFAppConstants.graphqlurl,
                                    checkType: 'driver',
                                    phoneNumber:
                                        _model.phoneNumberTextController.text,
                                  );

                                  logFirebaseEvent(
                                      'SubmitButton_google_analytics_event');
                                  logFirebaseEvent(
                                    'OTP_Not_Sent',
                                    parameters: {
                                      'Param 1':
                                          _model.phoneNumberTextController.text,
                                    },
                                  );
                                }
                              } else {
                                print('🔴 DEBUG: No internet connection!');
                                logFirebaseEvent('SubmitButton_custom_action');
                                await actions.showToastMessage(
                                  context,
                                  'No Internet.Please Connet To Internet',
                                  'error',
                                  5,
                                );
                                logFirebaseEvent(
                                    'SubmitButton_google_analytics_event');
                                logFirebaseEvent(
                                  'No_Internet_OTP',
                                  parameters: {
                                    'Param 1':
                                        _model.phoneNumberTextController.text,
                                  },
                                );
                              }

                              print('🔵 DEBUG: Button handler complete!');
                              safeSetState(() {});
                            },
                            text: FFLocalizations.of(context).getText(
                              'nol1cslg' /* Continue */,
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
                              borderSide: BorderSide(
                                color: Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]
                    .addToStart(SizedBox(height: 15.0))
                    .addToEnd(SizedBox(height: 15.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
