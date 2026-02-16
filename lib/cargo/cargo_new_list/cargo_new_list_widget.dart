import '/backend/api_requests/api_calls.dart';
import '/cargo/cargo_bids/cargo_bids_widget.dart';
import '/components/language_component_widget.dart';
import '/components/new_request_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cargo_new_list_model.dart';
export 'cargo_new_list_model.dart';

class CargoNewListWidget extends StatefulWidget {
  const CargoNewListWidget({super.key});

  @override
  State<CargoNewListWidget> createState() => _CargoNewListWidgetState();
}

class _CargoNewListWidgetState extends State<CargoNewListWidget> {
  late CargoNewListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CargoNewListModel());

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
      width: double.infinity,
      height: MediaQuery.sizeOf(context).height * 1.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                child: Builder(
                  builder: (context) {
                    final cargoBooking = FFAppState().cargoRequestList.toList();
                    if (cargoBooking.isEmpty) {
                      return Center(
                        child: NewRequestWidget(),
                      );
                    }

                    return Column(
                      mainAxisSize: MainAxisSize.max,
                      children: List.generate(cargoBooking.length,
                              (cargoBookingIndex) {
                        final cargoBookingItem =
                            cargoBooking[cargoBookingIndex];
                        return InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'CARGO_NEW_LIST_Container_trcjatj8_ON_TAP');
                            logFirebaseEvent('Container_backend_call');
                            _model.checkWalletStatusView =
                                await DriverAPIGroup.checkWalletStatusCall.call(
                              authToken: FFAppState().authtoken,
                              driverId: FFAppState().DriverId,
                              graphurl: FFAppConstants.graphqlurl,
                            );

                            if ((_model.checkWalletStatusView?.succeeded ??
                                true)) {
                              if (!DriverAPIGroup.checkWalletStatusCall.check(
                                (_model.checkWalletStatusView?.jsonBody ?? ''),
                              )!) {
                                logFirebaseEvent('Container_custom_action');
                                await actions.audioControl(
                                  'stop',
                                );
                                logFirebaseEvent('Container_bottom_sheet');
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  useSafeArea: true,
                                  context: context,
                                  builder: (context) {
                                    return WebViewAware(
                                      child: Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: CargoBidsWidget(
                                          id: getJsonField(
                                            cargoBookingItem,
                                            r'''$.id''',
                                          ),
                                          bookingId: getJsonField(
                                            cargoBookingItem,
                                            r'''$.id''',
                                          ),
                                          drivertransid: getJsonField(
                                            cargoBookingItem,
                                            r'''$.cargo_bidding_prices[0].id''',
                                          ),
                                          refreshAction: (status) async {},
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              } else {
                                logFirebaseEvent('Container_custom_action');
                                await actions.showToastMessage(
                                  context,
                                  'Wallet Balance is to low , Recharge to get order',
                                  'error',
                                  5,
                                );
                              }
                            } else {
                              logFirebaseEvent('Container_custom_action');
                              await actions.showToastMessage(
                                context,
                                'Something Went Wrong',
                                'error',
                                5,
                              );
                            }

                            safeSetState(() {});
                          },
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: functions.jsonToString(getJsonField(
                                          cargoBookingItem,
                                          r'''$.cargo_bidding_prices[0].request_status''',
                                        )) ==
                                        'yes'
                                    ? FlutterFlowTheme.of(context).locationGreen
                                    : FlutterFlowTheme.of(context)
                                        .containerBorder,
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 10.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 10.0, 10.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Builder(
                                          builder: (context) {
                                            if (((functions.jsonToInteger(
                                                        getJsonField(
                                                      cargoBookingItem,
                                                      r'''$.night_charge''',
                                                    ))!) +
                                                    (functions.jsonToInteger(
                                                        getJsonField(
                                                      cargoBookingItem,
                                                      r'''$.surge_charge''',
                                                    ))!)) >
                                                0) {
                                              return Text(
                                                '${valueOrDefault<String>(
                                                  functions.amountSymbol(
                                                      functions
                                                          .subractValues(
                                                              functions
                                                                  .jsonToInteger(
                                                                      getJsonField(
                                                                cargoBookingItem,
                                                                r'''$.customer_offer_price''',
                                                              )),
                                                              (functions.jsonToInteger(
                                                                      getJsonField(
                                                                    cargoBookingItem,
                                                                    r'''$.night_charge''',
                                                                  ))!) +
                                                                  (functions
                                                                      .jsonToInteger(
                                                                          getJsonField(
                                                                    cargoBookingItem,
                                                                    r'''$.surge_charge''',
                                                                  ))!))
                                                          ?.toString(),
                                                      FFAppState()
                                                          .amountsymbol),
                                                  '-',
                                                )} + ${functions.amountSymbol(((functions.jsonToInteger(getJsonField(
                                                      cargoBookingItem,
                                                      r'''$.night_charge''',
                                                    ))!) + (functions.jsonToInteger(getJsonField(
                                                      cargoBookingItem,
                                                      r'''$.surge_charge''',
                                                    ))!)).toString(), FFAppState().amountsymbol)}',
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
                                              );
                                            } else {
                                              return Text(
                                                valueOrDefault<String>(
                                                  functions.amountSymbol(
                                                      getJsonField(
                                                        cargoBookingItem,
                                                        r'''$.customer_offer_price''',
                                                      ).toString(),
                                                      FFAppState()
                                                          .amountsymbol),
                                                  '-',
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
                                              );
                                            }
                                          },
                                        ),
                                        Flexible(
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(1.0, -1.0),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              child: Image.network(
                                                functions.imageConverterFAQ(
                                                    getJsonField(
                                                      cargoBookingItem,
                                                      r'''$.vehicle_type.id''',
                                                    ),
                                                    'vehicle.type',
                                                    FFAppConstants.weburl,
                                                    'image')!,
                                                width: 40.0,
                                                height: 40.0,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                  ),
                                  Divider(
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .containerBorder,
                                  ),
                                  if (functions.jsonToInteger(getJsonField(
                                        cargoBookingItem,
                                        r'''$.cargo_bidding_prices[0].dry_run_charge''',
                                      ))! >
                                      0)
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  10.0, 0.0, 10.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'x3oylrg3' /* Semja Incentive :  */,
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
                                                              fontSize: 17.0,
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
                                                    Flexible(
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          functions
                                                              .amountSymbol(
                                                                  getJsonField(
                                                                    cargoBookingItem,
                                                                    r'''$.cargo_bidding_prices[0].dry_run_charge''',
                                                                  ).toString(),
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
                                                              fontSize: 17.0,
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
                                              ),
                                            ].divide(SizedBox(width: 10.0)),
                                          ),
                                        ),
                                        Divider(
                                          thickness: 1.0,
                                          color: FlutterFlowTheme.of(context)
                                              .containerBorder,
                                        ),
                                      ],
                                    ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 10.0, 5.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        RichText(
                                          textScaler:
                                              MediaQuery.of(context).textScaler,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  '76wzuryf' /* Pickup Distance :  */,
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
                                                              .primaryText,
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
                                                text: '${valueOrDefault<String>(
                                                  getJsonField(
                                                    cargoBookingItem,
                                                    r'''$.cargo_bidding_prices[0].km''',
                                                  )?.toString(),
                                                  '0',
                                                )} km',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w500,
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
                                        ),
                                      ].divide(SizedBox(width: 15.0)),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 10.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Container(
                                          width: 20.0,
                                          height: 20.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .tertiary,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Text(
                                              FFLocalizations.of(context)
                                                  .getText(
                                                'da3p6cyj' /* A */,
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
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .white,
                                                    fontSize: 11.0,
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
                                        ),
                                        Flexible(
                                          child: Container(
                                            decoration: BoxDecoration(),
                                            child: wrapWithModel(
                                              model: _model
                                                  .languageComponentModels1
                                                  .getModel(
                                                cargoBookingIndex.toString(),
                                                cargoBookingIndex,
                                              ),
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: LanguageComponentWidget(
                                                key: Key(
                                                  'Keygcu_${cargoBookingIndex.toString()}',
                                                ),
                                                input: valueOrDefault<String>(
                                                  getJsonField(
                                                    cargoBookingItem,
                                                    r'''$.pickup_location''',
                                                  )?.toString(),
                                                  '-',
                                                ),
                                                language: FFAppState().language,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 15.0)),
                                    ),
                                  ),
                                  Divider(
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .containerBorder,
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 10.0, 5.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        RichText(
                                          textScaler:
                                              MediaQuery.of(context).textScaler,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'o4l8ajkt' /* Drop Distance :  */,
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
                                                              .primaryText,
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
                                                text: '${getJsonField(
                                                  cargoBookingItem,
                                                  r'''$.km''',
                                                ).toString()} km',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w500,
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
                                        ),
                                      ].divide(SizedBox(width: 15.0)),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 10.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Container(
                                          width: 20.0,
                                          height: 20.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .buttonGreen,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Text(
                                              FFLocalizations.of(context)
                                                  .getText(
                                                'bkopq82q' /* B */,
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
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .white,
                                                    fontSize: 11.0,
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
                                        ),
                                        Flexible(
                                          child: Container(
                                            decoration: BoxDecoration(),
                                            child: wrapWithModel(
                                              model: _model
                                                  .languageComponentModels2
                                                  .getModel(
                                                cargoBookingIndex.toString(),
                                                cargoBookingIndex,
                                              ),
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: LanguageComponentWidget(
                                                key: Key(
                                                  'Key4kx_${cargoBookingIndex.toString()}',
                                                ),
                                                input: valueOrDefault<String>(
                                                  getJsonField(
                                                    cargoBookingItem,
                                                    r'''$.drop_location''',
                                                  )?.toString(),
                                                  '-',
                                                ),
                                                language: FFAppState().language,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 15.0)),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 10.0, 10.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'CARGO_NEW_LIST_COMP_IGNORE_BTN_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_backend_call');
                                              _model.checkWalletStatusReject =
                                                  await DriverAPIGroup
                                                      .checkWalletStatusCall
                                                      .call(
                                                authToken:
                                                    FFAppState().authtoken,
                                                driverId: FFAppState().DriverId,
                                                graphurl:
                                                    FFAppConstants.graphqlurl,
                                              );

                                              if ((_model
                                                      .checkWalletStatusReject
                                                      ?.succeeded ??
                                                  true)) {
                                                if (!DriverAPIGroup
                                                    .checkWalletStatusCall
                                                    .check(
                                                  (_model.checkWalletStatusReject
                                                          ?.jsonBody ??
                                                      ''),
                                                )!) {
                                                  logFirebaseEvent(
                                                      'Button_custom_action');
                                                  await actions.audioControl(
                                                    'stop',
                                                  );
                                                  logFirebaseEvent(
                                                      'Button_backend_call');
                                                  _model.unlinkCargoRequest =
                                                      await CargoGroup
                                                          .unlinkDriverCargoTransListCall
                                                          .call(
                                                    authToken:
                                                        FFAppState().authtoken,
                                                    driverTranId: getJsonField(
                                                      cargoBookingItem,
                                                      r'''$.cargo_bidding_prices[0].id''',
                                                    ),
                                                    graphurl: FFAppConstants
                                                        .graphqlurl,
                                                  );
                                                } else {
                                                  logFirebaseEvent(
                                                      'Button_custom_action');
                                                  await actions
                                                      .showToastMessage(
                                                    context,
                                                    'Wallet Balance is to low , Recharge to get order',
                                                    'error',
                                                    5,
                                                  );
                                                }
                                              } else {
                                                logFirebaseEvent(
                                                    'Button_custom_action');
                                                await actions.showToastMessage(
                                                  context,
                                                  'Something Went Wrong',
                                                  'error',
                                                  5,
                                                );
                                              }

                                              safeSetState(() {});
                                            },
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              'r332zlts' /* Ignore */,
                                            ),
                                            options: FFButtonOptions(
                                              height: 30.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      24.0, 0.0, 24.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .locationRed,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.poppins(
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
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'CARGO_NEW_LIST_COMP_NEGOTIATE_BTN_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_backend_call');
                                              _model.checkWalletStatusAccept =
                                                  await DriverAPIGroup
                                                      .checkWalletStatusCall
                                                      .call(
                                                authToken:
                                                    FFAppState().authtoken,
                                                driverId: FFAppState().DriverId,
                                                graphurl:
                                                    FFAppConstants.graphqlurl,
                                              );

                                              if ((_model
                                                      .checkWalletStatusAccept
                                                      ?.succeeded ??
                                                  true)) {
                                                if (!DriverAPIGroup
                                                    .checkWalletStatusCall
                                                    .check(
                                                  (_model.checkWalletStatusAccept
                                                          ?.jsonBody ??
                                                      ''),
                                                )!) {
                                                  logFirebaseEvent(
                                                      'Button_custom_action');
                                                  await actions.audioControl(
                                                    'stop',
                                                  );
                                                  logFirebaseEvent(
                                                      'Button_bottom_sheet');
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    enableDrag: false,
                                                    useSafeArea: true,
                                                    context: context,
                                                    builder: (context) {
                                                      return WebViewAware(
                                                        child: Padding(
                                                          padding: MediaQuery
                                                              .viewInsetsOf(
                                                                  context),
                                                          child:
                                                              CargoBidsWidget(
                                                            id: getJsonField(
                                                              cargoBookingItem,
                                                              r'''$.id''',
                                                            ),
                                                            bookingId:
                                                                getJsonField(
                                                              cargoBookingItem,
                                                              r'''$.id''',
                                                            ),
                                                            drivertransid:
                                                                getJsonField(
                                                              cargoBookingItem,
                                                              r'''$.cargo_bidding_prices[0].id''',
                                                            ),
                                                            refreshAction:
                                                                (status) async {},
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() {}));
                                                } else {
                                                  logFirebaseEvent(
                                                      'Button_custom_action');
                                                  await actions
                                                      .showToastMessage(
                                                    context,
                                                    'Wallet Balance is to low , Recharge to get order',
                                                    'error',
                                                    5,
                                                  );
                                                }
                                              } else {
                                                logFirebaseEvent(
                                                    'Button_custom_action');
                                                await actions.showToastMessage(
                                                  context,
                                                  'Something Went Wrong',
                                                  'error',
                                                  5,
                                                );
                                              }

                                              safeSetState(() {});
                                            },
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              'gdlvcorq' /* Negotiate */,
                                            ),
                                            options: FFButtonOptions(
                                              height: 30.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      10.0, 0.0, 10.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .buttonGreen,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.poppins(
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
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 5.0)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      })
                          .divide(SizedBox(height: 15.0))
                          .addToStart(SizedBox(height: 15.0))
                          .addToEnd(SizedBox(height: 15.0)),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
