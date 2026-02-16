import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:styled_divider/styled_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'cargo_bids_model.dart';
export 'cargo_bids_model.dart';

class CargoBidsWidget extends StatefulWidget {
  const CargoBidsWidget({
    super.key,
    required this.id,
    required this.bookingId,
    required this.drivertransid,
    required this.refreshAction,
  });

  final int? id;
  final int? bookingId;
  final int? drivertransid;
  final Future Function(String status)? refreshAction;

  @override
  State<CargoBidsWidget> createState() => _CargoBidsWidgetState();
}

class _CargoBidsWidgetState extends State<CargoBidsWidget>
    with TickerProviderStateMixin {
  late CargoBidsModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CargoBidsModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CARGO_BIDS_COMP_CargoBids_ON_INIT_STATE');
      logFirebaseEvent('CargoBids_backend_call');
      _model.cargobidOnloading = await CargoGroup.cargoOtherBidsCall.call(
        authToken: FFAppState().authtoken,
        cargoBookingId: widget.id,
        driverId: FFAppState().DriverId,
        graphurl: FFAppConstants.graphqlurl,
      );

      if ((_model.cargobidOnloading?.succeeded ?? true)) {
        logFirebaseEvent('CargoBids_update_component_state');
        _model.raisingFare = CargoGroup.cargoOtherBidsCall.currentAmount(
                  (_model.cargobidOnloading?.jsonBody ?? ''),
                ) !=
                null
            ? CargoGroup.cargoOtherBidsCall.currentAmount(
                (_model.cargobidOnloading?.jsonBody ?? ''),
              )
            : CargoGroup.cargoOtherBidsCall.customerOfferPrice(
                (_model.cargobidOnloading?.jsonBody ?? ''),
              );
        _model.currentFare = CargoGroup.cargoOtherBidsCall.currentAmount(
                  (_model.cargobidOnloading?.jsonBody ?? ''),
                ) !=
                null
            ? CargoGroup.cargoOtherBidsCall.currentAmount(
                (_model.cargobidOnloading?.jsonBody ?? ''),
              )
            : CargoGroup.cargoOtherBidsCall.customerOfferPrice(
                (_model.cargobidOnloading?.jsonBody ?? ''),
              );
        safeSetState(() {});
      }
      logFirebaseEvent('CargoBids_backend_call');
      _model.positionSuccess = await CargoGroup.cargoPositionCall.call(
        authToken: FFAppState().authtoken,
        cargoBookingId: widget.bookingId,
        driverId: FFAppState().DriverId,
        graphurl: FFAppConstants.graphqlurl,
      );

      logFirebaseEvent('CargoBids_update_component_state');
      _model.position = CargoGroup.cargoPositionCall.currentDriverBidAmount(
                (_model.positionSuccess?.jsonBody ?? ''),
              ) !=
              null
          ? functions.findBidingPosition(
              CargoGroup.cargoPositionCall
                  .amountList(
                    (_model.positionSuccess?.jsonBody ?? ''),
                  )
                  ?.toList(),
              CargoGroup.cargoPositionCall
                  .transIdList(
                    (_model.positionSuccess?.jsonBody ?? ''),
                  )
                  ?.toList(),
              FFAppState().DriverId)
          : 0;
      safeSetState(() {});
    });

    _model.textFieldFocusNode ??= FocusNode();

    animationsMap.addAll({
      'rowOnActionTriggerAnimation': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: () => [
          FlipEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 2.0,
            end: 4.0,
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );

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
          .cargoOtherBids(
        requestFn: () => CargoGroup.cargoOtherBidsCall.call(
          authToken: FFAppState().authtoken,
          cargoBookingId: widget.bookingId,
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
        final stackCargoOtherBidsResponse = snapshot.data!;

        return Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          child: Stack(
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
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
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
                                                'CARGO_BIDS_COMP_Icon_2qwgq9ja_ON_TAP');
                                            logFirebaseEvent(
                                                'Icon_bottom_sheet');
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
                                          'm8k10wz0' /* Negotiation */,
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .textHead,
                                              fontSize: 20.0,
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
                          decoration: BoxDecoration(),
                          child: Padding(
                            padding: EdgeInsets.all(10.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      valueOrDefault<String>(
                                        functions.isNull(valueOrDefault<String>(
                                          CargoGroup.cargoOtherBidsCall.userSeq(
                                            stackCargoOtherBidsResponse
                                                .jsonBody,
                                          ),
                                          '-',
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
                                                .primaryText,
                                            fontSize: 18.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Container(
                                      width: 30.0,
                                      height: 30.0,
                                      decoration: BoxDecoration(
                                        color: valueOrDefault<Color>(
                                          CargoGroup.cargoOtherBidsCall
                                                      .driverRequestStatus(
                                                    stackCargoOtherBidsResponse
                                                        .jsonBody,
                                                  ) ==
                                                  'yes'
                                              ? FlutterFlowTheme.of(context)
                                                  .buttonGreen
                                              : FlutterFlowTheme.of(context)
                                                  .locationRed,
                                          FlutterFlowTheme.of(context)
                                              .buttonGreen,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        FFLocalizations.of(context).getText(
                                          'dekcbx0i' /* Customer Price : */,
                                        ),
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.roboto(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 20.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                      ),
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(1.0, 0.0),
                                        child: Builder(
                                          builder: (context) {
                                            if ((valueOrDefault<int>(
                                                      CargoGroup.cargoOtherBidsCall
                                                                  .nightCharge(
                                                                stackCargoOtherBidsResponse
                                                                    .jsonBody,
                                                              ) !=
                                                              null
                                                          ? CargoGroup
                                                              .cargoOtherBidsCall
                                                              .nightCharge(
                                                              stackCargoOtherBidsResponse
                                                                  .jsonBody,
                                                            )
                                                          : 0,
                                                      0,
                                                    ) +
                                                    valueOrDefault<int>(
                                                      CargoGroup.cargoOtherBidsCall
                                                                  .surgeCharge(
                                                                stackCargoOtherBidsResponse
                                                                    .jsonBody,
                                                              ) !=
                                                              null
                                                          ? CargoGroup
                                                              .cargoOtherBidsCall
                                                              .surgeCharge(
                                                              stackCargoOtherBidsResponse
                                                                  .jsonBody,
                                                            )
                                                          : 0,
                                                      0,
                                                    )) >
                                                0) {
                                              return Padding(
                                                padding: EdgeInsets.all(5.0),
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    functions.amountSymbol(
                                                        CargoGroup
                                                            .cargoOtherBidsCall
                                                            .customerOfferPrice(
                                                              stackCargoOtherBidsResponse
                                                                  .jsonBody,
                                                            )
                                                            ?.toString(),
                                                        FFAppState()
                                                            .amountsymbol),
                                                    '-',
                                                  ),
                                                  textAlign: TextAlign.start,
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
                                                        color: valueOrDefault<
                                                            Color>(
                                                          () {
                                                            if (CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .customerOfferPrice(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )! >
                                                                CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .baseAmount(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )!) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .buttonGreen;
                                                            } else if (CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .customerOfferPrice(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )! <
                                                                CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .baseAmount(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )!) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .error;
                                                            } else {
                                                              return Color(
                                                                  0xFFE700DF);
                                                            }
                                                          }(),
                                                          Color(0xFFE700DF),
                                                        ),
                                                        fontSize: 22.0,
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
                                              );
                                            } else {
                                              return Padding(
                                                padding: EdgeInsets.all(5.0),
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    functions.amountSymbol(
                                                        valueOrDefault<String>(
                                                          CargoGroup
                                                              .cargoOtherBidsCall
                                                              .customerOfferPrice(
                                                                stackCargoOtherBidsResponse
                                                                    .jsonBody,
                                                              )
                                                              ?.toString(),
                                                          '-',
                                                        ),
                                                        FFAppState()
                                                            .amountsymbol),
                                                    '-',
                                                  ),
                                                  textAlign: TextAlign.start,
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
                                                        color: valueOrDefault<
                                                            Color>(
                                                          () {
                                                            if (CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .customerOfferPrice(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )! >
                                                                CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .baseAmount(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )!) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .buttonGreen;
                                                            } else if (CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .customerOfferPrice(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )! <
                                                                CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .baseAmount(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )!) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .error;
                                                            } else {
                                                              return Color(
                                                                  0xFFE700DF);
                                                            }
                                                          }(),
                                                          Color(0xFFE700DF),
                                                        ),
                                                        fontSize: 22.0,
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
                                              );
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 3.0)),
                                ).animateOnActionTrigger(
                                  animationsMap['rowOnActionTriggerAnimation']!,
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        '9fdhdtld' /* Your Price : */,
                                      ),
                                      textAlign: TextAlign.end,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            fontSize: 20.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(1.0, 0.0),
                                        child: Padding(
                                          padding: EdgeInsets.all(5.0),
                                          child: Text(
                                            valueOrDefault<String>(
                                              functions.amountSymbol(
                                                  valueOrDefault<String>(
                                                    CargoGroup
                                                        .cargoOtherBidsCall
                                                        .currentAmount(
                                                          stackCargoOtherBidsResponse
                                                              .jsonBody,
                                                        )
                                                        ?.toString(),
                                                    '-',
                                                  ),
                                                  FFAppState().amountsymbol),
                                              '-',
                                            ),
                                            textAlign: TextAlign.start,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.roboto(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  fontSize: 22.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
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
                                  ].divide(SizedBox(width: 3.0)),
                                ),
                                if ((CargoGroup.cargoOtherBidsCall.dryRun(
                                          stackCargoOtherBidsResponse.jsonBody,
                                        ) !=
                                        null) &&
                                    (CargoGroup.cargoOtherBidsCall.dryRun(
                                          stackCargoOtherBidsResponse.jsonBody,
                                        )! >
                                        0))
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      StyledDivider(
                                        thickness: 1.0,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        lineStyle: DividerLineStyle.dashed,
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'yxzmbdiu' /* Extra Ride Amount  :  */,
                                                        ),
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
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsets.all(5.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          functions
                                                              .amountSymbol(
                                                                  CargoGroup
                                                                      .cargoOtherBidsCall
                                                                      .dryRun(
                                                                        stackCargoOtherBidsResponse
                                                                            .jsonBody,
                                                                      )
                                                                      ?.toString(),
                                                                  FFAppState()
                                                                      .amountsymbol),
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
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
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
                                        ].divide(SizedBox(width: 10.0)),
                                      ),
                                    ],
                                  ),
                              ].divide(SizedBox(height: 10.0)),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              width: 0.0,
                              height: 0.0,
                              child:
                                  custom_widgets.CargoConfirmOtherDriverListner(
                                width: 0.0,
                                height: 0.0,
                                bookingId: widget.bookingId,
                                refreshAction: () async {
                                  logFirebaseEvent(
                                      'CARGO_BIDS_Container_mc8x5uf4_CALLBACK');
                                  logFirebaseEvent(
                                      'CargoConfirmOtherDriverListner_custom_ac');
                                  await actions.showToastMessage(
                                    context,
                                    FFAppState().language == 'tamil'
                                        ? ' இந்த கோரிக்கை மற்ற ஓட்டுநருடம் உறுதிப்படுத்தப்பட்டது'
                                        : 'Cargo Request Confirmed By Other Driver',
                                    'success',
                                    5,
                                  );
                                  logFirebaseEvent(
                                      'CargoConfirmOtherDriverListner_bottom_sh');
                                  Navigator.pop(context);
                                  logFirebaseEvent(
                                      'CargoConfirmOtherDriverListner_execute_c');
                                  await widget.refreshAction?.call(
                                    'otherdriver',
                                  );
                                },
                              ),
                            ),
                            Container(
                              width: 0.0,
                              height: 0.0,
                              child: custom_widgets.CargoCancelListner(
                                width: 0.0,
                                height: 0.0,
                                bookingId: widget.bookingId,
                                refreshAction: () async {
                                  logFirebaseEvent(
                                      'CARGO_BIDS_Container_z8qx5pts_CALLBACK');
                                  logFirebaseEvent(
                                      'CargoCancelListner_custom_action');
                                  await actions.showToastMessage(
                                    context,
                                    FFAppState().language == 'tamil'
                                        ? 'வாடிக்கையாளரால் இந்த கோரிக்கை ரத்து செய்யப்பட்டது'
                                        : 'Cargo Request Cancelled By Customer',
                                    'success',
                                    5,
                                  );
                                  logFirebaseEvent(
                                      'CargoCancelListner_bottom_sheet');
                                  Navigator.pop(context);
                                  logFirebaseEvent(
                                      'CargoCancelListner_execute_callback');
                                  await widget.refreshAction?.call(
                                    'cancel',
                                  );
                                },
                              ),
                            ),
                            Container(
                              width: 0.0,
                              height: 0.0,
                              child: custom_widgets.CargoConfirmDriverListner(
                                width: 0.0,
                                height: 0.0,
                                bookingId: widget.bookingId,
                                refreshAction: () async {
                                  logFirebaseEvent(
                                      'CARGO_BIDS_Container_pcdhv4gr_CALLBACK');
                                  logFirebaseEvent(
                                      'CargoConfirmDriverListner_custom_action');
                                  await actions.showToastMessage(
                                    context,
                                    FFAppState().language == 'tamil'
                                        ? 'இந்த கோரிக்கை வாடிக்கையாளரால் உறுதிப்படுத்தப்பட்டது'
                                        : 'Cargo Request Confirmed By Customer',
                                    'success',
                                    5,
                                  );
                                  logFirebaseEvent(
                                      'CargoConfirmDriverListner_bottom_sheet');
                                  Navigator.pop(context);
                                  logFirebaseEvent(
                                      'CargoConfirmDriverListner_execute_callba');
                                  await widget.refreshAction?.call(
                                    'confirm',
                                  );
                                },
                              ),
                            ),
                            Container(
                              width: 0.0,
                              height: 0.0,
                              child: custom_widgets.CargoBookingNegotiation(
                                width: 0.0,
                                height: 0.0,
                                bookingId: widget.bookingId,
                                refreshAction: (type) async {
                                  logFirebaseEvent(
                                      'CARGO_BIDS_Container_ktbijusp_CALLBACK');
                                  logFirebaseEvent(
                                      'CargoBookingNegotiation_refresh_database');
                                  safeSetState(() {
                                    _model.clearCargoOtherBidsCache();
                                    _model.apiRequestCompleted = false;
                                  });
                                  await _model.waitForApiRequestCompleted();
                                  if (type == 'update') {
                                    logFirebaseEvent(
                                        'CargoBookingNegotiation_widget_animation');
                                    if (animationsMap[
                                            'rowOnActionTriggerAnimation'] !=
                                        null) {
                                      await animationsMap[
                                              'rowOnActionTriggerAnimation']!
                                          .controller
                                          .forward(from: 0.0);
                                    }
                                  }
                                },
                              ),
                            ),
                            Container(
                              width: 0.0,
                              height: 0.0,
                              child:
                                  custom_widgets.CargoBookingNegotiationDriver(
                                width: 0.0,
                                height: 0.0,
                                bookingId: widget.bookingId,
                                refreshAction: () async {
                                  logFirebaseEvent(
                                      'CARGO_BIDS_Container_5wvb7xhn_CALLBACK');
                                  logFirebaseEvent(
                                      'CargoBookingNegotiationDriver_refresh_da');
                                  safeSetState(() {
                                    _model.clearCargoOtherBidsCache();
                                    _model.apiRequestCompleted = false;
                                  });
                                  await _model.waitForApiRequestCompleted();
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        primary: false,
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Divider(
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).secondaryText,
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  15.0, 0.0, 0.0, 0.0),
                              child: Text(
                                FFLocalizations.of(context).getText(
                                  'w91xph0o' /* Request List */,
                                ),
                                textAlign: TextAlign.end,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.roboto(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      fontSize: 18.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                            Builder(
                              builder: (context) {
                                final cargoBids = CargoGroup.cargoOtherBidsCall
                                        .cargoBittingPrices(
                                          stackCargoOtherBidsResponse.jsonBody,
                                        )
                                        ?.toList() ??
                                    [];

                                return ListView.separated(
                                  padding: EdgeInsets.fromLTRB(
                                    0,
                                    15.0,
                                    0,
                                    250.0,
                                  ),
                                  primary: false,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: cargoBids.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 15.0),
                                  itemBuilder: (context, cargoBidsIndex) {
                                    final cargoBidsItem =
                                        cargoBids[cargoBidsIndex];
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
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(10.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.7,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Container(
                                                        width: 50.0,
                                                        height: 50.0,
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
                                                            child: Image.asset(
                                                              'assets/images/logo-v3_1.png',
                                                              fit: BoxFit
                                                                  .contain,
                                                              alignment:
                                                                  Alignment(0.0,
                                                                      -1.0),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          valueOrDefault<
                                                              String>(
                                                            FFAppState()
                                                                        .DriverId ==
                                                                    getJsonField(
                                                                      cargoBidsItem,
                                                                      r'''$.driver_id''',
                                                                    )
                                                                ? 'You'
                                                                : valueOrDefault<
                                                                    String>(
                                                                    getJsonField(
                                                                      cargoBidsItem,
                                                                      r'''$.vb_driver_master.driver_seq''',
                                                                    )?.toString(),
                                                                    '-',
                                                                  ),
                                                            '-',
                                                          ),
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
                                                                fontSize: 14.0,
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
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Container(
                                                    width: 26.0,
                                                    height: 26.0,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .chatRightBorder,
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Text(
                                                        (cargoBidsIndex +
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
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .white,
                                                              fontSize: 10.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                              lineHeight: 0.0,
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
                                                          BorderRadius.circular(
                                                              8.0),
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textHead,
                                                      ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.all(8.0),
                                                        child: Text(
                                                          valueOrDefault<
                                                              String>(
                                                            functions
                                                                .amountSymbol(
                                                                    getJsonField(
                                                                      cargoBidsItem,
                                                                      r'''$.amount''',
                                                                    )
                                                                        .toString(),
                                                                    FFAppState()
                                                                        .amountsymbol),
                                                            '-',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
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
                                                                fontSize: 15.0,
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
                                                ].divide(SizedBox(width: 5.0)),
                                              ),
                                            ].divide(SizedBox(width: 5.0)),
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
                  child: Builder(
                    builder: (context) {
                      if (CargoGroup.cargoOtherBidsCall.autoSign(
                            stackCargoOtherBidsResponse.jsonBody,
                          ) !=
                          'yes') {
                        return Padding(
                          padding: EdgeInsets.all(15.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (!_model.ishide)
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .containerBorder,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(10.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.15,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                              ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    child: Image.network(
                                                      functions
                                                          .imageConverterFAQ(
                                                              CargoGroup
                                                                  .cargoOtherBidsCall
                                                                  .vehicleTypeId(
                                                                stackCargoOtherBidsResponse
                                                                    .jsonBody,
                                                              ),
                                                              'vehicle.type',
                                                              FFAppConstants
                                                                  .weburl,
                                                              'image')!,
                                                      width: 40.0,
                                                      height: 30.0,
                                                      fit: BoxFit.contain,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 5.0)),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.25,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      valueOrDefault<String>(
                                                        CargoGroup
                                                            .cargoOtherBidsCall
                                                            .vehicleTypeName(
                                                          stackCargoOtherBidsResponse
                                                              .jsonBody,
                                                        ),
                                                        '-',
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .textHead,
                                                                fontSize: 13.0,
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
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'mfw2fo6g' /* Base Price */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.poppins(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 16.0,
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
                                                Container(
                                                  decoration: BoxDecoration(),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(5.0),
                                                    child: Text(
                                                      valueOrDefault<String>(
                                                        functions.amountSymbol(
                                                            CargoGroup
                                                                .cargoOtherBidsCall
                                                                .baseAmount(
                                                                  stackCargoOtherBidsResponse
                                                                      .jsonBody,
                                                                )
                                                                ?.toString(),
                                                            FFAppState()
                                                                .amountsymbol),
                                                        '-',
                                                      ),
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .roboto(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: Color(
                                                                0xFFE700DF),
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
                                              ].divide(SizedBox(height: 5.0)),
                                            ),
                                          ].divide(SizedBox(width: 8.0)),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              if (_model.position != 0)
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            FFLocalizations.of(context).getText(
                                          'gt2vzl4t' /*  ( Your are in  */,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      TextSpan(
                                        text: valueOrDefault<String>(
                                          functions
                                              .driverPositionOrdinalNumbers(
                                                  _model.position?.toString()),
                                          '0',
                                        ),
                                        style: TextStyle(),
                                      ),
                                      TextSpan(
                                        text:
                                            FFLocalizations.of(context).getText(
                                          '2kby1ywh' /*  position ) */,
                                        ),
                                        style: TextStyle(),
                                      )
                                    ],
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
                                  textAlign: TextAlign.center,
                                ),
                              if (_model.priceValidationInc)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 5.0, 0.0, 0.0),
                                  child: Builder(
                                    builder: (context) {
                                      if (_model.validatationTypeinc == 'min') {
                                        return RichText(
                                          textScaler:
                                              MediaQuery.of(context).textScaler,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'by8zmkuw' /* Bid Price must greater than  */,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                text: valueOrDefault<String>(
                                                  functions.amountSymbol(
                                                      CargoGroup
                                                          .cargoOtherBidsCall
                                                          .minAmount(
                                                            stackCargoOtherBidsResponse
                                                                .jsonBody,
                                                          )
                                                          ?.toString(),
                                                      FFAppState()
                                                          .amountsymbol),
                                                  '-',
                                                ),
                                                style: GoogleFonts.roboto(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  fontSize: 12.0,
                                                ),
                                              )
                                            ],
                                            style: FlutterFlowTheme.of(context)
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
                                          textScaler:
                                              MediaQuery.of(context).textScaler,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'lp1l5lgy' /* Bid Price must less than  */,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                text: valueOrDefault<String>(
                                                  functions.amountSymbol(
                                                      CargoGroup
                                                          .cargoOtherBidsCall
                                                          .maxAmount(
                                                            stackCargoOtherBidsResponse
                                                                .jsonBody,
                                                          )
                                                          ?.toString(),
                                                      FFAppState()
                                                          .amountsymbol),
                                                  '-',
                                                ),
                                                style: GoogleFonts.roboto(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  fontSize: 12.0,
                                                ),
                                              )
                                            ],
                                            style: FlutterFlowTheme.of(context)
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
                              Builder(
                                builder: (context) {
                                  if (!_model.isNegotiations) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 10.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textHead,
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
                                                          'CARGO_BIDS_COMP_10_BTN_ON_TAP');
                                                      logFirebaseEvent(
                                                          'Button_update_component_state');
                                                      _model.raisingFare =
                                                          _model.raisingFare! +
                                                              -10;
                                                      _model.isIncreasefare =
                                                          true;
                                                      safeSetState(() {});
                                                      if (CargoGroup
                                                              .cargoOtherBidsCall
                                                              .minAmount(
                                                            stackCargoOtherBidsResponse
                                                                .jsonBody,
                                                          )! >
                                                          _model.raisingFare!) {
                                                        logFirebaseEvent(
                                                            'Button_update_component_state');
                                                        _model.priceValidationInc =
                                                            true;
                                                        _model.validatationTypeinc =
                                                            'min';
                                                        safeSetState(() {});
                                                      } else {
                                                        logFirebaseEvent(
                                                            'Button_update_component_state');
                                                        _model.priceValidationInc =
                                                            false;
                                                        safeSetState(() {});
                                                      }

                                                      logFirebaseEvent(
                                                          'Button_update_component_state');
                                                      _model
                                                          .raisingFare = CargoGroup
                                                                  .cargoOtherBidsCall
                                                                  .minAmount(
                                                                stackCargoOtherBidsResponse
                                                                    .jsonBody,
                                                              )! <
                                                              _model
                                                                  .raisingFare!
                                                          ? _model.raisingFare
                                                          : CargoGroup
                                                              .cargoOtherBidsCall
                                                              .minAmount(
                                                              stackCargoOtherBidsResponse
                                                                  .jsonBody,
                                                            );
                                                      safeSetState(() {});
                                                      logFirebaseEvent(
                                                          'Button_set_form_field');
                                                      safeSetState(() {
                                                        _model.textController
                                                            ?.text = (CargoGroup
                                                                        .cargoOtherBidsCall
                                                                        .minAmount(
                                                                      stackCargoOtherBidsResponse
                                                                          .jsonBody,
                                                                    )! <
                                                                    _model
                                                                        .raisingFare!
                                                                ? _model
                                                                    .raisingFare!
                                                                : CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .minAmount(
                                                                    stackCargoOtherBidsResponse
                                                                        .jsonBody,
                                                                  )!)
                                                            .toString();
                                                      });
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      '1nox7utx' /* - 10 */,
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 35.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  24.0,
                                                                  0.0,
                                                                  24.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .locationRed,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 13.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                              ),
                                                      elevation: 0.0,
                                                      borderSide: BorderSide(
                                                        color:
                                                            Colors.transparent,
                                                        width: 0.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    showLoadingIndicator: false,
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .containerBorder,
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.all(5.0),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            logFirebaseEvent(
                                                                'CARGO_BIDS_COMP_Text_913juo61_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Text_update_component_state');
                                                            _model.isIncreasefare =
                                                                false;
                                                            _model.isNegotiations =
                                                                true;
                                                            safeSetState(() {});
                                                          },
                                                          child: Text(
                                                            valueOrDefault<
                                                                String>(
                                                              functions.amountSymbol(
                                                                  _model.isIncreasefare
                                                                      ? valueOrDefault<String>(
                                                                          _model
                                                                              .raisingFare
                                                                              ?.toString(),
                                                                          '-',
                                                                        )
                                                                      : (CargoGroup.cargoOtherBidsCall.currentAmount(
                                                                                stackCargoOtherBidsResponse.jsonBody,
                                                                              ) !=
                                                                              null
                                                                          ? valueOrDefault<String>(
                                                                              CargoGroup.cargoOtherBidsCall
                                                                                  .currentAmount(
                                                                                    stackCargoOtherBidsResponse.jsonBody,
                                                                                  )
                                                                                  ?.toString(),
                                                                              '-',
                                                                            )
                                                                          : CargoGroup.cargoOtherBidsCall
                                                                              .customerOfferPrice(
                                                                                stackCargoOtherBidsResponse.jsonBody,
                                                                              )
                                                                              ?.toString()),
                                                                  FFAppState().amountsymbol),
                                                              '-',
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .roboto(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      18.0,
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
                                                  ),
                                                  FFButtonWidget(
                                                    onPressed: () async {
                                                      logFirebaseEvent(
                                                          'CARGO_BIDS_COMP__10_BTN_ON_TAP');
                                                      logFirebaseEvent(
                                                          'Button_update_component_state');
                                                      _model.isIncreasefare =
                                                          true;
                                                      _model.raisingFare =
                                                          _model.raisingFare! +
                                                              10;
                                                      safeSetState(() {});
                                                      if (CargoGroup
                                                              .cargoOtherBidsCall
                                                              .maxAmount(
                                                            stackCargoOtherBidsResponse
                                                                .jsonBody,
                                                          )! <
                                                          _model.raisingFare!) {
                                                        logFirebaseEvent(
                                                            'Button_update_component_state');
                                                        _model.priceValidationInc =
                                                            true;
                                                        _model.validatationTypeinc =
                                                            'max';
                                                        safeSetState(() {});
                                                      } else {
                                                        logFirebaseEvent(
                                                            'Button_update_component_state');
                                                        _model.priceValidationInc =
                                                            false;
                                                        safeSetState(() {});
                                                      }

                                                      logFirebaseEvent(
                                                          'Button_update_component_state');
                                                      _model
                                                          .raisingFare = CargoGroup
                                                                  .cargoOtherBidsCall
                                                                  .maxAmount(
                                                                stackCargoOtherBidsResponse
                                                                    .jsonBody,
                                                              )! >
                                                              _model
                                                                  .raisingFare!
                                                          ? _model.raisingFare
                                                          : CargoGroup
                                                              .cargoOtherBidsCall
                                                              .maxAmount(
                                                              stackCargoOtherBidsResponse
                                                                  .jsonBody,
                                                            );
                                                      safeSetState(() {});
                                                      logFirebaseEvent(
                                                          'Button_set_form_field');
                                                      safeSetState(() {
                                                        _model.textController
                                                            ?.text = (CargoGroup
                                                                        .cargoOtherBidsCall
                                                                        .maxAmount(
                                                                      stackCargoOtherBidsResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    _model
                                                                        .raisingFare!
                                                                ? _model
                                                                    .raisingFare!
                                                                : CargoGroup
                                                                    .cargoOtherBidsCall
                                                                    .maxAmount(
                                                                    stackCargoOtherBidsResponse
                                                                        .jsonBody,
                                                                  )!)
                                                            .toString();
                                                      });
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      'j0cialhm' /* + 10 */,
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 35.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  24.0,
                                                                  0.0,
                                                                  24.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .buttonGreen,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 13.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                              ),
                                                      elevation: 0.0,
                                                      borderSide: BorderSide(
                                                        color:
                                                            Colors.transparent,
                                                        width: 0.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    showLoadingIndicator: false,
                                                  ),
                                                ].divide(SizedBox(width: 10.0)),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Builder(
                                          builder: (context) {
                                            if (CargoGroup.cargoOtherBidsCall
                                                    .driverRequestStatus(
                                                  stackCargoOtherBidsResponse
                                                      .jsonBody,
                                                ) ==
                                                'yes') {
                                              return FFButtonWidget(
                                                onPressed:
                                                    !_model.isIncreasefare
                                                        ? null
                                                        : () async {
                                                            logFirebaseEvent(
                                                                'CARGO_BIDS_COMP_SUBMIT_BTN_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Button_update_component_state');
                                                            _model.currentFare =
                                                                _model
                                                                    .raisingFare;
                                                            _model.updatePage(
                                                                () {});
                                                            logFirebaseEvent(
                                                                'Button_backend_call');
                                                            _model.cargoAmountUpdate1 =
                                                                await CargoGroup
                                                                    .cargoAmountUpdateCall
                                                                    .call(
                                                              authToken:
                                                                  FFAppState()
                                                                      .authtoken,
                                                              amount: _model
                                                                  .raisingFare
                                                                  ?.toDouble(),
                                                              cargoTransId: widget
                                                                  .drivertransid,
                                                              graphurl:
                                                                  FFAppConstants
                                                                      .graphqlurl,
                                                            );

                                                            logFirebaseEvent(
                                                                'Button_refresh_database_request');
                                                            safeSetState(() {
                                                              _model
                                                                  .clearCargoOtherBidsCache();
                                                              _model.apiRequestCompleted =
                                                                  false;
                                                            });
                                                            await _model
                                                                .waitForApiRequestCompleted();
                                                            logFirebaseEvent(
                                                                'Button_backend_call');
                                                            _model.cargopostion =
                                                                await CargoGroup
                                                                    .cargoPositionCall
                                                                    .call(
                                                              authToken:
                                                                  FFAppState()
                                                                      .authtoken,
                                                              cargoBookingId:
                                                                  widget
                                                                      .bookingId,
                                                              driverId:
                                                                  FFAppState()
                                                                      .DriverId,
                                                              graphurl:
                                                                  FFAppConstants
                                                                      .graphqlurl,
                                                            );

                                                            logFirebaseEvent(
                                                                'Button_update_component_state');
                                                            _model
                                                                .position = CargoGroup
                                                                        .cargoPositionCall
                                                                        .currentDriverBidAmount(
                                                                      (_model.cargopostion
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                    ) !=
                                                                    null
                                                                ? functions.findBidingPosition(
                                                                    CargoGroup.cargoPositionCall
                                                                        .amountList(
                                                                          (_model.cargopostion?.jsonBody ??
                                                                              ''),
                                                                        )
                                                                        ?.toList(),
                                                                    CargoGroup.cargoPositionCall
                                                                        .transIdList(
                                                                          (_model.cargopostion?.jsonBody ??
                                                                              ''),
                                                                        )
                                                                        ?.toList(),
                                                                    FFAppState().DriverId)
                                                                : 0;
                                                            safeSetState(() {});
                                                            logFirebaseEvent(
                                                                'Button_update_component_state');
                                                            _model.isIncreasefare =
                                                                false;
                                                            safeSetState(() {});
                                                            if (functions
                                                                    .findMinFarePrice(
                                                                        CargoGroup
                                                                            .cargoPositionCall
                                                                            .amountList(
                                                                              (_model.cargopostion?.jsonBody ?? ''),
                                                                            )
                                                                            ?.toList(),
                                                                        CargoGroup
                                                                            .cargoPositionCall
                                                                            .currentDriverBidAmount(
                                                                          (_model.cargopostion?.jsonBody ??
                                                                              ''),
                                                                        )) >
                                                                0) {
                                                              logFirebaseEvent(
                                                                  'Button_custom_action');
                                                              await actions
                                                                  .showToastMessageTop(
                                                                context,
                                                                FFAppState().language ==
                                                                        'tamil'
                                                                    ? 'ஏலத்தில் முதலிடம் பெற நீங்கள் ${functions.amountSymbol(functions.findMinFarePrice(CargoGroup.cargoPositionCall.amountList(
                                                                              (_model.cargopostion?.jsonBody ?? ''),
                                                                            )?.toList(), CargoGroup.cargoPositionCall.currentDriverBidAmount(
                                                                          (_model.cargopostion?.jsonBody ??
                                                                              ''),
                                                                        )).toString(), FFAppState().amountsymbol)}குறைக்க வேண்டும்'
                                                                    : 'You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(CargoGroup.cargoPositionCall.amountList(
                                                                              (_model.cargopostion?.jsonBody ?? ''),
                                                                            )?.toList(), CargoGroup.cargoPositionCall.currentDriverBidAmount(
                                                                          (_model.cargopostion?.jsonBody ??
                                                                              ''),
                                                                        )).toString(), FFAppState().amountsymbol)} to achive least in biding',
                                                                'success',
                                                                5,
                                                              );
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'Button_custom_action');
                                                              await actions
                                                                  .showToastMessageTop(
                                                                context,
                                                                FFAppState().language ==
                                                                        'tamil'
                                                                    ? 'வேண்டுகோள் அனுப்பப்பட்டது'
                                                                    : 'Request sent',
                                                                'success',
                                                                5,
                                                              );
                                                            }

                                                            safeSetState(() {});
                                                          },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  '9wghnx26' /* Submit */,
                                                ),
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 51.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          24.0, 0.0, 24.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .buttonGreen,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.poppins(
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
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          11.0),
                                                  disabledColor:
                                                      Color(0xFF618572),
                                                ),
                                              );
                                            } else {
                                              return FFButtonWidget(
                                                onPressed: () async {
                                                  logFirebaseEvent(
                                                      'CARGO_BIDS_COMP_ACCEPT_BTN_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Button_backend_call');
                                                  _model.cargoAmountAccept =
                                                      await CargoGroup
                                                          .cargoAmountUpdateCall
                                                          .call(
                                                    authToken:
                                                        FFAppState().authtoken,
                                                    amount: _model
                                                                .raisingFare !=
                                                            null
                                                        ? _model.raisingFare
                                                            ?.toDouble()
                                                        : CargoGroup
                                                            .cargoOtherBidsCall
                                                            .customerOfferPrice(
                                                              stackCargoOtherBidsResponse
                                                                  .jsonBody,
                                                            )
                                                            ?.toDouble(),
                                                    cargoTransId:
                                                        widget.drivertransid,
                                                    graphurl: FFAppConstants
                                                        .graphqlurl,
                                                  );

                                                  logFirebaseEvent(
                                                      'Button_refresh_database_request');
                                                  safeSetState(() {
                                                    _model
                                                        .clearCargoOtherBidsCache();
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
                                                  _model.cargopostionCopy =
                                                      await CargoGroup
                                                          .cargoPositionCall
                                                          .call(
                                                    authToken:
                                                        FFAppState().authtoken,
                                                    cargoBookingId:
                                                        widget.bookingId,
                                                    driverId:
                                                        FFAppState().DriverId,
                                                    graphurl: FFAppConstants
                                                        .graphqlurl,
                                                  );

                                                  logFirebaseEvent(
                                                      'Button_update_component_state');
                                                  _model.position = CargoGroup
                                                              .cargoPositionCall
                                                              .currentDriverBidAmount(
                                                            (_model.cargopostionCopy
                                                                    ?.jsonBody ??
                                                                ''),
                                                          ) !=
                                                          null
                                                      ? functions
                                                          .findBidingPosition(
                                                              CargoGroup
                                                                  .cargoPositionCall
                                                                  .amountList(
                                                                    (_model.positionSuccess
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )
                                                                  ?.toList(),
                                                              CargoGroup
                                                                  .cargoPositionCall
                                                                  .transIdList(
                                                                    (_model.positionSuccess
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )
                                                                  ?.toList(),
                                                              FFAppState()
                                                                  .DriverId)
                                                      : 0;
                                                  safeSetState(() {});
                                                  if (functions
                                                          .findMinFarePrice(
                                                              CargoGroup
                                                                  .cargoPositionCall
                                                                  .amountList(
                                                                    (_model.cargopostionCopy
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )
                                                                  ?.toList(),
                                                              CargoGroup
                                                                  .cargoPositionCall
                                                                  .currentDriverBidAmount(
                                                                (_model.cargopostionCopy
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )) >
                                                      0) {
                                                    logFirebaseEvent(
                                                        'Button_custom_action');
                                                    await actions
                                                        .showToastMessageTop(
                                                      context,
                                                      FFAppState().language ==
                                                              'tamil'
                                                          ? 'ஏலத்தில் முதலிடம் பெற நீங்கள் ${functions.amountSymbol(functions.findMinFarePrice(CargoGroup.cargoPositionCall.amountList(
                                                                    (_model.cargopostionCopy
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )?.toList(), CargoGroup.cargoPositionCall.currentDriverBidAmount(
                                                                (_model.cargopostionCopy
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )).toString(), FFAppState().amountsymbol)}குறைக்க வேண்டும்'
                                                          : 'You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(CargoGroup.cargoPositionCall.amountList(
                                                                    (_model.cargopostionCopy
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )?.toList(), CargoGroup.cargoPositionCall.currentDriverBidAmount(
                                                                (_model.cargopostionCopy
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )).toString(), FFAppState().amountsymbol)} to achieve least in biding',
                                                      'success',
                                                      5,
                                                    );
                                                  } else {
                                                    logFirebaseEvent(
                                                        'Button_custom_action');
                                                    await actions
                                                        .showToastMessageTop(
                                                      context,
                                                      FFAppState().language ==
                                                              'tamil'
                                                          ? 'வேண்டுகோள் அனுப்பப்பட்டது'
                                                          : 'Request sent',
                                                      'success',
                                                      5,
                                                    );
                                                  }

                                                  safeSetState(() {});
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'hisu2ked' /* Accept */,
                                                ),
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 51.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          24.0, 0.0, 24.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .buttonGreen,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.poppins(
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
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          11.0),
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  } else {
                                    return Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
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
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 10.0, 0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 10.0, 0.0, 10.0),
                                              child: Text(
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  'knj5jh9h' /* Enter Your Fare */,
                                                ),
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
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .textHead,
                                                      fontSize: 12.0,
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
                                            ),
                                            TextFormField(
                                              controller:
                                                  _model.textController ??=
                                                      TextEditingController(
                                                text: CargoGroup
                                                            .cargoOtherBidsCall
                                                            .currentAmount(
                                                          stackCargoOtherBidsResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null
                                                    ? CargoGroup
                                                        .cargoOtherBidsCall
                                                        .currentAmount(
                                                          stackCargoOtherBidsResponse
                                                              .jsonBody,
                                                        )
                                                        ?.toString()
                                                    : '',
                                              ),
                                              focusNode:
                                                  _model.textFieldFocusNode,
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .inputBorderColor,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .inputBorderColor,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                              ),
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    font: GoogleFonts.roboto(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                              keyboardType:
                                                  TextInputType.number,
                                              validator: _model
                                                  .textControllerValidator
                                                  .asValidator(context),
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .allow(RegExp('[0-9]'))
                                              ],
                                            ),
                                            if (_model.priceValidation)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 10.0, 0.0, 0.0),
                                                child: Builder(
                                                  builder: (context) {
                                                    if (_model
                                                            .validatationType ==
                                                        'min') {
                                                      return RichText(
                                                        textScaler:
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler,
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                '0e9p5x27' /* Bid Price must greater than  */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .poppins(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                    fontSize:
                                                                        12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  valueOrDefault<
                                                                      String>(
                                                                functions.amountSymbol(
                                                                    CargoGroup.cargoOtherBidsCall
                                                                        .minAmount(
                                                                          stackCargoOtherBidsResponse
                                                                              .jsonBody,
                                                                        )
                                                                        ?.toString(),
                                                                    FFAppState().amountsymbol),
                                                                '-',
                                                              ),
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                fontSize: 12.0,
                                                              ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      );
                                                    } else {
                                                      return RichText(
                                                        textScaler:
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler,
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'coumurmn' /* Bid Price must less than  */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .poppins(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                    fontSize:
                                                                        12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  valueOrDefault<
                                                                      String>(
                                                                functions.amountSymbol(
                                                                    CargoGroup.cargoOtherBidsCall
                                                                        .maxAmount(
                                                                          stackCargoOtherBidsResponse
                                                                              .jsonBody,
                                                                        )
                                                                        ?.toString(),
                                                                    FFAppState().amountsymbol),
                                                                '-',
                                                              ),
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                fontSize: 12.0,
                                                              ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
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
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 20.0, 0.0, 0.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                    child: FFButtonWidget(
                                                      onPressed: () async {
                                                        logFirebaseEvent(
                                                            'CARGO_BIDS_COMP_DISMISS_BTN_ON_TAP');
                                                        logFirebaseEvent(
                                                            'Button_update_component_state');
                                                        _model.isNegotiations =
                                                            false;
                                                        safeSetState(() {});
                                                      },
                                                      text: FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'kvsexns6' /* Dismiss */,
                                                      ),
                                                      options: FFButtonOptions(
                                                        height: 40.0,
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    24.0,
                                                                    0.0,
                                                                    24.0,
                                                                    0.0),
                                                        iconPadding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .locationRed,
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                        elevation: 3.0,
                                                        borderSide: BorderSide(
                                                          color: Colors
                                                              .transparent,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: FFButtonWidget(
                                                      onPressed: () async {
                                                        logFirebaseEvent(
                                                            'CARGO_BIDS_COMP_SUBMIT_BTN_ON_TAP');
                                                        if (functions.changeStringToInt(
                                                                _model
                                                                    .textController
                                                                    .text)! >=
                                                            CargoGroup
                                                                .cargoOtherBidsCall
                                                                .minAmount(
                                                              stackCargoOtherBidsResponse
                                                                  .jsonBody,
                                                            )!) {
                                                          logFirebaseEvent(
                                                              'Button_update_component_state');
                                                          _model.priceValidation =
                                                              false;
                                                          safeSetState(() {});
                                                          logFirebaseEvent(
                                                              'Button_backend_call');
                                                          _model.priceUpdateOtherBids =
                                                              await CargoGroup
                                                                  .cargoOtherBidsCall
                                                                  .call(
                                                            authToken:
                                                                FFAppState()
                                                                    .authtoken,
                                                            cargoBookingId:
                                                                widget
                                                                    .bookingId,
                                                            driverId:
                                                                FFAppState()
                                                                    .DriverId,
                                                            graphurl:
                                                                FFAppConstants
                                                                    .graphqlurl,
                                                          );

                                                          if (functions.changeStringToInt(
                                                                  _model
                                                                      .textController
                                                                      .text)! <=
                                                              CargoGroup
                                                                  .cargoOtherBidsCall
                                                                  .maxAmount(
                                                                stackCargoOtherBidsResponse
                                                                    .jsonBody,
                                                              )!) {
                                                            logFirebaseEvent(
                                                                'Button_backend_call');
                                                            _model.cargoAmountUpdate12 =
                                                                await CargoGroup
                                                                    .cargoAmountUpdateCall
                                                                    .call(
                                                              authToken:
                                                                  FFAppState()
                                                                      .authtoken,
                                                              amount: double
                                                                  .tryParse(_model
                                                                      .textController
                                                                      .text),
                                                              cargoTransId: widget
                                                                  .drivertransid,
                                                              graphurl:
                                                                  FFAppConstants
                                                                      .graphqlurl,
                                                            );

                                                            logFirebaseEvent(
                                                                'Button_refresh_database_request');
                                                            safeSetState(() {
                                                              _model
                                                                  .clearCargoOtherBidsCache();
                                                              _model.apiRequestCompleted =
                                                                  false;
                                                            });
                                                            await _model
                                                                .waitForApiRequestCompleted();
                                                            logFirebaseEvent(
                                                                'Button_update_component_state');
                                                            _model.isNegotiations =
                                                                false;
                                                            safeSetState(() {});
                                                            logFirebaseEvent(
                                                                'Button_backend_call');
                                                            _model.cargopostionneg =
                                                                await CargoGroup
                                                                    .cargoPositionCall
                                                                    .call(
                                                              authToken:
                                                                  FFAppState()
                                                                      .authtoken,
                                                              cargoBookingId:
                                                                  widget
                                                                      .bookingId,
                                                              driverId:
                                                                  FFAppState()
                                                                      .DriverId,
                                                              graphurl:
                                                                  FFAppConstants
                                                                      .graphqlurl,
                                                            );

                                                            logFirebaseEvent(
                                                                'Button_update_component_state');
                                                            _model.position = functions
                                                                .findBidingPosition(
                                                                    CargoGroup
                                                                        .cargoPositionCall
                                                                        .amountList(
                                                                          (_model.cargopostionneg?.jsonBody ??
                                                                              ''),
                                                                        )
                                                                        ?.toList(),
                                                                    CargoGroup
                                                                        .cargoPositionCall
                                                                        .transIdList(
                                                                          (_model.cargopostionneg?.jsonBody ??
                                                                              ''),
                                                                        )
                                                                        ?.toList(),
                                                                    FFAppState()
                                                                        .DriverId);
                                                            safeSetState(() {});
                                                            if (functions
                                                                    .findMinFarePrice(
                                                                        CargoGroup
                                                                            .cargoPositionCall
                                                                            .amountList(
                                                                              (_model.cargopostionneg?.jsonBody ?? ''),
                                                                            )
                                                                            ?.toList(),
                                                                        CargoGroup
                                                                            .cargoPositionCall
                                                                            .currentDriverBidAmount(
                                                                          (_model.cargopostionneg?.jsonBody ??
                                                                              ''),
                                                                        )) >
                                                                0) {
                                                              logFirebaseEvent(
                                                                  'Button_custom_action');
                                                              await actions
                                                                  .showToastMessageTop(
                                                                context,
                                                                FFAppState().language ==
                                                                        'tamil'
                                                                    ? 'ஏலத்தில் முதலிடம் பெற நீங்கள் ${functions.amountSymbol(functions.findMinFarePrice(CargoGroup.cargoPositionCall.amountList(
                                                                              (_model.cargopostionneg?.jsonBody ?? ''),
                                                                            )?.toList(), CargoGroup.cargoPositionCall.currentDriverBidAmount(
                                                                          (_model.cargopostionneg?.jsonBody ??
                                                                              ''),
                                                                        )).toString(), FFAppState().amountsymbol)}குறைக்க வேண்டும்'
                                                                    : 'You need to reduce ${functions.amountSymbol(functions.findMinFarePrice(CargoGroup.cargoPositionCall.amountList(
                                                                              (_model.cargopostionneg?.jsonBody ?? ''),
                                                                            )?.toList(), CargoGroup.cargoPositionCall.currentDriverBidAmount(
                                                                          (_model.cargopostionneg?.jsonBody ??
                                                                              ''),
                                                                        )).toString(), FFAppState().amountsymbol)} to achive least in biding',
                                                                'success',
                                                                5,
                                                              );
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'Button_custom_action');
                                                              await actions
                                                                  .showToastMessageTop(
                                                                context,
                                                                FFAppState().language ==
                                                                        'tamil'
                                                                    ? 'விலை உயர்த்தப்பட்டது'
                                                                    : 'Fair Raised',
                                                                'success',
                                                                5,
                                                              );
                                                            }
                                                          } else {
                                                            logFirebaseEvent(
                                                                'Button_update_component_state');
                                                            _model.priceValidation =
                                                                true;
                                                            _model.validatationType =
                                                                'max';
                                                            safeSetState(() {});
                                                          }
                                                        } else {
                                                          logFirebaseEvent(
                                                              'Button_update_component_state');
                                                          _model.priceValidation =
                                                              true;
                                                          _model.validatationType =
                                                              'min';
                                                          safeSetState(() {});
                                                        }

                                                        safeSetState(() {});
                                                      },
                                                      text: FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'gkr3pqdx' /* Submit */,
                                                      ),
                                                      options: FFButtonOptions(
                                                        height: 40.0,
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    24.0,
                                                                    0.0,
                                                                    24.0,
                                                                    0.0),
                                                        iconPadding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .buttonGreen,
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                        elevation: 3.0,
                                                        borderSide: BorderSide(
                                                          color: Colors
                                                              .transparent,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 15.0)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                        );
                      } else {
                        return Padding(
                          padding: EdgeInsets.all(15.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  'kumx76f6' /* Confirm To Book Automatically ... */,
                                ),
                                textAlign: TextAlign.center,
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
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  logFirebaseEvent(
                                      'CARGO_BIDS_COMP_CONFIRM_BTN_ON_TAP');
                                  logFirebaseEvent('Button_backend_call');
                                  _model.cargoBook = await CargoGroup
                                      .cargoBookConfirmCall
                                      .call(
                                    graphurl: FFAppConstants.graphqlurl,
                                    authToken: FFAppState().authtoken,
                                    cargoLineId: widget.drivertransid,
                                  );

                                  if ((_model.cargoBook?.succeeded ?? true)) {
                                    if (CargoGroup.cargoBookConfirmCall.status(
                                          (_model.cargoBook?.jsonBody ?? ''),
                                        ) ==
                                        'driver_confirmed') {
                                      logFirebaseEvent('Button_wait__delay');
                                      await Future.delayed(
                                          const Duration(milliseconds: 3000));
                                      logFirebaseEvent('Button_navigate_to');
                                      if (Navigator.of(context).canPop()) {
                                        context.pop();
                                      }
                                      context.pushNamed(
                                        CargoPickupWidget.routeName,
                                        queryParameters: {
                                          'bookingId': serializeParam(
                                            widget.bookingId,
                                            ParamType.int,
                                          ),
                                        }.withoutNulls,
                                      );
                                    } else {
                                      logFirebaseEvent('Button_custom_action');
                                      await actions.showToastMessage(
                                        context,
                                        'Driver Confirmed By Other User',
                                        'success',
                                        3,
                                      );
                                    }
                                  } else {
                                    logFirebaseEvent('Button_custom_action');
                                    await actions.showToastMessage(
                                      context,
                                      'Error While Confirm Driver',
                                      'error',
                                      3,
                                    );
                                  }

                                  safeSetState(() {});
                                },
                                text: FFLocalizations.of(context).getText(
                                  'cnyblvq5' /* Confirm */,
                                ),
                                options: FFButtonOptions(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 50.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color:
                                      FlutterFlowTheme.of(context).buttonGreen,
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
                                        color: Colors.white,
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
                            ].divide(SizedBox(height: 10.0)),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
