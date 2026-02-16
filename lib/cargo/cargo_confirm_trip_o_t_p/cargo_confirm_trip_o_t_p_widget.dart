import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'cargo_confirm_trip_o_t_p_model.dart';
export 'cargo_confirm_trip_o_t_p_model.dart';

class CargoConfirmTripOTPWidget extends StatefulWidget {
  const CargoConfirmTripOTPWidget({
    super.key,
    required this.refreshAction,
    required this.bookingId,
    required this.attachment,
    required this.attachmentCount,
  });

  final Future Function()? refreshAction;
  final int? bookingId;
  final dynamic attachment;
  final int? attachmentCount;

  @override
  State<CargoConfirmTripOTPWidget> createState() =>
      _CargoConfirmTripOTPWidgetState();
}

class _CargoConfirmTripOTPWidgetState extends State<CargoConfirmTripOTPWidget> {
  late CargoConfirmTripOTPModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CargoConfirmTripOTPModel());

    _model.pinCodeFocusNode ??= FocusNode();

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

    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(0.0),
          bottomRight: Radius.circular(0.0),
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, -1.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 10.0),
                  child: Text(
                    FFLocalizations.of(context).getText(
                      'etr29h3f' /* Enter OTP to Confirm Cargo  */,
                    ),
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).textHead,
                          fontSize: 23.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                child: Text(
                  FFLocalizations.of(context).getText(
                    'gcw56a0v' /* Please enter the 4- digit acti... */,
                  ),
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).textColor60Percent,
                        fontSize: 15.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                child: PinCodeTextField(
                  autoDisposeControllers: false,
                  appContext: context,
                  length: 4,
                  textStyle: FlutterFlowTheme.of(context).bodyLarge.override(
                        font: GoogleFonts.poppins(
                          fontWeight:
                              FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                      ),
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  enableActiveFill: true,
                  autoFocus: true,
                  focusNode: _model.pinCodeFocusNode,
                  enablePinAutofill: false,
                  errorTextSpace: 16.0,
                  showCursor: true,
                  cursorColor: FlutterFlowTheme.of(context).primary,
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
                    shape: PinCodeFieldShape.box,
                    activeColor: FlutterFlowTheme.of(context).inputBackground,
                    inactiveColor: FlutterFlowTheme.of(context).inputBackground,
                    selectedColor: FlutterFlowTheme.of(context).buttonGreen,
                  ),
                  controller: _model.pinCodeController,
                  onChanged: (_) {},
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator:
                      _model.pinCodeControllerValidator.asValidator(context),
                ),
              ),
              if (_model.isNotValid)
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                    child: Text(
                      FFLocalizations.of(context).getText(
                        '4vvdejgv' /* Not a Valid Code */,
                      ),
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.roboto(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).error,
                            fontSize: 15.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                  child: FFButtonWidget(
                    onPressed: () async {
                      logFirebaseEvent(
                          'CARGO_CONFIRM_TRIP_O_T_P_SUBMIT_BTN_ON_T');
                      if (_model.pinCodeController!.text != '') {
                        logFirebaseEvent('Button_backend_call');
                        _model.confirmOTP =
                            await CargoGroup.cargoOTPConfirmCall.call(
                          authToken: FFAppState().authtoken,
                          cargoBookingId: widget.bookingId,
                          otp: int.tryParse(_model.pinCodeController!.text),
                          graphurl: FFAppConstants.graphqlurl,
                        );

                        if ((_model.confirmOTP?.succeeded ?? true)) {
                          if (CargoGroup.cargoOTPConfirmCall.count(
                                (_model.confirmOTP?.jsonBody ?? ''),
                              ) ==
                              1) {
                            logFirebaseEvent('Button_update_component_state');
                            _model.isNotValid = false;
                            safeSetState(() {});
                            logFirebaseEvent('Button_backend_call');
                            await CargoGroup.cargoTransitStatusUpdateCall.call(
                              authToken: FFAppState().authtoken,
                              cargoBookingId: widget.bookingId,
                              graphurl: FFAppConstants.graphqlurl,
                            );

                            if (widget.attachmentCount! > 0) {
                              logFirebaseEvent('Button_backend_call');
                              _model.cargoImageUpload = await DriverAPIGroup
                                  .cargoImageCreationCall
                                  .call(
                                authToken: FFAppState().authtoken,
                                cargoBookingId: widget.bookingId,
                                cargoImageLineIrAttachmentRelsJson:
                                    widget.attachment,
                                graphurl: FFAppConstants.graphqlurl,
                              );
                            }
                            logFirebaseEvent('Button_execute_callback');
                            await widget.refreshAction?.call();
                            logFirebaseEvent('Button_dismiss_dialog');
                            Navigator.pop(context);
                          } else {
                            logFirebaseEvent('Button_update_component_state');
                            _model.isNotValid = true;
                            safeSetState(() {});
                          }
                        } else {
                          logFirebaseEvent('Button_custom_action');
                          await actions.showToastMessage(
                            context,
                            'Something Went Wrong. Please try Agagin',
                            'error',
                            5,
                          );
                        }
                      }

                      safeSetState(() {});
                    },
                    text: FFLocalizations.of(context).getText(
                      'myuz3syh' /* Submit */,
                    ),
                    options: FFButtonOptions(
                      width: 240.0,
                      height: 51.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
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
                                color: FlutterFlowTheme.of(context).white,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
