import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'other_driver_bids_model.dart';
export 'other_driver_bids_model.dart';

class OtherDriverBidsWidget extends StatefulWidget {
  const OtherDriverBidsWidget({
    super.key,
    required this.bookingId,
    required this.drivertransId,
    required this.refreshAction,
  });

  final int? bookingId;
  final int? drivertransId;
  final Future Function(String status)? refreshAction;

  @override
  State<OtherDriverBidsWidget> createState() => _OtherDriverBidsWidgetState();
}

class _OtherDriverBidsWidgetState extends State<OtherDriverBidsWidget> {
  late OtherDriverBidsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OtherDriverBidsModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('OTHER_DRIVER_BIDS_OtherDriverBids_ON_INI');
      logFirebaseEvent('OtherDriverBids_custom_action');
      await actions.bookingOtherBidSubscription(
        widget.bookingId,
      );
      logFirebaseEvent('OtherDriverBids_backend_call');
      _model.bookingTranResult =
          await DriverAPIGroup.driverBookingTranscationCall.call(
        bookingid: widget.bookingId,
        driverid: FFAppState().DriverId,
        authToken: FFAppState().authtoken,
        graphurl: FFAppConstants.graphqlurl,
      );

      if ((_model.bookingTranResult?.succeeded ?? true)) {
        logFirebaseEvent('OtherDriverBids_update_component_state');
        _model.raisingFare =
            DriverAPIGroup.driverBookingTranscationCall.driverAmount(
          (_model.bookingTranResult?.jsonBody ?? ''),
        )!;
        _model.currentFare =
            DriverAPIGroup.driverBookingTranscationCall.driverAmount(
          (_model.bookingTranResult?.jsonBody ?? ''),
        )!;
        safeSetState(() {});
      }
      logFirebaseEvent('OtherDriverBids_backend_call');
      _model.bookingTransResultload =
          await DriverAPIGroup.bookingBidsTransCall.call(
        bookingId: widget.bookingId,
        authToken: FFAppState().authtoken,
        driverId: FFAppState().DriverId,
        graphurl: FFAppConstants.graphqlurl,
      );

      logFirebaseEvent('OtherDriverBids_update_component_state');
      _model.position = functions.findBidingPosition(
          DriverAPIGroup.bookingBidsTransCall
              .amountList(
                (_model.bookingTransResultload?.jsonBody ?? ''),
              )
              ?.toList(),
          DriverAPIGroup.bookingBidsTransCall
              .transIdList(
                (_model.bookingTransResultload?.jsonBody ?? ''),
              )
              ?.toList(),
          FFAppState().DriverId);
      safeSetState(() {});
    });

    _model.textFieldFocusNode ??= FocusNode();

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

    return FutureBuilder<ApiCallResponse>(
      future: _model
          .driverBookingTransaction(
        requestFn: () => DriverAPIGroup.driverBookingTranscationCall.call(
          bookingid: widget.bookingId,
          driverid: FFAppState().DriverId,
          authToken: FFAppState().authtoken,
          graphurl: FFAppConstants.graphqlurl,
        ),
      )
          .then((result) {
        _model.apiRequestCompleted = true;
        return result;
      }),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: SizedBox(
              width: 30.0,
              height: 30.0,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).buttonGreen,
                ),
              ),
            ),
          );
        }
        final stackDriverBookingTranscationResponse = snapshot.data!;

        return Stack(
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(15.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          logFirebaseEvent(
                                              'OTHER_DRIVER_BIDS_Icon_bv36ao2w_ON_TAP');
                                          logFirebaseEvent('Icon_bottom_sheet');
                                          Navigator.pop(context);
                                        },
                                        child: Icon(
                                          Icons.arrow_back_ios_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .backArrowColor,
                                          size: 24.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Expanded(
                                    child: Text(
                                      FFLocalizations.of(context).getText(
                                        '25546f6q' /* Other Bids */,
                                      ),
                                      textAlign: TextAlign.center,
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
                                            color: FlutterFlowTheme.of(context)
                                                .textHead,
                                            fontSize: 19.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color: Color(0xFF3C3C3C),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 10.0, 15.0, 10.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    valueOrDefault<String>(
                                      functions.isNull(DriverAPIGroup
                                          .driverBookingTranscationCall
                                          .customerSeqNumber(
                                        stackDriverBookingTranscationResponse
                                            .jsonBody,
                                      )),
                                      '-',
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
                                          color: FlutterFlowTheme.of(context)
                                              .white,
                                          fontSize: 15.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'rb43i6bf' /* Customer Price :  */,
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
                                          color: FlutterFlowTheme.of(context)
                                              .white,
                                          fontSize: 15.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      valueOrDefault<String>(
                                        functions.amountSymbol(
                                            FFAppState()
                                                .customerBidingOffer
                                                .toString(),
                                            FFAppState().amountsymbol),
                                        '-',
                                      ),
                                      textAlign: TextAlign.end,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .white,
                                            fontSize: 15.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.BookingNegotiation(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: (transStatus) async {
                                logFirebaseEvent(
                                    'OTHER_DRIVER_BIDS_Container_lnvci9jp_CAL');
                                logFirebaseEvent(
                                    'BookingNegotiation_refresh_database_requ');
                                safeSetState(() {
                                  _model.clearDriverBookingTransactionCache();
                                  _model.apiRequestCompleted = false;
                                });
                                await _model.waitForApiRequestCompleted();
                                logFirebaseEvent(
                                    'BookingNegotiation_execute_callback');
                                await widget.refreshAction?.call(
                                  'update',
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.BookingConfirm(
                              width: 0.0,
                              height: 0.0,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OTHER_DRIVER_BIDS_Container_3xzkhido_CAL');
                                logFirebaseEvent('BookingConfirm_bottom_sheet');
                                Navigator.pop(context);
                                logFirebaseEvent(
                                    'BookingConfirm_execute_callback');
                                await widget.refreshAction?.call(
                                  'confirm',
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.BookingCancelUser(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OTHER_DRIVER_BIDS_Container_fcyqqcte_CAL');
                                logFirebaseEvent(
                                    'BookingCancelUser_bottom_sheet');
                                Navigator.pop(context);
                                logFirebaseEvent(
                                    'BookingCancelUser_custom_action');
                                await actions.showToastMessage(
                                  context,
                                  'Ride has been cancelled by customer',
                                  'success',
                                  5,
                                );
                                logFirebaseEvent(
                                    'BookingCancelUser_execute_callback');
                                await widget.refreshAction?.call(
                                  'cancel',
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.BookingConfirmOtherUser(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OTHER_DRIVER_BIDS_Container_2oodqqaj_CAL');
                                logFirebaseEvent(
                                    'BookingConfirmOtherUser_bottom_sheet');
                                Navigator.pop(context);
                                logFirebaseEvent(
                                    'BookingConfirmOtherUser_custom_action');
                                await actions.showToastMessage(
                                  context,
                                  'Ride has been confirmed by other driver',
                                  'success',
                                  5,
                                );
                                logFirebaseEvent(
                                    'BookingConfirmOtherUser_execute_callback');
                                await widget.refreshAction?.call(
                                  'otherdriver',
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.BookingNegotiationDriver(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OTHER_DRIVER_BIDS_Container_85vk439x_CAL');
                                logFirebaseEvent(
                                    'BookingNegotiationDriver_backend_call');
                                _model.bookingTransResultaction =
                                    await DriverAPIGroup.bookingBidsTransCall
                                        .call(
                                  bookingId: widget.bookingId,
                                  authToken: FFAppState().authtoken,
                                  driverId: FFAppState().DriverId,
                                  graphurl: FFAppConstants.graphqlurl,
                                );

                                logFirebaseEvent(
                                    'BookingNegotiationDriver_update_componen');
                                _model.position = functions.findBidingPosition(
                                    DriverAPIGroup.bookingBidsTransCall
                                        .amountList(
                                          (_model.bookingTransResultaction
                                                  ?.jsonBody ??
                                              ''),
                                        )
                                        ?.toList(),
                                    DriverAPIGroup.bookingBidsTransCall
                                        .transIdList(
                                          (_model.bookingTransResultaction
                                                  ?.jsonBody ??
                                              ''),
                                        )
                                        ?.toList(),
                                    FFAppState().DriverId);
                                safeSetState(() {});

                                safeSetState(() {});
                              },
                            ),
                          ),
                        ].divide(SizedBox(width: 10.0)),
                      ),
                    ],
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      primary: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Builder(
                            builder: (context) {
                              final otherBids =
                                  FFAppState().OtherDriverBids.toList();

                              return ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  0,
                                  15.0,
                                  0,
                                  330.0,
                                ),
                                primary: false,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: otherBids.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.0),
                                itemBuilder: (context, otherBidsIndex) {
                                  final otherBidsItem =
                                      otherBids[otherBidsIndex];
                                  return Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        15.0, 0.0, 15.0, 0.0),
                                    child: Container(
                                      width: 100.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 4.0,
                                            color: Color(0x33000000),
                                            offset: Offset(
                                              0.0,
                                              2.0,
                                            ),
                                          )
                                        ],
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        border: Border.all(
                                          color: FFAppState().DriverId ==
                                                  getJsonField(
                                                    otherBidsItem,
                                                    r'''$.vb_driver_master.id''',
                                                  )
                                              ? FlutterFlowTheme.of(context)
                                                  .buttonGreen
                                              : Color(0x00000000),
                                          width: 2.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            10.0, 10.0, 10.0, 10.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.7,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                    ),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Container(
                                                          width: 36.0,
                                                          height: 36.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .starYellow,
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    2.0),
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50.0),
                                                              child:
                                                                  Image.network(
                                                                functions.imageConverterFAQ(
                                                                    valueOrDefault<int>(
                                                                      getJsonField(
                                                                        otherBidsItem,
                                                                        r'''$.vb_driver_master.id''',
                                                                      ),
                                                                      0,
                                                                    ),
                                                                    'vb.driver.master',
                                                                    FFAppConstants.weburl,
                                                                    'image')!,
                                                                width: 300.0,
                                                                height: 200.0,
                                                                fit: BoxFit
                                                                    .contain,
                                                                alignment:
                                                                    Alignment(
                                                                        0.0,
                                                                        -1.0),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            FFAppState().DriverId ==
                                                                    getJsonField(
                                                                      otherBidsItem,
                                                                      r'''$.vb_driver_master.id''',
                                                                    )
                                                                ? 'You'
                                                                : getJsonField(
                                                                    otherBidsItem,
                                                                    r'''$.vb_driver_master.driver_seq''',
                                                                  ).toString(),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 5.0)),
                                                    ),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    Container(
                                                      width: 22.0,
                                                      height: 22.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .chatRightBorder,
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  2.0),
                                                          child: Text(
                                                            (otherBidsIndex +
                                                                    (functions
                                                                        .changeStringToInt(
                                                                            '1')!))
                                                                .toString(),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .white,
                                                                  fontSize:
                                                                      10.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.3,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textHead,
                                                        ),
                                                      ),
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  8.0),
                                                          child: Text(
                                                            valueOrDefault<
                                                                String>(
                                                              functions.amountSymbol(
                                                                  getJsonField(
                                                                    otherBidsItem,
                                                                    r'''$.amount''',
                                                                  ).toString(),
                                                                  FFAppState().amountsymbol),
                                                              '-',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .roboto(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .textHead,
                                                                  fontSize:
                                                                      15.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                              ].divide(SizedBox(width: 10.0)),
                                            ),
                                          ].divide(SizedBox(height: 5.0)),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: Container(
                width: MediaQuery.sizeOf(context).width * 1.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: Color(0x33000000),
                      offset: Offset(
                        0.0,
                        2.0,
                      ),
                    )
                  ],
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(0.0),
                    bottomRight: Radius.circular(0.0),
                    topLeft: Radius.circular(20.0),
                    topRight: Radius.circular(20.0),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        FFLocalizations.of(context).getText(
                          'dcwfsn80' /* Your Bid */,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).textHead,
                              fontSize: 18.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      if (_model.position != 0)
                        RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: FFLocalizations.of(context).getText(
                                  'kqsfyacu' /* (Your are in  */,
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
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text: valueOrDefault<String>(
                                  functions.driverPositionOrdinalNumbers(
                                      _model.position.toString()),
                                  '0',
                                ),
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text: FFLocalizations.of(context).getText(
                                  'vizqj47e' /*  position ) */,
                                ),
                                style: TextStyle(),
                              )
                            ],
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
                      Builder(
                        builder: (context) {
                          if (!_model.isNegotiations) {
                            return Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color:
                                          FlutterFlowTheme.of(context).textHead,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(10.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        FFButtonWidget(
                                          onPressed: () async {
                                            logFirebaseEvent(
                                                'OTHER_DRIVER_BIDS_COMP_10_BTN_ON_TAP');
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.raisingFare =
                                                _model.raisingFare + -10;
                                            _model.isIncreasefare = true;
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.raisingFare = DriverAPIGroup
                                                        .driverBookingTranscationCall
                                                        .minBidPrice(
                                                      stackDriverBookingTranscationResponse
                                                          .jsonBody,
                                                    )! <
                                                    _model.raisingFare
                                                ? _model.raisingFare
                                                : DriverAPIGroup
                                                    .driverBookingTranscationCall
                                                    .minBidPrice(
                                                    stackDriverBookingTranscationResponse
                                                        .jsonBody,
                                                  )!;
                                            safeSetState(() {});
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'fqwh50vg' /* - 10 */,
                                          ),
                                          options: FFButtonOptions(
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    24.0, 0.0, 24.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: FlutterFlowTheme.of(context)
                                                .locationRed,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                                      color: Colors.white,
                                                      fontSize: 13.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                            elevation: 0.0,
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 0.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          showLoadingIndicator: false,
                                        ),
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .containerBorder,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(5.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'OTHER_DRIVER_BIDS_Text_q41qznjs_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Text_update_component_state');
                                                  _model.isIncreasefare = false;
                                                  safeSetState(() {});
                                                  logFirebaseEvent(
                                                      'Text_update_component_state');
                                                  _model.isNegotiations = true;
                                                  safeSetState(() {});
                                                },
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    functions.amountSymbol(
                                                        _model.isIncreasefare
                                                            ? _model.raisingFare
                                                                .toString()
                                                            : DriverAPIGroup
                                                                .driverBookingTranscationCall
                                                                .driverAmount(
                                                                  stackDriverBookingTranscationResponse
                                                                      .jsonBody,
                                                                )
                                                                ?.toString(),
                                                        FFAppState()
                                                            .amountsymbol),
                                                    '-',
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.roboto(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        FFButtonWidget(
                                          onPressed: () async {
                                            logFirebaseEvent(
                                                'OTHER_DRIVER_BIDS_COMP__10_BTN_ON_TAP');
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.isIncreasefare = true;
                                            _model.raisingFare =
                                                _model.raisingFare + 10;
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.raisingFare = DriverAPIGroup
                                                        .driverBookingTranscationCall
                                                        .maxBidAmount(
                                                      stackDriverBookingTranscationResponse
                                                          .jsonBody,
                                                    )! >
                                                    _model.raisingFare
                                                ? _model.raisingFare
                                                : DriverAPIGroup
                                                    .driverBookingTranscationCall
                                                    .maxBidAmount(
                                                    stackDriverBookingTranscationResponse
                                                        .jsonBody,
                                                  )!;
                                            safeSetState(() {});
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'g4jh47yi' /* + 10 */,
                                          ),
                                          options: FFButtonOptions(
                                            height: 35.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    24.0, 0.0, 24.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: FlutterFlowTheme.of(context)
                                                .buttonGreen,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                                      color: Colors.white,
                                                      fontSize: 13.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                            elevation: 0.0,
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 0.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          showLoadingIndicator: false,
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: FFButtonWidget(
                                    onPressed: !_model.isIncreasefare
                                        ? null
                                        : () async {
                                            logFirebaseEvent(
                                                'OTHER_DRIVER_BIDS_COMP_DONE_BTN_ON_TAP');
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.currentFare =
                                                _model.raisingFare;
                                            _model.updatePage(() {});
                                            logFirebaseEvent(
                                                'Button_backend_call');
                                            _model.decreaseBidAmoun =
                                                await DriverAPIGroup
                                                    .bettingAmountUpdateCall
                                                    .call(
                                              id: widget.drivertransId,
                                              amount:
                                                  _model.currentFare.toDouble(),
                                              authToken: FFAppState().authtoken,
                                              graphurl:
                                                  FFAppConstants.graphqlurl,
                                            );

                                            logFirebaseEvent(
                                                'Button_refresh_database_request');
                                            safeSetState(() {
                                              _model
                                                  .clearDriverBookingTransactionCache();
                                              _model.apiRequestCompleted =
                                                  false;
                                            });
                                            await _model
                                                .waitForApiRequestCompleted();
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.isIncreasefare = false;
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Button_backend_call');
                                            _model.bookingTransResultConfirm =
                                                await DriverAPIGroup
                                                    .bookingBidsTransCall
                                                    .call(
                                              bookingId: widget.bookingId,
                                              authToken: FFAppState().authtoken,
                                              driverId: FFAppState().DriverId,
                                              graphurl:
                                                  FFAppConstants.graphqlurl,
                                            );

                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.position =
                                                functions.findBidingPosition(
                                                    DriverAPIGroup
                                                        .bookingBidsTransCall
                                                        .amountList(
                                                          (_model.bookingTransResultConfirm
                                                                  ?.jsonBody ??
                                                              ''),
                                                        )
                                                        ?.toList(),
                                                    DriverAPIGroup
                                                        .bookingBidsTransCall
                                                        .transIdList(
                                                          (_model.bookingTransResultConfirm
                                                                  ?.jsonBody ??
                                                              ''),
                                                        )
                                                        ?.toList(),
                                                    FFAppState().DriverId);
                                            safeSetState(() {});
                                            if (functions.findMinFarePrice(
                                                    DriverAPIGroup
                                                        .bookingBidsTransCall
                                                        .amountList(
                                                          (_model.bookingTransResultConfirm
                                                                  ?.jsonBody ??
                                                              ''),
                                                        )
                                                        ?.toList(),
                                                    DriverAPIGroup
                                                        .bookingBidsTransCall
                                                        .currDriverBidAmount(
                                                      (_model.bookingTransResultConfirm
                                                              ?.jsonBody ??
                                                          ''),
                                                    )) !=
                                                0) {
                                              logFirebaseEvent(
                                                  'Button_custom_action');
                                              await actions.showToastMessageTop(
                                                context,
                                                'You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(DriverAPIGroup.bookingBidsTransCall.amountList(
                                                          (_model.bookingTransResultConfirm
                                                                  ?.jsonBody ??
                                                              ''),
                                                        )?.toList(), DriverAPIGroup.bookingBidsTransCall.currDriverBidAmount(
                                                      (_model.bookingTransResultConfirm
                                                              ?.jsonBody ??
                                                          ''),
                                                    )).toString(), FFAppState().amountsymbol)} to achive least in biding',
                                                'success',
                                                2,
                                              );
                                            } else {
                                              logFirebaseEvent(
                                                  'Button_custom_action');
                                              await actions.showToastMessageTop(
                                                context,
                                                'Request Sent',
                                                'success',
                                                1,
                                              );
                                            }

                                            logFirebaseEvent(
                                                'Button_execute_callback');
                                            await widget.refreshAction?.call(
                                              'update',
                                            );

                                            safeSetState(() {});
                                          },
                                    text: FFLocalizations.of(context).getText(
                                      'e9eiiyzf' /* Done */,
                                    ),
                                    options: FFButtonOptions(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height: 51.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .buttonGreen,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            fontSize: 19.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(11.0),
                                      disabledColor: Color(0xFF618572),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(0.0),
                                  bottomRight: Radius.circular(0.0),
                                  topLeft: Radius.circular(20.0),
                                  topRight: Radius.circular(20.0),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 10.0),
                                    child: Text(
                                      FFLocalizations.of(context).getText(
                                        'a9gvwzah' /* Enter Your Fare */,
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
                                            fontSize: 12.0,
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
                                  TextFormField(
                                    controller: _model.textController ??=
                                        TextEditingController(
                                      text: DriverAPIGroup
                                          .driverBookingTranscationCall
                                          .driverAmount(
                                            stackDriverBookingTranscationResponse
                                                .jsonBody,
                                          )
                                          ?.toString(),
                                    ),
                                    focusNode: _model.textFieldFocusNode,
                                    autofocus: false,
                                    obscureText: false,
                                    decoration: InputDecoration(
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
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .inputBorderColor,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .inputBorderColor,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .error,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .error,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.roboto(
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
                                    keyboardType: TextInputType.number,
                                    validator: _model.textControllerValidator
                                        .asValidator(context),
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                          RegExp('[0-9]'))
                                    ],
                                  ),
                                  if (_model.priceValidation)
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 0.0),
                                      child: Builder(
                                        builder: (context) {
                                          if (_model.validatationType ==
                                              'min') {
                                            return RichText(
                                              textScaler: MediaQuery.of(context)
                                                  .textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      'uxkmpp2h' /* Bid Price must greater than  */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        valueOrDefault<String>(
                                                      functions.amountSymbol(
                                                          DriverAPIGroup
                                                              .driverBookingTranscationCall
                                                              .minBidPrice(
                                                                stackDriverBookingTranscationResponse
                                                                    .jsonBody,
                                                              )
                                                              ?.toString(),
                                                          FFAppState()
                                                              .amountsymbol),
                                                      '-',
                                                    ),
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .error,
                                                      fontSize: 12.0,
                                                    ),
                                                  )
                                                ],
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            );
                                          } else {
                                            return RichText(
                                              textScaler: MediaQuery.of(context)
                                                  .textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      '4t2r06pq' /* Bid Price must less than  */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        valueOrDefault<String>(
                                                      functions.amountSymbol(
                                                          DriverAPIGroup
                                                              .driverBookingTranscationCall
                                                              .maxBidAmount(
                                                                stackDriverBookingTranscationResponse
                                                                    .jsonBody,
                                                              )
                                                              ?.toString(),
                                                          FFAppState()
                                                              .amountsymbol),
                                                      '-',
                                                    ),
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .error,
                                                      fontSize: 12.0,
                                                    ),
                                                  )
                                                ],
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Flexible(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 15.0, 0.0, 0.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'OTHER_DRIVER_BIDS_DISMISS_BTN_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_update_component_state');
                                              _model.isNegotiations = false;
                                              safeSetState(() {});
                                            },
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              'nyvte8rq' /* Dismiss */,
                                            ),
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 45.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      24.0, 0.0, 24.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              textStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .titleSmall
                                                  .override(
                                                    font: GoogleFonts.poppins(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                                    color: Colors.white,
                                                    fontSize: 19.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 0.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(11.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 15.0, 0.0, 0.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'OTHER_DRIVER_BIDS_COMP_SUBMIT_BTN_ON_TAP');
                                              if (functions.changeStringToInt(
                                                      _model.textController
                                                          .text)! >=
                                                  DriverAPIGroup
                                                      .driverBookingTranscationCall
                                                      .minBidPrice(
                                                    stackDriverBookingTranscationResponse
                                                        .jsonBody,
                                                  )!) {
                                                logFirebaseEvent(
                                                    'Button_update_component_state');
                                                _model.priceValidation = false;
                                                safeSetState(() {});
                                                if (functions.changeStringToInt(
                                                        _model.textController
                                                            .text)! <=
                                                    DriverAPIGroup
                                                        .driverBookingTranscationCall
                                                        .maxBidAmount(
                                                      stackDriverBookingTranscationResponse
                                                          .jsonBody,
                                                    )!) {
                                                  logFirebaseEvent(
                                                      'Button_backend_call');
                                                  _model.decreaseBidAmounts =
                                                      await DriverAPIGroup
                                                          .bettingAmountUpdateCall
                                                          .call(
                                                    id: widget.drivertransId,
                                                    amount: double.tryParse(
                                                        _model.textController
                                                            .text),
                                                    authToken:
                                                        FFAppState().authtoken,
                                                    graphurl: FFAppConstants
                                                        .graphqlurl,
                                                  );

                                                  logFirebaseEvent(
                                                      'Button_refresh_database_request');
                                                  safeSetState(() {
                                                    _model
                                                        .clearDriverBookingTransactionCache();
                                                    _model.apiRequestCompleted =
                                                        false;
                                                  });
                                                  await _model
                                                      .waitForApiRequestCompleted();
                                                  logFirebaseEvent(
                                                      'Button_backend_call');
                                                  _model.drivertransResults =
                                                      await DriverAPIGroup
                                                          .driverBookingTranscationCall
                                                          .call(
                                                    bookingid:
                                                        widget.bookingId,
                                                    driverid:
                                                        FFAppState().DriverId,
                                                    authToken:
                                                        FFAppState().authtoken,
                                                    graphurl: FFAppConstants
                                                        .graphqlurl,
                                                  );

                                                  logFirebaseEvent(
                                                      'Button_update_component_state');
                                                  _model.raisingFare =
                                                      DriverAPIGroup
                                                          .driverBookingTranscationCall
                                                          .driverAmount(
                                                    (_model.drivertransResults
                                                            ?.jsonBody ??
                                                        ''),
                                                  )!;
                                                  _model.currentFare =
                                                      DriverAPIGroup
                                                          .driverBookingTranscationCall
                                                          .driverAmount(
                                                    (_model.drivertransResults
                                                            ?.jsonBody ??
                                                        ''),
                                                  )!;
                                                  safeSetState(() {});
                                                  logFirebaseEvent(
                                                      'Button_backend_call');
                                                  _model.bookingTransResults =
                                                      await DriverAPIGroup
                                                          .bookingBidsTransCall
                                                          .call(
                                                    bookingId:
                                                        widget.bookingId,
                                                    authToken:
                                                        FFAppState().authtoken,
                                                    driverId:
                                                        FFAppState().DriverId,
                                                    graphurl: FFAppConstants
                                                        .graphqlurl,
                                                  );

                                                  logFirebaseEvent(
                                                      'Button_update_component_state');
                                                  _model.position = functions
                                                      .findBidingPosition(
                                                          DriverAPIGroup
                                                              .bookingBidsTransCall
                                                              .amountList(
                                                                (_model.bookingTransResults
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )
                                                              ?.toList(),
                                                          DriverAPIGroup
                                                              .bookingBidsTransCall
                                                              .transIdList(
                                                                (_model.bookingTransResults
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )
                                                              ?.toList(),
                                                          FFAppState()
                                                              .DriverId);
                                                  safeSetState(() {});
                                                  if (functions
                                                          .findMinFarePrice(
                                                              DriverAPIGroup
                                                                  .bookingBidsTransCall
                                                                  .amountList(
                                                                    (_model.bookingTransResults
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )
                                                                  ?.toList(),
                                                              DriverAPIGroup
                                                                  .bookingBidsTransCall
                                                                  .currDriverBidAmount(
                                                                (_model.bookingTransResults
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )) !=
                                                      0) {
                                                    logFirebaseEvent(
                                                        'Button_custom_action');
                                                    await actions
                                                        .showToastMessageTop(
                                                      context,
                                                      'Request Sent.You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(DriverAPIGroup.bookingBidsTransCall.amountList(
                                                                (_model.bookingTransResults
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )?.toList(), DriverAPIGroup.bookingBidsTransCall.currDriverBidAmount(
                                                            (_model.bookingTransResults
                                                                    ?.jsonBody ??
                                                                ''),
                                                          )).toString(), FFAppState().amountsymbol)} to achive least in biding',
                                                      'success',
                                                      2,
                                                    );
                                                  } else {
                                                    logFirebaseEvent(
                                                        'Button_custom_action');
                                                    await actions
                                                        .showToastMessageTop(
                                                      context,
                                                      'Request Sent',
                                                      'success',
                                                      1,
                                                    );
                                                  }

                                                  logFirebaseEvent(
                                                      'Button_update_component_state');
                                                  _model.isNegotiations = false;
                                                  safeSetState(() {});
                                                  logFirebaseEvent(
                                                      'Button_execute_callback');
                                                  await widget.refreshAction
                                                      ?.call(
                                                    'update',
                                                  );
                                                } else {
                                                  logFirebaseEvent(
                                                      'Button_update_component_state');
                                                  _model.priceValidation = true;
                                                  _model.validatationType =
                                                      'max';
                                                  safeSetState(() {});
                                                }
                                              } else {
                                                logFirebaseEvent(
                                                    'Button_update_component_state');
                                                _model.priceValidation = true;
                                                _model.validatationType = 'min';
                                                safeSetState(() {});
                                              }

                                              safeSetState(() {});
                                            },
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              'fgsw8x0v' /* Submit */,
                                            ),
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 45.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      24.0, 0.0, 24.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .buttonGreen,
                                              textStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .titleSmall
                                                  .override(
                                                    font: GoogleFonts.poppins(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                                    color: Colors.white,
                                                    fontSize: 19.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 0.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(11.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 15.0)),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
