import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'cancel_drive_cargo_model.dart';
export 'cancel_drive_cargo_model.dart';

class CancelDriveCargoWidget extends StatefulWidget {
  const CancelDriveCargoWidget({
    super.key,
    required this.bookingId,
  });

  final int? bookingId;

  @override
  State<CancelDriveCargoWidget> createState() => _CancelDriveCargoWidgetState();
}

class _CancelDriveCargoWidgetState extends State<CancelDriveCargoWidget> {
  late CancelDriveCargoModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CancelDriveCargoModel());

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

    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsets.all(15.0),
        child: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'ioe1oc0d' /* Cancel Cargo ? */,
                        ),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).textHead,
                              fontSize: 22.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ],
                ),
                FutureBuilder<ApiCallResponse>(
                  future: _model.cancelRide(
                    requestFn: () => DriverAPIGroup.cancelRideCall.call(
                      authToken: FFAppState().authtoken,
                      driver: true,
                      bookType: 'cargo',
                      graphurl: FFAppConstants.graphqlurl,
                    ),
                  ),
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 40.0,
                          height: 40.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              FlutterFlowTheme.of(context).buttonGreen,
                            ),
                          ),
                        ),
                      );
                    }
                    final listViewCancelRideResponse = snapshot.data!;

                    return Builder(
                      builder: (context) {
                        final cancelDrive = DriverAPIGroup.cancelRideCall
                                .driverCancelDrive(
                                  listViewCancelRideResponse.jsonBody,
                                )
                                ?.toList() ??
                            [];

                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: cancelDrive.length,
                          separatorBuilder: (_, __) => SizedBox(height: 15.0),
                          itemBuilder: (context, cancelDriveIndex) {
                            final cancelDriveItem =
                                cancelDrive[cancelDriveIndex];
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'CANCEL_DRIVE_CARGO_Row_jcy9jwdf_ON_TAP');
                                logFirebaseEvent('Row_update_component_state');
                                _model.selectedid = cancelDriveIndex;
                                _model.selectedJson = cancelDriveItem;
                                safeSetState(() {});
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      valueOrDefault<String>(
                                        functions.isNull(valueOrDefault<String>(
                                          FFAppState().language == 'tamil'
                                              ? getJsonField(
                                                  cancelDriveItem,
                                                  r'''$.booking_cancel_reason_tamil''',
                                                ).toString()
                                              : getJsonField(
                                                  cancelDriveItem,
                                                  r'''$.booking_cancel_reason''',
                                                ).toString(),
                                          '-',
                                        )),
                                        '-',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .textHead,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Container(
                                    width: 20.0,
                                    height: 20.0,
                                    decoration: BoxDecoration(
                                      color: valueOrDefault<Color>(
                                        functions.jsonToInteger(getJsonField(
                                                  cancelDriveItem,
                                                  r'''$.id''',
                                                )) ==
                                                getJsonField(
                                                  _model.selectedJson,
                                                  r'''$.id''',
                                                )
                                            ? FlutterFlowTheme.of(context)
                                                .buttonGreen
                                            : Color(0x00000000),
                                        FlutterFlowTheme.of(context)
                                            .buttonGreen,
                                      ),
                                      borderRadius: BorderRadius.circular(50.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .inputBorderColor,
                                        width: 3.0,
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 10.0)),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 20.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'CANCEL_DRIVE_CARGO_COMP_NO_BTN_ON_TAP');
                            logFirebaseEvent('Button_dismiss_dialog');
                            Navigator.pop(context);
                          },
                          text: FFLocalizations.of(context).getText(
                            'q17pxx60' /* No */,
                          ),
                          options: FFButtonOptions(
                            width: MediaQuery.sizeOf(context).width * 0.5,
                            height: 51.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFFF0F4F8),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).textHead,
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
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                      Expanded(
                        child: FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'CANCEL_DRIVE_CARGO_COMP_YES_BTN_ON_TAP');
                            currentUserLocationValue =
                                await getCurrentUserLocation(
                                    defaultLocation: LatLng(0.0, 0.0));
                            if (getJsonField(
                                  _model.selectedJson,
                                  r'''$.id''',
                                ) !=
                                null) {
                              logFirebaseEvent('Button_backend_call');
                              _model.cargobookView = await CargoGroup
                                  .cargoBookingViewConfirmCall
                                  .call(
                                authToken: FFAppState().authtoken,
                                cargoBookingId: widget.bookingId,
                                driverId: FFAppState().DriverId,
                                graphurl: FFAppConstants.graphqlurl,
                              );

                              logFirebaseEvent('Button_backend_call');
                              _model.cancelLoactionUpdate = await CargoGroup
                                  .cancelLocationUpdateCall
                                  .call(
                                authToken: FFAppState().authtoken,
                                graphurl: FFAppConstants.graphqlurl,
                                id: widget.bookingId,
                                cancelLocation:
                                    currentUserLocationValue?.toString(),
                              );

                              if ((_model.cancelLoactionUpdate?.succeeded ??
                                  true)) {
                                if (CargoGroup.cargoBookingViewConfirmCall
                                        .bookingStatus(
                                      (_model.cargobookView?.jsonBody ?? ''),
                                    ) ==
                                    'confirm') {
                                  logFirebaseEvent('Button_backend_call');
                                  _model.canceldraft = await CargoGroup
                                      .cargoRechangeToDraftCall
                                      .call(
                                    graphurl: FFAppConstants.graphqlurl,
                                    authToken: FFAppState().authtoken,
                                    driverId: FFAppState().DriverId,
                                    bookingId: widget.bookingId,
                                  );

                                  logFirebaseEvent('Button_backend_call');
                                  _model.firstCancelReasonUpdate =
                                      await CargoGroup
                                          .firstCancelReasonUpdateCall
                                          .call(
                                    authToken: FFAppState().authtoken,
                                    graphurl: FFAppConstants.graphqlurl,
                                    id: widget.bookingId,
                                    firstCancelReason: getJsonField(
                                      _model.selectedJson,
                                      r'''$.booking_cancel_reason''',
                                    ).toString(),
                                  );

                                  if ((_model
                                          .firstCancelReasonUpdate?.succeeded ??
                                      true)) {
                                    logFirebaseEvent('Button_dismiss_dialog');
                                    Navigator.pop(context);
                                    logFirebaseEvent('Button_custom_action');
                                    await actions.showToastMessage(
                                      context,
                                      'Booking Canelled Successfully',
                                      'success',
                                      4,
                                    );
                                    logFirebaseEvent('Button_navigate_back');
                                    context.safePop();
                                  }
                                } else {
                                  logFirebaseEvent('Button_backend_call');
                                  _model.cancelBooking121 = await CargoGroup
                                      .cargoCancelReasonCall
                                      .call(
                                    cargoBookingId: widget.bookingId,
                                    cancelBy: 'driver',
                                    authToken: FFAppState().authtoken,
                                    cancelReasonId: getJsonField(
                                      _model.selectedJson,
                                      r'''$.id''',
                                    ),
                                    graphurl: FFAppConstants.graphqlurl,
                                  );

                                  if ((_model.cancelBooking121?.succeeded ??
                                      true)) {
                                    logFirebaseEvent('Button_dismiss_dialog');
                                    Navigator.pop(context);
                                    logFirebaseEvent('Button_custom_action');
                                    await actions.showToastMessage(
                                      context,
                                      'Booking Canelled Successfully',
                                      'success',
                                      4,
                                    );
                                    logFirebaseEvent('Button_navigate_back');
                                    context.safePop();
                                  }
                                }
                              }
                            } else {
                              logFirebaseEvent('Button_custom_action');
                              await actions.showToastMessage(
                                context,
                                'Select reason to cancel booking',
                                'success',
                                4,
                              );
                            }

                            safeSetState(() {});
                          },
                          text: FFLocalizations.of(context).getText(
                            '0otxhhws' /* Yes */,
                          ),
                          options: FFButtonOptions(
                            width: MediaQuery.sizeOf(context).width * 0.5,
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
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(11.0),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 20.0)),
                  ),
                ),
              ].divide(SizedBox(height: 20.0)),
            ),
          ),
        ),
      ),
    );
  }
}
