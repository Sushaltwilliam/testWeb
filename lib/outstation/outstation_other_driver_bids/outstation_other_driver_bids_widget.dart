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
import 'outstation_other_driver_bids_model.dart';
export 'outstation_other_driver_bids_model.dart';

class OutstationOtherDriverBidsWidget extends StatefulWidget {
  const OutstationOtherDriverBidsWidget({
    super.key,
    required this.bookingId,
    required this.drivertransId,
    required this.refreshAction,
  });

  final int? bookingId;
  final int? drivertransId;
  final Future Function()? refreshAction;

  @override
  State<OutstationOtherDriverBidsWidget> createState() =>
      _OutstationOtherDriverBidsWidgetState();
}

class _OutstationOtherDriverBidsWidgetState
    extends State<OutstationOtherDriverBidsWidget> {
  late OutstationOtherDriverBidsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OutstationOtherDriverBidsModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('OUTSTATION_OTHER_DRIVER_BIDS_OutstationO');
      logFirebaseEvent('OutstationOtherDriverBids_backend_call');
      _model.bookingTranResult =
          await OutstationGroup.outstationBidListCall.call(
        authToken: FFAppState().authtoken,
        outstaionBookingId: widget.bookingId,
        driverId: FFAppState().DriverId,
        graphurl: FFAppConstants.graphqlurl,
      );

      if ((_model.bookingTranResult?.succeeded ?? true)) {
        logFirebaseEvent('OutstationOtherDriverBids_update_compone');
        _model.raisingFare =
            OutstationGroup.outstationBidListCall.currentTransAmount(
                      (_model.bookingTranResult?.jsonBody ?? ''),
                    ) !=
                    null
                ? OutstationGroup.outstationBidListCall.currentTransAmount(
                    (_model.bookingTranResult?.jsonBody ?? ''),
                  )!
                : OutstationGroup.outstationBidListCall.customerOffer(
                    (_model.bookingTranResult?.jsonBody ?? ''),
                  )!;
        _model.currentFare =
            OutstationGroup.outstationBidListCall.currentTransAmount(
                      (_model.bookingTranResult?.jsonBody ?? ''),
                    ) !=
                    null
                ? OutstationGroup.outstationBidListCall.currentTransAmount(
                    (_model.bookingTranResult?.jsonBody ?? ''),
                  )!
                : OutstationGroup.outstationBidListCall.customerOffer(
                    (_model.bookingTranResult?.jsonBody ?? ''),
                  )!;
        safeSetState(() {});
      }
      logFirebaseEvent('OutstationOtherDriverBids_backend_call');
      _model.bookingTransResultload =
          await OutstationGroup.outstationBidsTransCall.call(
        authToken: FFAppState().authtoken,
        outstationId: widget.bookingId,
        driverId: FFAppState().DriverId,
        graphurl: FFAppConstants.graphqlurl,
      );

      logFirebaseEvent('OutstationOtherDriverBids_update_compone');
      _model.position = functions.findBidingPosition(
          OutstationGroup.outstationBidsTransCall
              .amountList(
                (_model.bookingTransResultload?.jsonBody ?? ''),
              )
              ?.toList(),
          OutstationGroup.outstationBidsTransCall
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
          .outstationBitList(
        requestFn: () => OutstationGroup.outstationBidListCall.call(
          authToken: FFAppState().authtoken,
          outstaionBookingId: widget.bookingId,
          driverId: FFAppState().DriverId,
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
        final stackOutstationBidListResponse = snapshot.data!;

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
                                              'OUTSTATION_OTHER_DRIVER_BIDS_Icon_tekupt');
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
                                        'jkebtlij' /* Other Bids */,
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
                                      functions.isNull(OutstationGroup
                                          .outstationBidListCall
                                          .userSeq(
                                        stackOutstationBidListResponse.jsonBody,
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
                                      'djzpwkud' /* Customer Price :  */,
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
                                  Text(
                                    valueOrDefault<String>(
                                      functions.amountSymbol(
                                          OutstationGroup.outstationBidListCall
                                              .customerOffer(
                                                stackOutstationBidListResponse
                                                    .jsonBody,
                                              )
                                              ?.toString(),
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
                            child: custom_widgets.OutstationBookingNegotiation(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: (transStatus) async {
                                logFirebaseEvent(
                                    'OUTSTATION_OTHER_DRIVER_BIDS_Container_n');
                                logFirebaseEvent(
                                    'OutstationBookingNegotiation_refresh_dat');
                                safeSetState(() {
                                  _model.clearOutstationBitListCache();
                                  _model.apiRequestCompleted = false;
                                });
                                await _model.waitForApiRequestCompleted();
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.OutstationBookingConfirm(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OUTSTATION_OTHER_DRIVER_BIDS_Container_z');
                                logFirebaseEvent(
                                    'OutstationBookingConfirm_bottom_sheet');
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.OutstationBookingCancelUser(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OUTSTATION_OTHER_DRIVER_BIDS_Container_m');
                                logFirebaseEvent(
                                    'OutstationBookingCancelUser_bottom_sheet');
                                Navigator.pop(context);
                                logFirebaseEvent(
                                    'OutstationBookingCancelUser_custom_actio');
                                await actions.showToastMessage(
                                  context,
                                  'Outstation Ride has been cancelled by customer',
                                  'success',
                                  2,
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets
                                .OutstationBookingConfirmOtherUser(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OUTSTATION_OTHER_DRIVER_BIDS_Container_z');
                                logFirebaseEvent(
                                    'OutstationBookingConfirmOtherUser_bottom');
                                Navigator.pop(context);
                                logFirebaseEvent(
                                    'OutstationBookingConfirmOtherUser_custom');
                                await actions.showToastMessage(
                                  context,
                                  'Outstation Ride has been confirmed by other driver',
                                  'success',
                                  2,
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.OutstationBookOtherBidsCount(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'OUTSTATION_OTHER_DRIVER_BIDS_Container_4');
                                logFirebaseEvent(
                                    'OutstationBookOtherBidsCount_refresh_dat');
                                safeSetState(() {
                                  _model.clearOutstationBitListCache();
                                  _model.apiRequestCompleted = false;
                                });
                                await _model.waitForApiRequestCompleted();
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
                              final outstationOtherBids =
                                  OutstationGroup.outstationBidListCall
                                          .outstationPriceList(
                                            stackOutstationBidListResponse
                                                .jsonBody,
                                          )
                                          ?.toList() ??
                                      [];

                              return ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  0,
                                  15.0,
                                  0,
                                  280.0,
                                ),
                                primary: false,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: outstationOtherBids.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.0),
                                itemBuilder:
                                    (context, outstationOtherBidsIndex) {
                                  final outstationOtherBidsItem =
                                      outstationOtherBids[
                                          outstationOtherBidsIndex];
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
                                                    outstationOtherBidsItem,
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
                                                                        outstationOtherBidsItem,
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
                                                                      outstationOtherBidsItem,
                                                                      r'''$.vb_driver_master.id''',
                                                                    )
                                                                ? 'You'
                                                                : getJsonField(
                                                                    outstationOtherBidsItem,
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
                                                            (outstationOtherBidsIndex +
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
                                                                    outstationOtherBidsItem,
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
                          '71g0sfc3' /* Your Bid */,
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
                                  'ussa43z2' /* (Your are in  */,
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
                                  '4zu37hsj' /*  position ) */,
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
                                                'OUTSTATION_OTHER_DRIVER_BIDS_10_BTN_ON_T');
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.raisingFare =
                                                _model.raisingFare + -10;
                                            _model.isIncreasefare = true;
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.raisingFare = OutstationGroup
                                                        .outstationBidListCall
                                                        .minBidAmount(
                                                      stackOutstationBidListResponse
                                                          .jsonBody,
                                                    )! <
                                                    _model.raisingFare
                                                ? _model.raisingFare
                                                : OutstationGroup
                                                    .outstationBidListCall
                                                    .minBidAmount(
                                                    stackOutstationBidListResponse
                                                        .jsonBody,
                                                  )!;
                                            safeSetState(() {});
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'mcylidna' /* - 10 */,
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
                                                      'OUTSTATION_OTHER_DRIVER_BIDS_Text_fly9wz');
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
                                                            : valueOrDefault<
                                                                String>(
                                                                OutstationGroup
                                                                    .outstationBidListCall
                                                                    .currentTransAmount(
                                                                      stackOutstationBidListResponse
                                                                          .jsonBody,
                                                                    )
                                                                    ?.toString(),
                                                                '0',
                                                              ),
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
                                                'OUTSTATION_OTHER_DRIVER_BIDS__10_BTN_ON_');
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.isIncreasefare = true;
                                            _model.raisingFare =
                                                _model.raisingFare + 10;
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.raisingFare = OutstationGroup
                                                        .outstationBidListCall
                                                        .maxBidAmount(
                                                      stackOutstationBidListResponse
                                                          .jsonBody,
                                                    )! >
                                                    _model.raisingFare
                                                ? _model.raisingFare
                                                : OutstationGroup
                                                    .outstationBidListCall
                                                    .maxBidAmount(
                                                    stackOutstationBidListResponse
                                                        .jsonBody,
                                                  )!;
                                            safeSetState(() {});
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'nu90qeyc' /* + 10 */,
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
                                                'OUTSTATION_OTHER_DRIVER_BIDS_DONE_BTN_ON');
                                            logFirebaseEvent(
                                                'Button_update_component_state');
                                            _model.currentFare =
                                                _model.raisingFare;
                                            _model.updatePage(() {});
                                            logFirebaseEvent(
                                                'Button_backend_call');
                                            _model.outstationOtherBidsr =
                                                await OutstationGroup
                                                    .outstationBidListCall
                                                    .call(
                                              authToken: FFAppState().authtoken,
                                              outstaionBookingId:
                                                  widget.bookingId,
                                              driverId: FFAppState().DriverId,
                                              graphurl:
                                                  FFAppConstants.graphqlurl,
                                            );

                                            if ((_model.outstationOtherBidsr
                                                    ?.succeeded ??
                                                true)) {
                                              if (OutstationGroup
                                                      .outstationBidListCall
                                                      .curentTransList(
                                                        (_model.outstationOtherBidsr
                                                                ?.jsonBody ??
                                                            ''),
                                                      )!
                                                      .length >
                                                  0) {
                                                logFirebaseEvent(
                                                    'Button_backend_call');
                                                _model.amountUpdates =
                                                    await OutstationGroup
                                                        .outstationDriverAmountUpdateCall
                                                        .call(
                                                  authToken:
                                                      FFAppState().authtoken,
                                                  transId: OutstationGroup
                                                      .outstationBidListCall
                                                      .currentTransId(
                                                    (_model.outstationOtherBidsr
                                                            ?.jsonBody ??
                                                        ''),
                                                  ),
                                                  amount: _model.raisingFare
                                                      .toDouble(),
                                                  graphurl:
                                                      FFAppConstants.graphqlurl,
                                                );
                                              } else {
                                                logFirebaseEvent(
                                                    'Button_backend_call');
                                                _model.oustastionpost =
                                                    await OutstationGroup
                                                        .outstationDriverLinesInsertCall
                                                        .call(
                                                  authToken:
                                                      FFAppState().authtoken,
                                                  amount: _model.raisingFare
                                                      .toDouble(),
                                                  driverId:
                                                      FFAppState().DriverId,
                                                  km: '0',
                                                  outStationBookingId:
                                                      widget.bookingId,
                                                  graphurl:
                                                      FFAppConstants.graphqlurl,
                                                );
                                              }

                                              logFirebaseEvent(
                                                  'Button_refresh_database_request');
                                              safeSetState(() {
                                                _model
                                                    .clearOutstationBitListCache();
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
                                              _model.bidtrans =
                                                  await OutstationGroup
                                                      .outstationBidsTransCall
                                                      .call(
                                                authToken:
                                                    FFAppState().authtoken,
                                                outstationId: widget.bookingId,
                                                driverId: FFAppState().DriverId,
                                                graphurl:
                                                    FFAppConstants.graphqlurl,
                                              );

                                              logFirebaseEvent(
                                                  'Button_update_component_state');
                                              _model.position =
                                                  functions.findBidingPosition(
                                                      OutstationGroup
                                                          .outstationBidsTransCall
                                                          .amountList(
                                                            (_model.bidtrans
                                                                    ?.jsonBody ??
                                                                ''),
                                                          )
                                                          ?.toList(),
                                                      OutstationGroup
                                                          .outstationBidsTransCall
                                                          .transIdList(
                                                            (_model.bidtrans
                                                                    ?.jsonBody ??
                                                                ''),
                                                          )
                                                          ?.toList(),
                                                      FFAppState().DriverId);
                                              safeSetState(() {});
                                              if (functions
                                                      .findMinFarePrice(
                                                          OutstationGroup
                                                              .outstationBidsTransCall
                                                              .amountList(
                                                                (_model.bidtrans
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )
                                                              ?.toList(),
                                                          OutstationGroup
                                                              .outstationBidsTransCall
                                                              .currentDriverBidAmount(
                                                            (_model.bidtrans
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ))
                                                      .toString() !=
                                                  '0') {
                                                logFirebaseEvent(
                                                    'Button_custom_action');
                                                await actions
                                                    .showToastMessageTop(
                                                  context,
                                                  'You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(OutstationGroup.outstationBidsTransCall.amountList(
                                                            (_model.bidtrans
                                                                    ?.jsonBody ??
                                                                ''),
                                                          )?.toList(), OutstationGroup.outstationBidsTransCall.currentDriverBidAmount(
                                                        (_model.bidtrans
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
                                                  'Button_execute_callback');
                                              await widget.refreshAction
                                                  ?.call();
                                            }

                                            safeSetState(() {});
                                          },
                                    text: FFLocalizations.of(context).getText(
                                      'yi89xv40' /* Done */,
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
                                        'p2g3tmdt' /* Enter Your Fare */,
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
                                      text:
                                          OutstationGroup.outstationBidListCall
                                              .currentTransAmount(
                                                stackOutstationBidListResponse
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
                                          3.0, 5.0, 0.0, 0.0),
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
                                                      'ztst5fqr' /* Bid Price must greater than  */,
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
                                                          OutstationGroup
                                                              .outstationBidListCall
                                                              .minBidAmount(
                                                                stackOutstationBidListResponse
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
                                                      '3x0baxdd' /* Bid Price must less than  */,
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
                                                          OutstationGroup
                                                              .outstationBidListCall
                                                              .maxBidAmount(
                                                                stackOutstationBidListResponse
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
                                                  'OUTSTATION_OTHER_DRIVER_BIDS_DISMISS_BTN');
                                              logFirebaseEvent(
                                                  'Button_update_component_state');
                                              _model.isNegotiations = false;
                                              safeSetState(() {});
                                            },
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              '7knc9e6c' /* Dismiss */,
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
                                                  'OUTSTATION_OTHER_DRIVER_BIDS_SUBMIT_BTN_');
                                              if (functions.changeStringToInt(
                                                      _model.textController
                                                          .text)! >=
                                                  OutstationGroup
                                                      .outstationBidListCall
                                                      .minBidAmount(
                                                    stackOutstationBidListResponse
                                                        .jsonBody,
                                                  )!) {
                                                logFirebaseEvent(
                                                    'Button_update_component_state');
                                                _model.priceValidation = false;
                                                safeSetState(() {});
                                                if (functions.changeStringToInt(
                                                        _model.textController
                                                            .text)! <=
                                                    OutstationGroup
                                                        .outstationBidListCall
                                                        .maxBidAmount(
                                                      stackOutstationBidListResponse
                                                          .jsonBody,
                                                    )!) {
                                                  logFirebaseEvent(
                                                      'Button_backend_call');
                                                  _model.outstationOtherBidsSubmit =
                                                      await OutstationGroup
                                                          .outstationBidListCall
                                                          .call(
                                                    authToken:
                                                        FFAppState().authtoken,
                                                    outstaionBookingId:
                                                        widget.bookingId,
                                                    driverId:
                                                        FFAppState().DriverId,
                                                    graphurl: FFAppConstants
                                                        .graphqlurl,
                                                  );

                                                  if ((_model
                                                          .outstationOtherBidsr
                                                          ?.succeeded ??
                                                      true)) {
                                                    if (OutstationGroup
                                                            .outstationBidListCall
                                                            .curentTransList(
                                                              (_model.outstationOtherBidsr
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            )!
                                                            .length >
                                                        0) {
                                                      logFirebaseEvent(
                                                          'Button_backend_call');
                                                      _model.amountUpdatesSubmit =
                                                          await OutstationGroup
                                                              .outstationDriverAmountUpdateCall
                                                              .call(
                                                        authToken: FFAppState()
                                                            .authtoken,
                                                        transId: OutstationGroup
                                                            .outstationBidListCall
                                                            .currentTransId(
                                                          (_model.outstationOtherBidsr
                                                                  ?.jsonBody ??
                                                              ''),
                                                        ),
                                                        amount: double.tryParse(
                                                            _model
                                                                .textController
                                                                .text),
                                                        graphurl: FFAppConstants
                                                            .graphqlurl,
                                                      );
                                                    } else {
                                                      logFirebaseEvent(
                                                          'Button_backend_call');
                                                      _model.oustastionpostSubmit =
                                                          await OutstationGroup
                                                              .outstationDriverLinesInsertCall
                                                              .call(
                                                        authToken: FFAppState()
                                                            .authtoken,
                                                        amount: double.tryParse(
                                                            _model
                                                                .textController
                                                                .text),
                                                        driverId: FFAppState()
                                                            .DriverId,
                                                        km: '0',
                                                        outStationBookingId:
                                                            widget.bookingId,
                                                        graphurl: FFAppConstants
                                                            .graphqlurl,
                                                      );
                                                    }

                                                    logFirebaseEvent(
                                                        'Button_refresh_database_request');
                                                    safeSetState(() {
                                                      _model
                                                          .clearOutstationBitListCache();
                                                      _model.apiRequestCompleted =
                                                          false;
                                                    });
                                                    await _model
                                                        .waitForApiRequestCompleted();
                                                    logFirebaseEvent(
                                                        'Button_update_component_state');
                                                    _model.isIncreasefare =
                                                        false;
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_backend_call');
                                                    _model.bidtransSubmit =
                                                        await OutstationGroup
                                                            .outstationBidsTransCall
                                                            .call(
                                                      authToken: FFAppState()
                                                          .authtoken,
                                                      outstationId:
                                                          widget.bookingId,
                                                      driverId:
                                                          FFAppState().DriverId,
                                                      graphurl: FFAppConstants
                                                          .graphqlurl,
                                                    );

                                                    logFirebaseEvent(
                                                        'Button_update_component_state');
                                                    _model.position = functions
                                                        .findBidingPosition(
                                                            OutstationGroup
                                                                .outstationBidsTransCall
                                                                .amountList(
                                                                  (_model.bidtrans
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                )
                                                                ?.toList(),
                                                            OutstationGroup
                                                                .outstationBidsTransCall
                                                                .transIdList(
                                                                  (_model.bidtrans
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                )
                                                                ?.toList(),
                                                            FFAppState()
                                                                .DriverId);
                                                    _model.isNegotiations =
                                                        false;
                                                    safeSetState(() {});
                                                    if (functions
                                                            .findMinFarePrice(
                                                                OutstationGroup
                                                                    .outstationBidsTransCall
                                                                    .amountList(
                                                                      (_model.bidtrans
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                    )
                                                                    ?.toList(),
                                                                OutstationGroup
                                                                    .outstationBidsTransCall
                                                                    .currentDriverBidAmount(
                                                                  (_model.bidtrans
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                ))
                                                            .toString() !=
                                                        '0') {
                                                      logFirebaseEvent(
                                                          'Button_custom_action');
                                                      await actions
                                                          .showToastMessageTop(
                                                        context,
                                                        'You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(OutstationGroup.outstationBidsTransCall.amountList(
                                                                  (_model.bidtrans
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                )?.toList(), OutstationGroup.outstationBidsTransCall.currentDriverBidAmount(
                                                              (_model.bidtrans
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
                                                        'Button_execute_callback');
                                                    await widget.refreshAction
                                                        ?.call();
                                                  }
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
                                              'sziniiat' /* Submit */,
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
