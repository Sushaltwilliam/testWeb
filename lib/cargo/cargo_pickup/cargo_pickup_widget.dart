import '/all_component/cancel_drive_cargo/cancel_drive_cargo_widget.dart';
import '/backend/api_requests/api_calls.dart';
import '/book_ride/chat_component_cargo/chat_component_cargo_widget.dart';
import '/cargo/cargo_complete_trip/cargo_complete_trip_widget.dart';
import '/cargo/cargo_confirm_trip_arrived/cargo_confirm_trip_arrived_widget.dart';
import '/cargo/cargo_reach_drop_location/cargo_reach_drop_location_widget.dart';
import '/cargo/cargo_reason_fro_completed/cargo_reason_fro_completed_widget.dart';
import '/cargo/cargo_start_trip/cargo_start_trip_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/instant_timer.dart';
import '/flutter_flow/upload_data.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:styled_divider/styled_divider.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cargo_pickup_model.dart';
export 'cargo_pickup_model.dart';

class CargoPickupWidget extends StatefulWidget {
  const CargoPickupWidget({
    super.key,
    required this.bookingId,
  });

  final int? bookingId;

  static String routeName = 'CargoPickup';
  static String routePath = '/cargoPickup';

  @override
  State<CargoPickupWidget> createState() => _CargoPickupWidgetState();
}

class _CargoPickupWidgetState extends State<CargoPickupWidget>
    with TickerProviderStateMixin {
  late CargoPickupModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CargoPickupModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'CargoPickup'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CARGO_PICKUP_CargoPickup_ON_INIT_STATE');
      logFirebaseEvent('CargoPickup_backend_call');
      _model.cargobook = await CargoGroup.cargoBookingViewConfirmCall.call(
        authToken: FFAppState().authtoken,
        cargoBookingId: widget.bookingId,
        driverId: FFAppState().DriverId,
        graphurl: FFAppConstants.graphqlurl,
      );

      if ((CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                (_model.cargobook?.jsonBody ?? ''),
              ) ==
              'reached') ||
          (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                (_model.cargobook?.jsonBody ?? ''),
              ) ==
              'reached_drop')) {
        logFirebaseEvent('CargoPickup_stop_periodic_action');
        _model.LoadTimer?.cancel();
        logFirebaseEvent('CargoPickup_backend_call');
        _model.cargoBookViewnew1 =
            await CargoGroup.cargoBookingViewConfirmCall.call(
          authToken: FFAppState().authtoken,
          cargoBookingId: widget.bookingId,
          driverId: FFAppState().DriverId,
          graphurl: FFAppConstants.graphqlurl,
        );

        logFirebaseEvent('CargoPickup_backend_call');
        _model.waitingtime1 = await CargoGroup.findVehicleWaitingTimeCall.call(
          vehicleTypeId: CargoGroup.cargoBookingViewConfirmCall.vehicleTypeId(
            (_model.cargoBookViewnew1?.jsonBody ?? ''),
          ),
          graphurl: FFAppConstants.graphqlurl,
          authToken: FFAppState().authtoken,
        );

        if (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
              (_model.cargoBookViewnew1?.jsonBody ?? ''),
            ) ==
            'reached') {
          logFirebaseEvent('CargoPickup_update_page_state');
          _model.timertext = () {
            if (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                  (_model.cargoBookViewnew1?.jsonBody ?? ''),
                ) ==
                'reached') {
              return functions.difference(
                  functions
                      .minToMilli(CargoGroup.findVehicleWaitingTimeCall.min(
                    (_model.waitingtime1?.jsonBody ?? ''),
                  )),
                  functions.twoDateTimeInterval(
                      functions.addFiveyearsReverceTimer(
                          CargoGroup.cargoBookingViewConfirmCall.reachtime(
                        (_model.cargoBookViewnew1?.jsonBody ?? ''),
                      )),
                      getCurrentTimestamp.toString()))!;
            } else if (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                  (_model.cargoBookViewnew1?.jsonBody ?? ''),
                ) ==
                'reached_drop') {
              return functions.difference(
                  functions
                      .minToMilli(CargoGroup.findVehicleWaitingTimeCall.min(
                    (_model.waitingtime1?.jsonBody ?? ''),
                  )),
                  functions.addition(
                      functions.twoDateTimeInterval(
                          CargoGroup.cargoBookingViewConfirmCall.reachtime(
                            (_model.cargoBookViewnew1?.jsonBody ?? ''),
                          ),
                          CargoGroup.cargoBookingViewConfirmCall.starttime(
                            (_model.cargoBookViewnew1?.jsonBody ?? ''),
                          )),
                      functions.twoDateTimeInterval(
                          functions.addFiveyearsReverceTimer(
                              CargoGroup.cargoBookingViewConfirmCall.droptime(
                            (_model.cargoBookViewnew1?.jsonBody ?? ''),
                          )),
                          getCurrentTimestamp.toString())))!;
            } else {
              return functions
                  .minToMilli(CargoGroup.findVehicleWaitingTimeCall.min(
                (_model.waitingtime1?.jsonBody ?? ''),
              ))!;
            }
          }();
          safeSetState(() {});
        } else {
          logFirebaseEvent('CargoPickup_update_page_state');
          _model.timertextNew = () {
            if (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                  (_model.cargoBookViewnew1?.jsonBody ?? ''),
                ) ==
                'reached') {
              return functions.difference(
                  functions
                      .minToMilli(CargoGroup.findVehicleWaitingTimeCall.min(
                    (_model.waitingtime1?.jsonBody ?? ''),
                  )),
                  functions.twoDateTimeInterval(
                      functions.addFiveyearsReverceTimer(
                          CargoGroup.cargoBookingViewConfirmCall.reachtime(
                        (_model.cargoBookViewnew1?.jsonBody ?? ''),
                      )),
                      getCurrentTimestamp.toString()))!;
            } else if (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                  (_model.cargoBookViewnew1?.jsonBody ?? ''),
                ) ==
                'reached_drop') {
              return functions.difference(
                  functions
                      .minToMilli(CargoGroup.findVehicleWaitingTimeCall.min(
                    (_model.waitingtime1?.jsonBody ?? ''),
                  )),
                  functions.addition(
                      functions.twoDateTimeInterval(
                          CargoGroup.cargoBookingViewConfirmCall.reachtime(
                            (_model.cargoBookViewnew1?.jsonBody ?? ''),
                          ),
                          CargoGroup.cargoBookingViewConfirmCall.starttime(
                            (_model.cargoBookViewnew1?.jsonBody ?? ''),
                          )),
                      functions.twoDateTimeInterval(
                          functions.addFiveyearsReverceTimer(
                              CargoGroup.cargoBookingViewConfirmCall.droptime(
                            (_model.cargoBookViewnew1?.jsonBody ?? ''),
                          )),
                          getCurrentTimestamp.toString())))!;
            } else {
              return functions
                  .minToMilli(CargoGroup.findVehicleWaitingTimeCall.min(
                (_model.waitingtime1?.jsonBody ?? ''),
              ))!;
            }
          }();
          safeSetState(() {});
        }

        logFirebaseEvent('CargoPickup_start_periodic_action');
        _model.LoadTimer = InstantTimer.periodic(
          duration: Duration(milliseconds: 1000),
          callback: (timer) async {
            if (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                  (_model.cargoBookViewnew1?.jsonBody ?? ''),
                ) ==
                'reached') {
              if (_model.timerbool) {
                logFirebaseEvent('CargoPickup_update_page_state');
                _model.timertext = _model.timertext + 1000;
                safeSetState(() {});
              } else {
                logFirebaseEvent('CargoPickup_update_page_state');
                _model.timertext = _model.timertext + -1000;
                safeSetState(() {});
                if (_model.timertext <= 0) {
                  logFirebaseEvent('CargoPickup_update_page_state');
                  _model.timerbool = true;
                  _model.timertext = functions.minusToPlus(_model.timertext)!;
                  safeSetState(() {});
                }
              }
            }
          },
          startImmediately: true,
        );
      }
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    _model.expandableExpandableController =
        ExpandableController(initialExpanded: false);
    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            color: FlutterFlowTheme.of(context).primaryBackground,
            angle: 0.785,
          ),
        ],
      ),
    });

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
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 30.0,
            height: 30.0,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                FlutterFlowTheme.of(context).buttonGreen,
              ),
            ),
          ),
        ),
      );
    }

    return FutureBuilder<ApiCallResponse>(
      future: _model
          .cargoBookingViewConfirm(
        requestFn: () => CargoGroup.cargoBookingViewConfirmCall.call(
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
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 30.0,
                height: 30.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).buttonGreen,
                  ),
                ),
              ),
            ),
          );
        }
        final cargoPickupCargoBookingViewConfirmResponse = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: WillPopScope(
            onWillPop: () async => false,
            child: Scaffold(
              key: scaffoldKey,
              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
              appBar: AppBar(
                backgroundColor: FlutterFlowTheme.of(context).primary,
                automaticallyImplyLeading: false,
                title: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          if (CargoGroup.cargoBookingViewConfirmCall
                                  .bookingStatus(
                                cargoPickupCargoBookingViewConfirmResponse
                                    .jsonBody,
                              ) ==
                              'confirm') {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'f1ip1ha6' /* On the Way to Pickup */,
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
                                    color:
                                        FlutterFlowTheme.of(context).textHead,
                                    fontSize: 19.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            );
                          } else if (CargoGroup.cargoBookingViewConfirmCall
                                  .bookingStatus(
                                cargoPickupCargoBookingViewConfirmResponse
                                    .jsonBody,
                              ) ==
                              'reached') {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'pq2mpxvs' /* Reached Customer Location */,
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
                                    color:
                                        FlutterFlowTheme.of(context).textHead,
                                    fontSize: 19.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            );
                          } else if (CargoGroup.cargoBookingViewConfirmCall
                                  .bookingStatus(
                                cargoPickupCargoBookingViewConfirmResponse
                                    .jsonBody,
                              ) ==
                              'transit') {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'n9yd055f' /* Traveling to Destination */,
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
                                    color:
                                        FlutterFlowTheme.of(context).textHead,
                                    fontSize: 19.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            );
                          } else if (CargoGroup.cargoBookingViewConfirmCall
                                  .bookingStatus(
                                cargoPickupCargoBookingViewConfirmResponse
                                    .jsonBody,
                              ) ==
                              'reached_drop') {
                            return Text(
                              FFLocalizations.of(context).getText(
                                'wnu00irf' /* Reached Drop Location */,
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
                                    color:
                                        FlutterFlowTheme.of(context).textHead,
                                    fontSize: 19.0,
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
                                '0vg0qqdj' /* Trip Completed */,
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
                                    color:
                                        FlutterFlowTheme.of(context).textHead,
                                    fontSize: 19.0,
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
                    ),
                    if ((CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                              cargoPickupCargoBookingViewConfirmResponse
                                  .jsonBody,
                            ) !=
                            'reached_drop') &&
                        (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                              cargoPickupCargoBookingViewConfirmResponse
                                  .jsonBody,
                            ) !=
                            'complete') &&
                        (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                              cargoPickupCargoBookingViewConfirmResponse
                                  .jsonBody,
                            ) !=
                            'transit'))
                      Builder(
                        builder: (context) => InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'CARGO_PICKUP_Container_sq6dqobt_ON_TAP');
                            logFirebaseEvent('Container_alert_dialog');
                            await showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return Dialog(
                                  elevation: 0,
                                  insetPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.transparent,
                                  alignment: AlignmentDirectional(0.0, 0.0)
                                      .resolve(Directionality.of(context)),
                                  child: WebViewAware(
                                    child: GestureDetector(
                                      onTap: () {
                                        FocusScope.of(dialogContext).unfocus();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: CancelDriveCargoWidget(
                                        bookingId: widget.bookingId!,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).locationRed,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 5.0, 10.0, 5.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      'dcyzjik4' /* Cancel */,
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
                                          color: FlutterFlowTheme.of(context)
                                              .white,
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(width: 10.0)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    if ((CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                              cargoPickupCargoBookingViewConfirmResponse
                                  .jsonBody,
                            ) ==
                            'reached_drop') ||
                        (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                              cargoPickupCargoBookingViewConfirmResponse
                                  .jsonBody,
                            ) ==
                            'complete') ||
                        (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                              cargoPickupCargoBookingViewConfirmResponse
                                  .jsonBody,
                            ) ==
                            'transit'))
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent(
                              'CARGO_PICKUP_Container_c4eanori_ON_TAP');
                          logFirebaseEvent('Container_backend_call');
                          _model.callNumber =
                              await NewCargoBookingGroup.driverSOSCall.call(
                            authToken: FFAppState().authtoken,
                            graphurl: FFAppConstants.graphqlurl,
                          );

                          logFirebaseEvent('Container_call_number');
                          await launchUrl(Uri(
                            scheme: 'tel',
                            path: NewCargoBookingGroup.driverSOSCall.sos(
                              (_model.callNumber?.jsonBody ?? ''),
                            )!,
                          ));

                          safeSetState(() {});
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).locationRed,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 5.0, 10.0, 5.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  FFLocalizations.of(context).getText(
                                    '5ot794op' /* SOS */,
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
                                            FlutterFlowTheme.of(context).white,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(width: 10.0)),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                actions: [],
                centerTitle: false,
                elevation: 0.0,
              ),
              body: SafeArea(
                top: true,
                child: Builder(
                  builder: (context) {
                    if (CargoGroup.cargoBookingViewConfirmCall.bookingStatus(
                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                        ) !=
                        'complete') {
                      return Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        15.0, 0.0, 15.0, 0.0),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Stack(
                                            alignment:
                                                AlignmentDirectional(1.0, 1.0),
                                            children: [
                                              Builder(
                                                builder: (context) {
                                                  if ((CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .bookingStatus(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          ) ==
                                                          'confirm') ||
                                                      (CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .bookingStatus(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          ) ==
                                                          'reached')) {
                                                    return Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: MediaQuery.sizeOf(
                                                                  context)
                                                              .height *
                                                          0.25,
                                                      child: custom_widgets
                                                          .CargoBookingRouteMap(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.25,
                                                        bookingId:
                                                            widget.bookingId,
                                                        vehicleType: CargoGroup
                                                            .cargoBookingViewConfirmCall
                                                            .vehicleTypeName(
                                                          cargoPickupCargoBookingViewConfirmResponse
                                                              .jsonBody,
                                                        ),
                                                        currentLocationParam:
                                                            currentUserLocationValue,
                                                        destinationLocationParam: functions
                                                            .conCatLatLng(
                                                                CargoGroup
                                                                    .cargoBookingViewConfirmCall
                                                                    .pickupLatitude(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                ),
                                                                CargoGroup
                                                                    .cargoBookingViewConfirmCall
                                                                    .pickupLongitude(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                )),
                                                        refreshAction:
                                                            () async {},
                                                      ),
                                                    );
                                                  } else {
                                                    return Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: MediaQuery.sizeOf(
                                                                  context)
                                                              .height *
                                                          0.25,
                                                      child: custom_widgets
                                                          .CargoPickToDestinationMap(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.25,
                                                        bookingId:
                                                            widget.bookingId,
                                                        vehicleType: CargoGroup
                                                            .cargoBookingViewConfirmCall
                                                            .vehicleTypeName(
                                                          cargoPickupCargoBookingViewConfirmResponse
                                                              .jsonBody,
                                                        ),
                                                        currentLocationParam:
                                                            currentUserLocationValue,
                                                        destinationLocationParam: functions
                                                            .conCatLatLng(
                                                                CargoGroup
                                                                    .cargoBookingViewConfirmCall
                                                                    .dropLatitude(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                ),
                                                                CargoGroup
                                                                    .cargoBookingViewConfirmCall
                                                                    .dropLongitude(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                )),
                                                        refreshAction:
                                                            () async {},
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                              Padding(
                                                padding: EdgeInsets.all(15.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    if ((CargoGroup
                                                                .cargoBookingViewConfirmCall
                                                                .bookingStatus(
                                                              cargoPickupCargoBookingViewConfirmResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'reached') ||
                                                        (CargoGroup
                                                                .cargoBookingViewConfirmCall
                                                                .bookingStatus(
                                                              cargoPickupCargoBookingViewConfirmResponse
                                                                  .jsonBody,
                                                            ) ==
                                                            'reached_drop'))
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .buttonGreen,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.0),
                                                          shape: BoxShape
                                                              .rectangle,
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .buttonGreen,
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      10.0,
                                                                      5.0,
                                                                      10.0,
                                                                      5.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              if (_model
                                                                      .endtimer ||
                                                                  _model
                                                                      .timerbool)
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'i3p7rc6h' /* + */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .poppins(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Builder(
                                                                  builder:
                                                                      (context) {
                                                                    if (CargoGroup
                                                                            .cargoBookingViewConfirmCall
                                                                            .bookingStatus(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        ) ==
                                                                        'reached') {
                                                                      return Text(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          functions
                                                                              .millisecondsToMin(_model.timertext),
                                                                          '-',
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              fontSize: 20.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      );
                                                                    } else {
                                                                      return Text(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          functions
                                                                              .millisecondsToMin(_model.timertextNew),
                                                                          '-',
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              fontSize: 20.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      );
                                                                    }
                                                                  },
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 2.0)),
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 10.0, 0.0, 10.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                if ((CargoGroup
                                                            .cargoBookingViewConfirmCall
                                                            .bookingStatus(
                                                          cargoPickupCargoBookingViewConfirmResponse
                                                              .jsonBody,
                                                        ) !=
                                                        'reached') &&
                                                    (CargoGroup
                                                            .cargoBookingViewConfirmCall
                                                            .bookingStatus(
                                                          cargoPickupCargoBookingViewConfirmResponse
                                                              .jsonBody,
                                                        ) !=
                                                        'reached_drop'))
                                                  Flexible(
                                                    child: InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        logFirebaseEvent(
                                                            'CARGO_PICKUP_Container_p0om9hwo_ON_TAP');
                                                        currentUserLocationValue =
                                                            await getCurrentUserLocation(
                                                                defaultLocation:
                                                                    LatLng(0.0,
                                                                        0.0));
                                                        logFirebaseEvent(
                                                            'Container_launch_u_r_l');
                                                        await launchURL(CargoGroup
                                                                    .cargoBookingViewConfirmCall
                                                                    .bookingStatus(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                'confirm'
                                                            ? functions
                                                                .goToMapRide(
                                                                    getJsonField(
                                                                      functions
                                                                          .getLatLngByLocation(
                                                                              currentUserLocationValue),
                                                                      r'''$.lat''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      functions
                                                                          .getLatLngByLocation(
                                                                              currentUserLocationValue),
                                                                      r'''$.lng''',
                                                                    )
                                                                        .toString(),
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .pickupLatitude(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    )!,
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .pickupLongitude(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    )!)!
                                                            : functions
                                                                .goToMapRide(
                                                                    getJsonField(
                                                                      functions
                                                                          .getLatLngByLocation(
                                                                              currentUserLocationValue),
                                                                      r'''$.lat''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      functions
                                                                          .getLatLngByLocation(
                                                                              currentUserLocationValue),
                                                                      r'''$.lng''',
                                                                    )
                                                                        .toString(),
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .dropLatitude(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    )!,
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .dropLongitude(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    )!)!);
                                                      },
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFF6DDAF7),
                                                          boxShadow: [
                                                            BoxShadow(
                                                              blurRadius: 4.0,
                                                              color: Color(
                                                                  0x33000000),
                                                              offset: Offset(
                                                                0.0,
                                                                2.0,
                                                              ),
                                                            )
                                                          ],
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          shape: BoxShape
                                                              .rectangle,
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      15.0,
                                                                      5.0,
                                                                      15.0,
                                                                      5.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              FaIcon(
                                                                FontAwesomeIcons
                                                                    .mapMarked,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryBackground,
                                                                size: 24.0,
                                                              ),
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Builder(
                                                                  builder:
                                                                      (context) {
                                                                    if (CargoGroup
                                                                            .cargoBookingViewConfirmCall
                                                                            .bookingStatus(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        ) ==
                                                                        'confirm') {
                                                                      return Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            15.0,
                                                                            5.0,
                                                                            15.0,
                                                                            5.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            '7oq0f25x' /* Pickup Map  */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                fontSize: 18.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      );
                                                                    } else {
                                                                      return Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            15.0,
                                                                            5.0,
                                                                            15.0,
                                                                            5.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'hae3a15s' /* Drop Map  */,
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                fontSize: 18.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      );
                                                                    }
                                                                  },
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 5.0)),
                                                          ),
                                                        ),
                                                      ),
                                                    ).animateOnPageLoad(
                                                        animationsMap[
                                                            'containerOnPageLoadAnimation']!),
                                                  ),
                                              ].divide(SizedBox(width: 15.0)),
                                            ),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Builder(
                                                builder: (context) {
                                                  if ((CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .bookingStatus(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          ) ==
                                                          'reached') ||
                                                      (CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .bookingStatus(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          ) ==
                                                          'confirm')) {
                                                    return Visibility(
                                                      visible: CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .bookingStatus(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          ) ==
                                                          'reached',
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    20.0,
                                                                    0.0,
                                                                    10.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'kv3fi77p' /* Upload Pictures of cargo */,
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                fontSize: 15.0,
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
                                                    );
                                                  } else {
                                                    return Visibility(
                                                      visible: CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .attachmentList(
                                                                cargoPickupCargoBookingViewConfirmResponse
                                                                    .jsonBody,
                                                              )!
                                                              .length >
                                                          0,
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    20.0,
                                                                    0.0,
                                                                    10.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'd0vpz8di' /*  Pictures of cargo */,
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                fontSize: 15.0,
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
                                                    );
                                                  }
                                                },
                                              ),
                                              if (CargoGroup
                                                      .cargoBookingViewConfirmCall
                                                      .bookingStatus(
                                                    cargoPickupCargoBookingViewConfirmResponse
                                                        .jsonBody,
                                                  ) ==
                                                  'reached')
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 5.0, 0.0, 10.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      logFirebaseEvent(
                                                          'CARGO_PICKUP_PAGE__BTN_ON_TAP');
                                                      var _shouldSetState =
                                                          false;
                                                      logFirebaseEvent(
                                                          'Button_store_media_for_upload');
                                                      final selectedMedia =
                                                          await selectMediaWithSourceBottomSheet(
                                                        context: context,
                                                        allowPhoto: true,
                                                      );
                                                      if (selectedMedia !=
                                                              null &&
                                                          selectedMedia.every((m) =>
                                                              validateFileFormat(
                                                                  m.storagePath,
                                                                  context))) {
                                                        safeSetState(() => _model
                                                                .isDataUploading_uploadData =
                                                            true);
                                                        var selectedUploadedFiles =
                                                            <FFUploadedFile>[];

                                                        try {
                                                          selectedUploadedFiles =
                                                              selectedMedia
                                                                  .map((m) =>
                                                                      FFUploadedFile(
                                                                        name: m
                                                                            .storagePath
                                                                            .split('/')
                                                                            .last,
                                                                        bytes: m
                                                                            .bytes,
                                                                        height: m
                                                                            .dimensions
                                                                            ?.height,
                                                                        width: m
                                                                            .dimensions
                                                                            ?.width,
                                                                        blurHash:
                                                                            m.blurHash,
                                                                      ))
                                                                  .toList();
                                                        } finally {
                                                          _model.isDataUploading_uploadData =
                                                              false;
                                                        }
                                                        if (selectedUploadedFiles
                                                                .length ==
                                                            selectedMedia
                                                                .length) {
                                                          safeSetState(() {
                                                            _model.uploadedLocalFile_uploadData =
                                                                selectedUploadedFiles
                                                                    .first;
                                                          });
                                                        } else {
                                                          safeSetState(() {});
                                                          return;
                                                        }
                                                      }

                                                      if ((_model
                                                                  .uploadedLocalFile_uploadData
                                                                  .bytes
                                                                  ?.isNotEmpty ??
                                                              false)) {
                                                        logFirebaseEvent(
                                                            'Button_custom_action');
                                                        _model.uploadedFilebase64 =
                                                            await actions
                                                                .uploadTobase64(
                                                          _model
                                                              .uploadedLocalFile_uploadData,
                                                        );
                                                        _shouldSetState = true;
                                                        if (_model.uploadedFilebase64 !=
                                                                null &&
                                                            _model.uploadedFilebase64 !=
                                                                '') {
                                                          logFirebaseEvent(
                                                              'Button_backend_call');
                                                          _model.attachmentPost =
                                                              await DriverAPIGroup
                                                                  .irAttachmentPostCall
                                                                  .call(
                                                            authToken:
                                                                FFAppState()
                                                                    .authtoken,
                                                            image: _model
                                                                .uploadedFilebase64,
                                                            graphurl:
                                                                FFAppConstants
                                                                    .graphqlurl,
                                                          );

                                                          _shouldSetState =
                                                              true;
                                                          if ((_model
                                                                  .attachmentPost
                                                                  ?.succeeded ??
                                                              true)) {
                                                            logFirebaseEvent(
                                                                'Button_update_page_state');
                                                            _model.addToIdList(
                                                                DriverAPIGroup
                                                                    .irAttachmentPostCall
                                                                    .attachmentId(
                                                              (_model.attachmentPost
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            )!);
                                                            _model.addToFileList(
                                                                _model
                                                                    .uploadedLocalFile_uploadData);
                                                            safeSetState(() {});
                                                            logFirebaseEvent(
                                                                'Button_clear_uploaded_data');
                                                            safeSetState(() {
                                                              _model.isDataUploading_uploadData =
                                                                  false;
                                                              _model.uploadedLocalFile_uploadData =
                                                                  FFUploadedFile(
                                                                      bytes: Uint8List
                                                                          .fromList(
                                                                              []));
                                                            });
                                                          } else {
                                                            if (_shouldSetState)
                                                              safeSetState(
                                                                  () {});
                                                            return;
                                                          }
                                                        }
                                                      }
                                                      if (_shouldSetState)
                                                        safeSetState(() {});
                                                    },
                                                    text: '',
                                                    icon: Icon(
                                                      Icons.add_rounded,
                                                      size: 28.0,
                                                    ),
                                                    options: FFButtonOptions(
                                                      width: 60.0,
                                                      height: 60.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      iconColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .white,
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .disableButtonColor,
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
                                                      elevation: 0.0,
                                                      borderSide: BorderSide(
                                                        color:
                                                            Colors.transparent,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.0),
                                                    ),
                                                  ),
                                                ),
                                              Builder(
                                                builder: (context) {
                                                  if (CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .bookingStatus(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      ) ==
                                                      'reached') {
                                                    return Builder(
                                                      builder: (context) {
                                                        final filelist = _model
                                                            .fileList
                                                            .toList();

                                                        return Wrap(
                                                          spacing: 15.0,
                                                          runSpacing: 10.0,
                                                          alignment:
                                                              WrapAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              WrapCrossAlignment
                                                                  .start,
                                                          direction:
                                                              Axis.horizontal,
                                                          runAlignment:
                                                              WrapAlignment
                                                                  .start,
                                                          verticalDirection:
                                                              VerticalDirection
                                                                  .down,
                                                          clipBehavior:
                                                              Clip.none,
                                                          children: List.generate(
                                                              filelist.length,
                                                              (filelistIndex) {
                                                            final filelistItem =
                                                                filelist[
                                                                    filelistIndex];
                                                            return Container(
                                                              width: 110.0,
                                                              height: 120.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .containerBorder,
                                                                ),
                                                              ),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .end,
                                                                    children: [
                                                                      if (CargoGroup
                                                                              .cargoBookingViewConfirmCall
                                                                              .bookingStatus(
                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                          ) ==
                                                                          'reached')
                                                                        InkWell(
                                                                          splashColor:
                                                                              Colors.transparent,
                                                                          focusColor:
                                                                              Colors.transparent,
                                                                          hoverColor:
                                                                              Colors.transparent,
                                                                          highlightColor:
                                                                              Colors.transparent,
                                                                          onTap:
                                                                              () async {
                                                                            logFirebaseEvent('CARGO_PICKUP_PAGE_Icon_0qo7vam7_ON_TAP');
                                                                            logFirebaseEvent('Icon_backend_call');
                                                                            await DriverAPIGroup.irAttachmentDeleteCall.call(
                                                                              attachId: _model.idList.elementAtOrNull(filelistIndex),
                                                                              authToken: FFAppState().authtoken,
                                                                              graphurl: FFAppConstants.graphqlurl,
                                                                            );

                                                                            logFirebaseEvent('Icon_update_page_state');
                                                                            _model.removeAtIndexFromIdList(filelistIndex);
                                                                            _model.removeAtIndexFromFileList(filelistIndex);
                                                                            safeSetState(() {});
                                                                          },
                                                                          child:
                                                                              Icon(
                                                                            Icons.close,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            size:
                                                                                24.0,
                                                                          ),
                                                                        ),
                                                                    ],
                                                                  ),
                                                                  InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      logFirebaseEvent(
                                                                          'CARGO_PICKUP_PAGE_Image_nws16etm_ON_TAP');
                                                                      logFirebaseEvent(
                                                                          'Image_expand_image');
                                                                      await Navigator
                                                                          .push(
                                                                        context,
                                                                        PageTransition(
                                                                          type:
                                                                              PageTransitionType.fade,
                                                                          child:
                                                                              FlutterFlowExpandedImageView(
                                                                            image:
                                                                                Image.memory(
                                                                              filelistItem.bytes ?? Uint8List.fromList([]),
                                                                              fit: BoxFit.contain,
                                                                            ),
                                                                            allowRotation:
                                                                                false,
                                                                            tag:
                                                                                'imageTag1',
                                                                            useHeroAnimation:
                                                                                true,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                    child: Hero(
                                                                      tag:
                                                                          'imageTag1',
                                                                      transitionOnUserGestures:
                                                                          true,
                                                                      child:
                                                                          ClipRRect(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                        child: Image
                                                                            .memory(
                                                                          filelistItem.bytes ??
                                                                              Uint8List.fromList([]),
                                                                          width:
                                                                              100.0,
                                                                          height:
                                                                              90.0,
                                                                          fit: BoxFit
                                                                              .contain,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          }),
                                                        );
                                                      },
                                                    );
                                                  } else {
                                                    return Visibility(
                                                      visible: CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .attachmentList(
                                                                cargoPickupCargoBookingViewConfirmResponse
                                                                    .jsonBody,
                                                              )!
                                                              .length >
                                                          0,
                                                      child: Builder(
                                                        builder: (context) {
                                                          final attachment = CargoGroup
                                                                  .cargoBookingViewConfirmCall
                                                                  .attachmetIdlist(
                                                                    cargoPickupCargoBookingViewConfirmResponse
                                                                        .jsonBody,
                                                                  )
                                                                  ?.toList() ??
                                                              [];

                                                          return Wrap(
                                                            spacing: 15.0,
                                                            runSpacing: 10.0,
                                                            alignment:
                                                                WrapAlignment
                                                                    .start,
                                                            crossAxisAlignment:
                                                                WrapCrossAlignment
                                                                    .start,
                                                            direction:
                                                                Axis.horizontal,
                                                            runAlignment:
                                                                WrapAlignment
                                                                    .start,
                                                            verticalDirection:
                                                                VerticalDirection
                                                                    .down,
                                                            clipBehavior:
                                                                Clip.none,
                                                            children: List.generate(
                                                                attachment
                                                                    .length,
                                                                (attachmentIndex) {
                                                              final attachmentItem =
                                                                  attachment[
                                                                      attachmentIndex];
                                                              return Container(
                                                                width: 110.0,
                                                                height: 120.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  border: Border
                                                                      .all(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .containerBorder,
                                                                  ),
                                                                ),
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        logFirebaseEvent(
                                                                            'CARGO_PICKUP_PAGE_Image_bjclivk8_ON_TAP');
                                                                        logFirebaseEvent(
                                                                            'Image_expand_image');
                                                                        await Navigator
                                                                            .push(
                                                                          context,
                                                                          PageTransition(
                                                                            type:
                                                                                PageTransitionType.fade,
                                                                            child:
                                                                                FlutterFlowExpandedImageView(
                                                                              image: Image.network(
                                                                                functions.imageConverterFAQ(attachmentItem, 'ir.attachment', FFAppConstants.weburl, 'datas')!,
                                                                                fit: BoxFit.contain,
                                                                              ),
                                                                              allowRotation: false,
                                                                              tag: functions.imageConverterFAQ(attachmentItem, 'ir.attachment', FFAppConstants.weburl, 'datas')!,
                                                                              useHeroAnimation: true,
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                      child:
                                                                          Hero(
                                                                        tag: functions.imageConverterFAQ(
                                                                            attachmentItem,
                                                                            'ir.attachment',
                                                                            FFAppConstants.weburl,
                                                                            'datas')!,
                                                                        transitionOnUserGestures:
                                                                            true,
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                          child:
                                                                              Image.network(
                                                                            functions.imageConverterFAQ(
                                                                                attachmentItem,
                                                                                'ir.attachment',
                                                                                FFAppConstants.weburl,
                                                                                'datas')!,
                                                                            width:
                                                                                100.0,
                                                                            height:
                                                                                90.0,
                                                                            fit:
                                                                                BoxFit.contain,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              );
                                                            }),
                                                          );
                                                        },
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 5.0, 0.0, 5.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      functions.isNull(CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .cargoSeq(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      )),
                                                      '-',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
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
                                              ].divide(SizedBox(width: 15.0)),
                                            ),
                                          ),
                                          Material(
                                            color: Colors.transparent,
                                            elevation: 0.0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 10.0,
                                                    color: Color(0x33000000),
                                                    offset: Offset(
                                                      0.0,
                                                      4.0,
                                                    ),
                                                    spreadRadius: 0.0,
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .containerBorder,
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(10.0),
                                                child: SingleChildScrollView(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                width: 20.0,
                                                                height: 20.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .buttonGreen,
                                                                  shape: BoxShape
                                                                      .circle,
                                                                ),
                                                                child: Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '3qw2bo9d' /* A */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.poppins(
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).white,
                                                                          fontSize:
                                                                              10.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Flexible(
                                                                child:
                                                                    Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                  ),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Container(
                                                                        width: MediaQuery.sizeOf(context).width *
                                                                            0.0,
                                                                        height:
                                                                            0.0,
                                                                        child: custom_widgets
                                                                            .LanguageChangeNew(
                                                                          width:
                                                                              MediaQuery.sizeOf(context).width * 0.0,
                                                                          height:
                                                                              0.0,
                                                                          input:
                                                                              valueOrDefault<String>(
                                                                            CargoGroup.cargoBookingViewConfirmCall.pickUpLocation(
                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                            ),
                                                                            '-',
                                                                          ),
                                                                          language:
                                                                              FFAppState().language,
                                                                          refreshAction:
                                                                              (language) async {
                                                                            logFirebaseEvent('CARGO_PICKUP_Container_ht2p9ipq_CALLBACK');
                                                                            logFirebaseEvent('LanguageChangeNew_update_page_state');
                                                                            _model.pickuplanguagenew =
                                                                                language;
                                                                            safeSetState(() {});
                                                                          },
                                                                        ),
                                                                      ),
                                                                      Builder(
                                                                        builder:
                                                                            (context) {
                                                                          if (FFAppState().language ==
                                                                              'tamil') {
                                                                            return Text(
                                                                              valueOrDefault<String>(
                                                                                _model.pickuplanguagenew,
                                                                                '-',
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.poppins(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            );
                                                                          } else {
                                                                            return Text(
                                                                              valueOrDefault<String>(
                                                                                CargoGroup.cargoBookingViewConfirmCall.pickUpLocation(
                                                                                  cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                ),
                                                                                '-',
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.poppins(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            );
                                                                          }
                                                                        },
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 5.0)),
                                                          ),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                width: 20.0,
                                                                height: 20.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .locationRed,
                                                                  shape: BoxShape
                                                                      .circle,
                                                                ),
                                                                child: Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '3p5rg022' /* B */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.poppins(
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).white,
                                                                          fontSize:
                                                                              10.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Flexible(
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Container(
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          0.0,
                                                                      height:
                                                                          0.0,
                                                                      child: custom_widgets
                                                                          .LanguageChangeNew(
                                                                        width: MediaQuery.sizeOf(context).width *
                                                                            0.0,
                                                                        height:
                                                                            0.0,
                                                                        input: valueOrDefault<
                                                                            String>(
                                                                          CargoGroup
                                                                              .cargoBookingViewConfirmCall
                                                                              .dropLocation(
                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                          ),
                                                                          '-',
                                                                        ),
                                                                        language:
                                                                            FFAppState().language,
                                                                        refreshAction:
                                                                            (language) async {
                                                                          logFirebaseEvent(
                                                                              'CARGO_PICKUP_Container_ujdaqad7_CALLBACK');
                                                                          logFirebaseEvent(
                                                                              'LanguageChangeNew_update_page_state');
                                                                          _model.droplanguagenew =
                                                                              language;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                      ),
                                                                    ),
                                                                    Builder(
                                                                      builder:
                                                                          (context) {
                                                                        if (FFAppState().language ==
                                                                            'tamil') {
                                                                          return Text(
                                                                            valueOrDefault<String>(
                                                                              _model.droplanguagenew,
                                                                              '-',
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          );
                                                                        } else {
                                                                          return Text(
                                                                            valueOrDefault<String>(
                                                                              CargoGroup.cargoBookingViewConfirmCall.dropLocation(
                                                                                cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                              ),
                                                                              '-',
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          );
                                                                        }
                                                                      },
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 5.0)),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 11.0)),
                                                      ),
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Container(
                                                            width: 0.0,
                                                            height: 0.0,
                                                            child: custom_widgets
                                                                .Cargopaymentwidget(
                                                              width: 0.0,
                                                              height: 0.0,
                                                              bookingId: widget
                                                                  .bookingId,
                                                              refreshAction:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    'CARGO_PICKUP_Container_259k6sl2_CALLBACK');
                                                                logFirebaseEvent(
                                                                    'Cargopaymentwidget_refresh_database_requ');
                                                                safeSetState(
                                                                    () {
                                                                  _model
                                                                      .clearCargoBookingViewConfirmCache();
                                                                  _model.apiRequestCompleted =
                                                                      false;
                                                                });
                                                                await _model
                                                                    .waitForApiRequestCompleted();
                                                              },
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 0.0,
                                                            height: 0.0,
                                                            child: custom_widgets
                                                                .CargoCancelListner(
                                                              width: 0.0,
                                                              height: 0.0,
                                                              bookingId: widget
                                                                  .bookingId,
                                                              refreshAction:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    'CARGO_PICKUP_Container_srqsln41_CALLBACK');
                                                                logFirebaseEvent(
                                                                    'CargoCancelListner_navigate_back');
                                                                context
                                                                    .safePop();
                                                                logFirebaseEvent(
                                                                    'CargoCancelListner_custom_action');
                                                                await actions
                                                                    .showToastMessage(
                                                                  context,
                                                                  FFAppState().language ==
                                                                          'tamil'
                                                                      ? 'வாடிக்கையாளரால் இந்த கோரிக்கை ரத்து செய்யப்பட்டது'
                                                                      : 'Cargo Request Cancelled By Customer',
                                                                  'success',
                                                                  5,
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                        ),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                            ),
                                                          ),
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            color: Color(
                                                                0x00000000),
                                                            child:
                                                                ExpandableNotifier(
                                                              controller: _model
                                                                  .expandableExpandableController,
                                                              child:
                                                                  ExpandablePanel(
                                                                header: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          5.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '4jzemrhe' /* Fare Details */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .displaySmall
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                              ),
                                                                              color: Colors.black,
                                                                              fontSize: 22.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                collapsed:
                                                                    Container(),
                                                                expanded:
                                                                    Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Container(
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          1.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        borderRadius:
                                                                            BorderRadius.circular(15.0),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            EdgeInsets.all(15.0),
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: [
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 15.0),
                                                                              child: Row(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                children: [
                                                                                  Container(
                                                                                    width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                    decoration: BoxDecoration(),
                                                                                    child: Text(
                                                                                      FFLocalizations.of(context).getText(
                                                                                        'ixxuh3ja' /* Total Earnings */,
                                                                                      ),
                                                                                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                                            font: GoogleFonts.poppins(
                                                                                              fontWeight: FontWeight.w600,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                            ),
                                                                                            fontSize: 16.0,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                                          ),
                                                                                    ),
                                                                                  ),
                                                                                  Container(
                                                                                    width: 15.0,
                                                                                    decoration: BoxDecoration(),
                                                                                    child: Text(
                                                                                      FFLocalizations.of(context).getText(
                                                                                        'rlk1s6pg' /* : */,
                                                                                      ),
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            font: GoogleFonts.poppins(
                                                                                              fontWeight: FontWeight.w500,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                            fontSize: 15.0,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FontWeight.w500,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                    ),
                                                                                  ),
                                                                                  Text(
                                                                                    valueOrDefault<String>(
                                                                                      functions.amountSymbol(
                                                                                          valueOrDefault<String>(
                                                                                            functions
                                                                                                .cargoTripFateCalculate(
                                                                                                    (valueOrDefault<int>(
                                                                                                                  CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                          ) !=
                                                                                                                          null
                                                                                                                      ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        )
                                                                                                                      : 0,
                                                                                                                  0,
                                                                                                                ) +
                                                                                                                valueOrDefault<int>(
                                                                                                                  CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                          ) !=
                                                                                                                          null
                                                                                                                      ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        )
                                                                                                                      : 0,
                                                                                                                  0,
                                                                                                                )) >
                                                                                                            0
                                                                                                        ? functions.subractValues(
                                                                                                            CargoGroup.cargoBookingViewConfirmCall.cargoPrice(
                                                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                            ),
                                                                                                            valueOrDefault<int>(
                                                                                                                  CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                          ) !=
                                                                                                                          null
                                                                                                                      ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        )
                                                                                                                      : 0,
                                                                                                                  0,
                                                                                                                ) +
                                                                                                                valueOrDefault<int>(
                                                                                                                  CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                          ) !=
                                                                                                                          null
                                                                                                                      ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        )
                                                                                                                      : 0,
                                                                                                                  0,
                                                                                                                ))
                                                                                                        : CargoGroup.cargoBookingViewConfirmCall.cargoPrice(
                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                          ),
                                                                                                    valueOrDefault<int>(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall.waitingCharge(
                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                      ),
                                                                                                      0,
                                                                                                    ),
                                                                                                    valueOrDefault<int>(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall.donation(
                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                      ),
                                                                                                      0,
                                                                                                    ),
                                                                                                    valueOrDefault<int>(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                      ),
                                                                                                      0,
                                                                                                    ),
                                                                                                    valueOrDefault<int>(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                      ),
                                                                                                      0,
                                                                                                    ),
                                                                                                    0,
                                                                                                    valueOrDefault<int>(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                      ),
                                                                                                      0,
                                                                                                    ))
                                                                                                ?.toString(),
                                                                                            '0',
                                                                                          ),
                                                                                          FFAppState().amountsymbol),
                                                                                      '0',
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.roboto(
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          fontSize: 20.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ].divide(SizedBox(width: 5.0)),
                                                                              ),
                                                                            ),
                                                                            Column(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                                  children: [
                                                                                    Container(
                                                                                      width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                      decoration: BoxDecoration(
                                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                      ),
                                                                                      child: Text(
                                                                                        FFLocalizations.of(context).getText(
                                                                                          'vwft86m1' /* Trip Fare */,
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                              font: GoogleFonts.poppins(
                                                                                                fontWeight: FontWeight.normal,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                              fontSize: 15.0,
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FontWeight.normal,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                    ),
                                                                                    Container(
                                                                                      width: 15.0,
                                                                                      decoration: BoxDecoration(
                                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                      ),
                                                                                      child: Text(
                                                                                        FFLocalizations.of(context).getText(
                                                                                          '3a47w3vh' /* : */,
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                              font: GoogleFonts.poppins(
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                              fontSize: 15.0,
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FontWeight.w500,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                    ),
                                                                                    Container(
                                                                                      decoration: BoxDecoration(
                                                                                        color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                      ),
                                                                                      child: Text(
                                                                                        valueOrDefault<String>(
                                                                                          functions.amountSymbol(
                                                                                              ((valueOrDefault<int>(
                                                                                                                CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        ) !=
                                                                                                                        null
                                                                                                                    ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      )
                                                                                                                    : 0,
                                                                                                                0,
                                                                                                              ) +
                                                                                                              valueOrDefault<int>(
                                                                                                                CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        ) !=
                                                                                                                        null
                                                                                                                    ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      )
                                                                                                                    : 0,
                                                                                                                0,
                                                                                                              )) >
                                                                                                          0
                                                                                                      ? functions.subractValues(
                                                                                                          CargoGroup.cargoBookingViewConfirmCall.cargoPrice(
                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                          ),
                                                                                                          valueOrDefault<int>(
                                                                                                                CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        ) !=
                                                                                                                        null
                                                                                                                    ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      )
                                                                                                                    : 0,
                                                                                                                0,
                                                                                                              ) +
                                                                                                              valueOrDefault<int>(
                                                                                                                CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                        ) !=
                                                                                                                        null
                                                                                                                    ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      )
                                                                                                                    : 0,
                                                                                                                0,
                                                                                                              ))
                                                                                                      : CargoGroup.cargoBookingViewConfirmCall.cargoPrice(
                                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                        ))
                                                                                                  ?.toString(),
                                                                                              FFAppState().amountsymbol),
                                                                                          '-',
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                              font: GoogleFonts.roboto(
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                              fontSize: 15.0,
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FontWeight.w500,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                    ),
                                                                                  ].divide(SizedBox(width: 5.0)),
                                                                                ),
                                                                                if ((CargoGroup.cargoBookingViewConfirmCall.waitingCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null) &&
                                                                                    (CargoGroup.cargoBookingViewConfirmCall.waitingCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        )! >
                                                                                        0))
                                                                                  Row(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Container(
                                                                                        width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            'd6kzzre2' /* Waiting Charge */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.normal,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.normal,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        width: 15.0,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            'jm3dodgj' /* : */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          valueOrDefault<String>(
                                                                                            functions.amountSymbol(
                                                                                                CargoGroup.cargoBookingViewConfirmCall
                                                                                                    .waitingCharge(
                                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                    )
                                                                                                    ?.toString(),
                                                                                                FFAppState().amountsymbol),
                                                                                            '-',
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.roboto(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                    ].divide(SizedBox(width: 5.0)),
                                                                                  ),
                                                                                if ((CargoGroup.cargoBookingViewConfirmCall.donation(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null) &&
                                                                                    (CargoGroup.cargoBookingViewConfirmCall.donation(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        )! >
                                                                                        0))
                                                                                  Row(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Container(
                                                                                        width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            '9n0k691w' /* Donate */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.normal,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.normal,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        width: 15.0,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            'go9u35hy' /* : */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          valueOrDefault<String>(
                                                                                            functions.amountSymbol(
                                                                                                CargoGroup.cargoBookingViewConfirmCall
                                                                                                    .donation(
                                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                    )
                                                                                                    ?.toString(),
                                                                                                FFAppState().amountsymbol),
                                                                                            '-',
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.roboto(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                    ].divide(SizedBox(width: 5.0)),
                                                                                  ),
                                                                                if ((CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null) &&
                                                                                    (CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        )! >
                                                                                        0))
                                                                                  Row(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Container(
                                                                                        width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            '8zk9r388' /* Additional Charge */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.normal,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.normal,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        width: 15.0,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            '21sbhbli' /* : */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          valueOrDefault<String>(
                                                                                            functions.amountSymbol(
                                                                                                CargoGroup.cargoBookingViewConfirmCall
                                                                                                    .surgeCharge(
                                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                    )
                                                                                                    ?.toString(),
                                                                                                FFAppState().amountsymbol),
                                                                                            '-',
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.roboto(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                    ].divide(SizedBox(width: 5.0)),
                                                                                  ),
                                                                                if ((CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null) &&
                                                                                    (CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        )! >
                                                                                        0))
                                                                                  Row(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Container(
                                                                                        width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            '0b1ai0x0' /* Night Time Charge */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.normal,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.normal,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        width: 15.0,
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          FFLocalizations.of(context).getText(
                                                                                            'wfo48k8o' /* : */,
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.poppins(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        decoration: BoxDecoration(
                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                        ),
                                                                                        child: Text(
                                                                                          valueOrDefault<String>(
                                                                                            functions.amountSymbol(
                                                                                                CargoGroup.cargoBookingViewConfirmCall
                                                                                                    .nightCharge(
                                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                    )
                                                                                                    ?.toString(),
                                                                                                FFAppState().amountsymbol),
                                                                                            '-',
                                                                                          ),
                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                font: GoogleFonts.roboto(
                                                                                                  fontWeight: FontWeight.w500,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                                fontSize: 15.0,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                    ].divide(SizedBox(width: 5.0)),
                                                                                  ),
                                                                                StyledDivider(
                                                                                  height: 0.0,
                                                                                  thickness: 1.0,
                                                                                  color: FlutterFlowTheme.of(context).secondaryText,
                                                                                  lineStyle: DividerLineStyle.dashed,
                                                                                ),
                                                                                if (((CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                            ) !=
                                                                                            null) &&
                                                                                        (CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                            )! >
                                                                                            0)) ||
                                                                                    ((CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                            ) !=
                                                                                            null) &&
                                                                                        (CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                            )! >
                                                                                            0)))
                                                                                  Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Row(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        children: [
                                                                                          Container(
                                                                                            width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                            decoration: BoxDecoration(),
                                                                                            child: Text(
                                                                                              FFLocalizations.of(context).getText(
                                                                                                'gyfe8qbx' /* Wallet Credit */,
                                                                                              ),
                                                                                              style: FlutterFlowTheme.of(context).displaySmall.override(
                                                                                                    font: GoogleFonts.poppins(
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                                    ),
                                                                                                    color: Colors.black,
                                                                                                    fontSize: 18.0,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).displaySmall.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                          Container(
                                                                                            width: 15.0,
                                                                                            decoration: BoxDecoration(),
                                                                                            child: Text(
                                                                                              FFLocalizations.of(context).getText(
                                                                                                'l0z1839m' /* : */,
                                                                                              ),
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.poppins(
                                                                                                      fontWeight: FontWeight.w500,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    fontSize: 15.0,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.w500,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                          Text(
                                                                                            valueOrDefault<String>(
                                                                                              functions.amountSymbol(
                                                                                                  valueOrDefault<String>(
                                                                                                    (valueOrDefault<int>(
                                                                                                              CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      ) !=
                                                                                                                      null
                                                                                                                  ? valueOrDefault<int>(
                                                                                                                      CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      ),
                                                                                                                      0,
                                                                                                                    )
                                                                                                                  : 0,
                                                                                                              0,
                                                                                                            ) +
                                                                                                            valueOrDefault<int>(
                                                                                                              CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      ) !=
                                                                                                                      null
                                                                                                                  ? valueOrDefault<int>(
                                                                                                                      CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                                      ),
                                                                                                                      0,
                                                                                                                    )
                                                                                                                  : 0,
                                                                                                              0,
                                                                                                            ))
                                                                                                        .toString(),
                                                                                                    '0',
                                                                                                  ),
                                                                                                  FFAppState().amountsymbol),
                                                                                              '-',
                                                                                            ),
                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                  font: GoogleFonts.roboto(
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                                  fontSize: 18.0,
                                                                                                  letterSpacing: 0.0,
                                                                                                  fontWeight: FontWeight.w600,
                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                ),
                                                                                          ),
                                                                                        ].divide(SizedBox(width: 5.0)),
                                                                                      ),
                                                                                      if ((CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                                cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                              ) !=
                                                                                              null) &&
                                                                                          (CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                                cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                              )! >
                                                                                              0))
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          children: [
                                                                                            Container(
                                                                                              width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                              decoration: BoxDecoration(
                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              ),
                                                                                              child: Text(
                                                                                                FFLocalizations.of(context).getText(
                                                                                                  'my64a4rf' /* Coupon */,
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.normal,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 15.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.normal,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                            Container(
                                                                                              width: 15.0,
                                                                                              decoration: BoxDecoration(
                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              ),
                                                                                              child: Text(
                                                                                                FFLocalizations.of(context).getText(
                                                                                                  'jscxx03l' /* : */,
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.w500,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 15.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w500,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                            Container(
                                                                                              decoration: BoxDecoration(
                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              ),
                                                                                              child: Text(
                                                                                                valueOrDefault<String>(
                                                                                                  functions.amountSymbol(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall
                                                                                                          .couponprice(
                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                          )
                                                                                                          ?.toString(),
                                                                                                      FFAppState().amountsymbol),
                                                                                                  '-',
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.roboto(
                                                                                                        fontWeight: FontWeight.w500,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 15.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w500,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                          ].divide(SizedBox(width: 5.0)),
                                                                                        ),
                                                                                      if ((CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                                cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                              ) !=
                                                                                              null) &&
                                                                                          (CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                                cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                              )! >
                                                                                              0))
                                                                                        Row(
                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                          children: [
                                                                                            Container(
                                                                                              width: MediaQuery.sizeOf(context).width * 0.5,
                                                                                              decoration: BoxDecoration(
                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              ),
                                                                                              child: Text(
                                                                                                FFLocalizations.of(context).getText(
                                                                                                  '2kgelv1x' /* Semja incentive */,
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.normal,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 15.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.normal,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                            Container(
                                                                                              width: 15.0,
                                                                                              decoration: BoxDecoration(
                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              ),
                                                                                              child: Text(
                                                                                                FFLocalizations.of(context).getText(
                                                                                                  'v7xb9eva' /* : */,
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.w500,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 15.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w500,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                            Container(
                                                                                              decoration: BoxDecoration(
                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              ),
                                                                                              child: Text(
                                                                                                valueOrDefault<String>(
                                                                                                  functions.amountSymbol(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall
                                                                                                          .dryRun(
                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                          )
                                                                                                          ?.toString(),
                                                                                                      FFAppState().amountsymbol),
                                                                                                  '-',
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.roboto(
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 16.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                          ].divide(SizedBox(width: 5.0)),
                                                                                        ),
                                                                                    ].divide(SizedBox(height: 15.0)),
                                                                                  ),
                                                                                Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  children: [
                                                                                    Expanded(
                                                                                      child: Column(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        children: [
                                                                                          Container(
                                                                                            decoration: BoxDecoration(
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                            ),
                                                                                            child: Text(
                                                                                              FFLocalizations.of(context).getText(
                                                                                                'uy0j1wsu' /* Cash to Collect */,
                                                                                              ),
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.poppins(
                                                                                                      fontWeight: FontWeight.normal,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    fontSize: 22.0,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.normal,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                          Padding(
                                                                                            padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 0.0),
                                                                                            child: Container(
                                                                                              decoration: BoxDecoration(
                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              ),
                                                                                              child: Text(
                                                                                                valueOrDefault<String>(
                                                                                                  functions.amountSymbol(
                                                                                                      CargoGroup.cargoBookingViewConfirmCall
                                                                                                          .price(
                                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                                          )
                                                                                                          ?.toString(),
                                                                                                      FFAppState().amountsymbol),
                                                                                                  '-',
                                                                                                ),
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.roboto(
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 28.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                  ].divide(SizedBox(width: 5.0)),
                                                                                ),
                                                                              ].divide(SizedBox(height: 15.0)),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                theme:
                                                                    ExpandableThemeData(
                                                                  tapHeaderToExpand:
                                                                      true,
                                                                  tapBodyToExpand:
                                                                      false,
                                                                  tapBodyToCollapse:
                                                                      false,
                                                                  headerAlignment:
                                                                      ExpandablePanelHeaderAlignment
                                                                          .center,
                                                                  hasIcon: true,
                                                                  expandIcon: Icons
                                                                      .arrow_forward_ios,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 18.0)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ]
                                            .addToStart(SizedBox(height: 15.0))
                                            .addToEnd(SizedBox(height: 15.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            elevation: 0.0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(0.0),
                                bottomRight: Radius.circular(0.0),
                                topLeft: Radius.circular(20.0),
                                topRight: Radius.circular(20.0),
                              ),
                            ),
                            child: Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(0.0),
                                  bottomRight: Radius.circular(0.0),
                                  topLeft: Radius.circular(20.0),
                                  topRight: Radius.circular(20.0),
                                ),
                              ),
                              child: Builder(
                                builder: (context) {
                                  if (((CargoGroup.cargoBookingViewConfirmCall
                                                  .bookingStatus(
                                                cargoPickupCargoBookingViewConfirmResponse
                                                    .jsonBody,
                                              ) !=
                                              'complete') &&
                                          (CargoGroup
                                                  .cargoBookingViewConfirmCall
                                                  .beforeDestReasonStatus(
                                                cargoPickupCargoBookingViewConfirmResponse
                                                    .jsonBody,
                                              ) !=
                                              'yes')) ||
                                      ((CargoGroup.cargoBookingViewConfirmCall
                                                  .bookingStatus(
                                                cargoPickupCargoBookingViewConfirmResponse
                                                    .jsonBody,
                                              ) ==
                                              'reached_drop') &&
                                          (CargoGroup
                                                  .cargoBookingViewConfirmCall
                                                  .beforeDestReasonStatus(
                                                cargoPickupCargoBookingViewConfirmResponse
                                                    .jsonBody,
                                              ) !=
                                              'yes'))) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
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
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .containerBorder,
                                              width: 0.5,
                                            ),
                                          ),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    15.0, 0.0, 15.0, 0.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '5u5wz3ak' /* Contact Details */,
                                                          ),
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
                                                                    .primaryText,
                                                                fontSize: 18.0,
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
                                                        Flexible(
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .end,
                                                            children: [
                                                              Flexible(
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        logFirebaseEvent(
                                                                            'CARGO_PICKUP_Container_g8pmxpjb_ON_TAP');
                                                                        logFirebaseEvent(
                                                                            'Container_backend_call');
                                                                        _model.getChannelIdResult1 = await DriverAPIGroup
                                                                            .cargoGetChatChannelCall
                                                                            .call(
                                                                          cargoBookingId:
                                                                              widget.bookingId,
                                                                          authToken:
                                                                              FFAppState().authtoken,
                                                                          graphurl:
                                                                              FFAppConstants.graphqlurl,
                                                                        );

                                                                        logFirebaseEvent(
                                                                            'Container_update_app_state');
                                                                        FFAppState().bookingConversationSubscription =
                                                                            [];
                                                                        FFAppState()
                                                                            .update(() {});
                                                                        logFirebaseEvent(
                                                                            'Container_bottom_sheet');
                                                                        await showModalBottomSheet(
                                                                          isScrollControlled:
                                                                              true,
                                                                          backgroundColor:
                                                                              Colors.transparent,
                                                                          enableDrag:
                                                                              false,
                                                                          useSafeArea:
                                                                              true,
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (context) {
                                                                            return WebViewAware(
                                                                              child: GestureDetector(
                                                                                onTap: () {
                                                                                  FocusScope.of(context).unfocus();
                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                },
                                                                                child: Padding(
                                                                                  padding: MediaQuery.viewInsetsOf(context),
                                                                                  child: ChatComponentCargoWidget(
                                                                                    bookingId: widget.bookingId!,
                                                                                    mainChannel: DriverAPIGroup.cargoGetChatChannelCall.channelId(
                                                                                      (_model.getChannelIdResult1?.jsonBody ?? ''),
                                                                                    )!,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        ).then((value) =>
                                                                            safeSetState(() {}));

                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        width:
                                                                            38.0,
                                                                        height:
                                                                            38.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryBackground,
                                                                          shape:
                                                                              BoxShape.circle,
                                                                          border:
                                                                              Border.all(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).locationGreen,
                                                                            width:
                                                                                2.0,
                                                                          ),
                                                                        ),
                                                                        child:
                                                                            Padding(
                                                                          padding:
                                                                              EdgeInsets.all(8.0),
                                                                          child:
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.center,
                                                                            children:
                                                                                [
                                                                              Icon(
                                                                                Icons.sms_rounded,
                                                                                color: FlutterFlowTheme.of(context).locationGreen,
                                                                                size: 20.0,
                                                                              ),
                                                                            ].divide(SizedBox(width: 10.0)),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          10.0)),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 15.0)),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Flexible(
                                                          child: Builder(
                                                            builder: (context) {
                                                              if ((CargoGroup
                                                                          .cargoBookingViewConfirmCall
                                                                          .bookingStatus(
                                                                        cargoPickupCargoBookingViewConfirmResponse
                                                                            .jsonBody,
                                                                      ) ==
                                                                      'confirm') ||
                                                                  (CargoGroup
                                                                          .cargoBookingViewConfirmCall
                                                                          .bookingStatus(
                                                                        cargoPickupCargoBookingViewConfirmResponse
                                                                            .jsonBody,
                                                                      ) ==
                                                                      'reached')) {
                                                                return InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    logFirebaseEvent(
                                                                        'CARGO_PICKUP_Container_d7p1atsf_ON_TAP');
                                                                    logFirebaseEvent(
                                                                        'Container_call_number');
                                                                    await launchUrl(
                                                                        Uri(
                                                                      scheme:
                                                                          'tel',
                                                                      path: valueOrDefault<
                                                                          String>(
                                                                        CargoGroup
                                                                            .cargoBookingViewConfirmCall
                                                                            .pickMobilenumber(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        ),
                                                                        '-',
                                                                      ),
                                                                    ));
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        0.5,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .buttonGreen,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          10.0,
                                                                          8.0,
                                                                          10.0,
                                                                          8.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.center,
                                                                        children:
                                                                            [
                                                                          Icon(
                                                                            Icons.phone_rounded,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            size:
                                                                                20.0,
                                                                          ),
                                                                          Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'hrcth25l' /* Pickup Contact */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                  fontSize: 15.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 5.0)),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              } else {
                                                                return InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    logFirebaseEvent(
                                                                        'CARGO_PICKUP_Container_itqlf963_ON_TAP');
                                                                    logFirebaseEvent(
                                                                        'Container_call_number');
                                                                    await launchUrl(
                                                                        Uri(
                                                                      scheme:
                                                                          'tel',
                                                                      path: valueOrDefault<
                                                                          String>(
                                                                        CargoGroup
                                                                            .cargoBookingViewConfirmCall
                                                                            .receiverPhoneNumber(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        ),
                                                                        '-',
                                                                      ),
                                                                    ));
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .buttonGreen,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          10.0,
                                                                          8.0,
                                                                          10.0,
                                                                          8.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.center,
                                                                        children:
                                                                            [
                                                                          Icon(
                                                                            Icons.phone_rounded,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            size:
                                                                                20.0,
                                                                          ),
                                                                          Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'rudpvy3f' /* Drop Contact */,
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 10.0)),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }
                                                            },
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              logFirebaseEvent(
                                                                  'CARGO_PICKUP_Container_d8386h61_ON_TAP');
                                                              logFirebaseEvent(
                                                                  'Container_backend_call');
                                                              _model.phoneNumberGetCopy1 =
                                                                  await DriverAPIGroup
                                                                      .phoneNumberGetCall
                                                                      .call(
                                                                authToken:
                                                                    FFAppState()
                                                                        .authtoken,
                                                                bookingId: widget
                                                                    .bookingId,
                                                                bookingType:
                                                                    'cargo',
                                                                graphurl:
                                                                    FFAppConstants
                                                                        .graphqlurl,
                                                              );

                                                              if ((_model
                                                                      .phoneNumberGetCopy1
                                                                      ?.succeeded ??
                                                                  true)) {
                                                                logFirebaseEvent(
                                                                    'Container_call_number');
                                                                await launchUrl(
                                                                    Uri(
                                                                  scheme: 'tel',
                                                                  path: DriverAPIGroup
                                                                      .phoneNumberGetCall
                                                                      .phoneNumber(
                                                                    (_model.phoneNumberGetCopy1
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )!,
                                                                ));
                                                              } else {
                                                                logFirebaseEvent(
                                                                    'Container_custom_action');
                                                                await actions
                                                                    .showToastMessage(
                                                                  context,
                                                                  FFAppState().language ==
                                                                          'tamil'
                                                                      ? 'அழைப்பு கிடைக்கவில்லை'
                                                                      : 'Call Not Available',
                                                                  'success',
                                                                  2,
                                                                );
                                                              }

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .buttonGreen,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        8.0,
                                                                        10.0,
                                                                        8.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .phone_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                    AutoSizeText(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '14kpxyb2' /* Booking Contact */,
                                                                      ),
                                                                      minFontSize:
                                                                          15.0,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            fontSize:
                                                                                15.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          10.0)),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 15.0)),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 10.0)),
                                                ),
                                                Builder(
                                                  builder: (context) {
                                                    if (CargoGroup
                                                            .cargoBookingViewConfirmCall
                                                            .bookingStatus(
                                                          cargoPickupCargoBookingViewConfirmResponse
                                                              .jsonBody,
                                                        ) ==
                                                        'confirm') {
                                                      return Builder(
                                                        builder: (context) =>
                                                            FFButtonWidget(
                                                          onPressed: () async {
                                                            logFirebaseEvent(
                                                                'CARGO_PICKUP_REACHED_PICKUP_BTN_ON_TAP');
                                                            currentUserLocationValue =
                                                                await getCurrentUserLocation(
                                                                    defaultLocation:
                                                                        LatLng(
                                                                            0.0,
                                                                            0.0));
                                                            if (CargoGroup
                                                                    .cargoBookingViewConfirmCall
                                                                    .prePickUp(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                'accept') {
                                                              logFirebaseEvent(
                                                                  'Button_alert_dialog');
                                                              await showDialog(
                                                                barrierDismissible:
                                                                    false,
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (dialogContext) {
                                                                  return Dialog(
                                                                    elevation:
                                                                        0,
                                                                    insetPadding:
                                                                        EdgeInsets
                                                                            .zero,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0)
                                                                        .resolve(
                                                                            Directionality.of(context)),
                                                                    child:
                                                                        WebViewAware(
                                                                      child:
                                                                          GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          FocusScope.of(dialogContext)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            CargoConfirmTripArrivedWidget(
                                                                          bookingId:
                                                                              widget.bookingId!,
                                                                          refreshAction:
                                                                              () async {
                                                                            logFirebaseEvent('_refresh_database_request');
                                                                            safeSetState(() {
                                                                              _model.clearCargoBookingViewConfirmCache();
                                                                              _model.apiRequestCompleted = false;
                                                                            });
                                                                            await _model.waitForApiRequestCompleted();
                                                                          },
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              );

                                                              logFirebaseEvent(
                                                                  'Button_backend_call');
                                                              _model.cargoBookViewnew =
                                                                  await CargoGroup
                                                                      .cargoBookingViewConfirmCall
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
                                                                  'Button_backend_call');
                                                              _model.waitingtime =
                                                                  await CargoGroup
                                                                      .findVehicleWaitingTimeCall
                                                                      .call(
                                                                vehicleTypeId:
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .vehicleTypeId(
                                                                  (_model.cargoBookViewnew
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                ),
                                                                graphurl:
                                                                    FFAppConstants
                                                                        .graphqlurl,
                                                                authToken:
                                                                    FFAppState()
                                                                        .authtoken,
                                                              );

                                                              logFirebaseEvent(
                                                                  'Button_update_page_state');
                                                              _model.timertext = functions
                                                                  .difference(
                                                                      functions.minToMilli(CargoGroup
                                                                          .findVehicleWaitingTimeCall
                                                                          .min(
                                                                        (_model.waitingtime?.jsonBody ??
                                                                            ''),
                                                                      )),
                                                                      functions.twoDateTimeInterval(
                                                                          functions.addFiveyearsReverceTimer(CargoGroup.cargoBookingViewConfirmCall.reachtime(
                                                                            (_model.cargoBookViewnew?.jsonBody ??
                                                                                ''),
                                                                          )),
                                                                          getCurrentTimestamp.toString()))!;
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'Button_start_periodic_action');
                                                              _model.starttimernew =
                                                                  InstantTimer
                                                                      .periodic(
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        1000),
                                                                callback:
                                                                    (timer) async {
                                                                  if (_model
                                                                      .timerbool) {
                                                                    logFirebaseEvent(
                                                                        'Button_update_page_state');
                                                                    _model.timertext =
                                                                        _model.timertext +
                                                                            1000;
                                                                    safeSetState(
                                                                        () {});
                                                                  } else {
                                                                    logFirebaseEvent(
                                                                        'Button_update_page_state');
                                                                    _model.timertext =
                                                                        _model.timertext +
                                                                            -1000;
                                                                    safeSetState(
                                                                        () {});
                                                                    if (_model
                                                                            .timertext <=
                                                                        0) {
                                                                      logFirebaseEvent(
                                                                          'Button_update_page_state');
                                                                      _model.timerbool =
                                                                          true;
                                                                      _model.timertext =
                                                                          functions
                                                                              .minusToPlus(_model.timertext)!;
                                                                      safeSetState(
                                                                          () {});
                                                                    }
                                                                  }
                                                                },
                                                                startImmediately:
                                                                    true,
                                                              );
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'Button_backend_call');
                                                              _model.checkPickReach =
                                                                  await CargoGroup
                                                                      .cargoPickUpReachedCheckCall
                                                                      .call(
                                                                authToken:
                                                                    FFAppState()
                                                                        .authtoken,
                                                                pickLatutide:
                                                                    getJsonField(
                                                                  functions
                                                                      .getLatLngByLocation(
                                                                          currentUserLocationValue),
                                                                  r'''$.lat''',
                                                                ),
                                                                pickLongitude:
                                                                    getJsonField(
                                                                  functions
                                                                      .getLatLngByLocation(
                                                                          currentUserLocationValue),
                                                                  r'''$.lng''',
                                                                ),
                                                                dropLatitude: functions
                                                                    .convertstringtoDouble(CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .pickupLatitude(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                )),
                                                                dropLongitude: functions
                                                                    .convertstringtoDouble(CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .pickupLongitude(
                                                                  cargoPickupCargoBookingViewConfirmResponse
                                                                      .jsonBody,
                                                                )),
                                                                graphurl:
                                                                    FFAppConstants
                                                                        .graphqlurl,
                                                              );

                                                              if (CargoGroup
                                                                      .cargoPickUpReachedCheckCall
                                                                      .status(
                                                                    (_model.checkPickReach
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ) ==
                                                                  'Success') {
                                                                logFirebaseEvent(
                                                                    'Button_alert_dialog');
                                                                await showDialog(
                                                                  barrierDismissible:
                                                                      false,
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (dialogContext) {
                                                                    return Dialog(
                                                                      elevation:
                                                                          0,
                                                                      insetPadding:
                                                                          EdgeInsets
                                                                              .zero,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .transparent,
                                                                      alignment: AlignmentDirectional(
                                                                              0.0,
                                                                              0.0)
                                                                          .resolve(
                                                                              Directionality.of(context)),
                                                                      child:
                                                                          WebViewAware(
                                                                        child:
                                                                            GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(dialogContext).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              CargoConfirmTripArrivedWidget(
                                                                            bookingId:
                                                                                widget.bookingId!,
                                                                            refreshAction:
                                                                                () async {
                                                                              logFirebaseEvent('_refresh_database_request');
                                                                              safeSetState(() {
                                                                                _model.clearCargoBookingViewConfirmCache();
                                                                                _model.apiRequestCompleted = false;
                                                                              });
                                                                              await _model.waitForApiRequestCompleted();
                                                                            },
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    );
                                                                  },
                                                                );

                                                                logFirebaseEvent(
                                                                    'Button_backend_call');
                                                                _model.cargoBookViewpre =
                                                                    await CargoGroup
                                                                        .cargoBookingViewConfirmCall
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
                                                                    'Button_backend_call');
                                                                _model.waitingtimepre =
                                                                    await CargoGroup
                                                                        .findVehicleWaitingTimeCall
                                                                        .call(
                                                                  vehicleTypeId:
                                                                      CargoGroup
                                                                          .cargoBookingViewConfirmCall
                                                                          .vehicleTypeId(
                                                                    (_model.cargoBookViewpre
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ),
                                                                  graphurl:
                                                                      FFAppConstants
                                                                          .graphqlurl,
                                                                  authToken:
                                                                      FFAppState()
                                                                          .authtoken,
                                                                );

                                                                logFirebaseEvent(
                                                                    'Button_update_page_state');
                                                                _model.timertext = functions
                                                                    .difference(
                                                                        functions.minToMilli(CargoGroup
                                                                            .findVehicleWaitingTimeCall
                                                                            .min(
                                                                          (_model.waitingtimepre?.jsonBody ??
                                                                              ''),
                                                                        )),
                                                                        functions.twoDateTimeInterval(
                                                                            functions.addFiveyearsReverceTimer(CargoGroup.cargoBookingViewConfirmCall.reachtime(
                                                                              (_model.cargoBookViewpre?.jsonBody ?? ''),
                                                                            )),
                                                                            getCurrentTimestamp.toString()))!;
                                                                safeSetState(
                                                                    () {});
                                                                logFirebaseEvent(
                                                                    'Button_start_periodic_action');
                                                                _model.starttimernewpre =
                                                                    InstantTimer
                                                                        .periodic(
                                                                  duration: Duration(
                                                                      milliseconds:
                                                                          1000),
                                                                  callback:
                                                                      (timer) async {
                                                                    if (_model
                                                                        .timerbool) {
                                                                      logFirebaseEvent(
                                                                          'Button_update_page_state');
                                                                      _model.timertext =
                                                                          _model.timertext +
                                                                              1000;
                                                                      safeSetState(
                                                                          () {});
                                                                    } else {
                                                                      logFirebaseEvent(
                                                                          'Button_update_page_state');
                                                                      _model
                                                                          .timertext = _model
                                                                              .timertext +
                                                                          -1000;
                                                                      safeSetState(
                                                                          () {});
                                                                      if (_model
                                                                              .timertext <=
                                                                          0) {
                                                                        logFirebaseEvent(
                                                                            'Button_update_page_state');
                                                                        _model.timerbool =
                                                                            true;
                                                                        _model.timertext =
                                                                            functions.minusToPlus(_model.timertext)!;
                                                                        safeSetState(
                                                                            () {});
                                                                      }
                                                                    }
                                                                  },
                                                                  startImmediately:
                                                                      true,
                                                                );
                                                              } else {
                                                                logFirebaseEvent(
                                                                    'Button_custom_action');
                                                                await actions
                                                                    .showToastMessage(
                                                                  context,
                                                                  FFAppState().language ==
                                                                          'tamil'
                                                                      ? 'நீங்கள் இந்த எடுக்கும் இடத்தை அடையவில்லை'
                                                                      : 'You are not reached cargo pickup location',
                                                                  'success',
                                                                  5,
                                                                );
                                                              }
                                                            }

                                                            safeSetState(() {});
                                                          },
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            'z644xzs4' /* Reached Pickup */,
                                                          ),
                                                          options:
                                                              FFButtonOptions(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            height: 65.0,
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
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .buttonGreen,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          24.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                            elevation: 0.0,
                                                            borderSide:
                                                                BorderSide(
                                                              color: Colors
                                                                  .transparent,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        11.0),
                                                          ),
                                                        ),
                                                      );
                                                    } else if (CargoGroup
                                                            .cargoBookingViewConfirmCall
                                                            .bookingStatus(
                                                          cargoPickupCargoBookingViewConfirmResponse
                                                              .jsonBody,
                                                        ) ==
                                                        'reached') {
                                                      return Builder(
                                                        builder: (context) =>
                                                            FFButtonWidget(
                                                          onPressed: () async {
                                                            logFirebaseEvent(
                                                                'CARGO_PICKUP_PAGE_START_TRIP_BTN_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Button_alert_dialog');
                                                            await showDialog(
                                                              context: context,
                                                              builder:
                                                                  (dialogContext) {
                                                                return Dialog(
                                                                  elevation: 0,
                                                                  insetPadding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  alignment: AlignmentDirectional(
                                                                          0.0,
                                                                          0.0)
                                                                      .resolve(
                                                                          Directionality.of(
                                                                              context)),
                                                                  child:
                                                                      WebViewAware(
                                                                    child:
                                                                        GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        FocusScope.of(dialogContext)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          CargoStartTripWidget(
                                                                        bookingId:
                                                                            widget.bookingId!,
                                                                        attachment: functions.irAttachmentId(_model
                                                                            .idList
                                                                            .toList())!,
                                                                        attachmentCount: _model
                                                                            .idList
                                                                            .length,
                                                                        refreshaction:
                                                                            () async {
                                                                          logFirebaseEvent(
                                                                              '_refresh_database_request');
                                                                          safeSetState(
                                                                              () {
                                                                            _model.clearCargoBookingViewConfirmCache();
                                                                            _model.apiRequestCompleted =
                                                                                false;
                                                                          });
                                                                          await _model
                                                                              .waitForApiRequestCompleted();
                                                                          logFirebaseEvent(
                                                                              '_custom_action');
                                                                          await actions
                                                                              .showToastMessage(
                                                                            context,
                                                                            'Trip Started.',
                                                                            'success',
                                                                            5,
                                                                          );
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );

                                                            logFirebaseEvent(
                                                                'Button_stop_periodic_action');
                                                            _model.starttimernew
                                                                ?.cancel();
                                                            logFirebaseEvent(
                                                                'Button_stop_periodic_action');
                                                            _model
                                                                .starttimernewpre
                                                                ?.cancel();
                                                          },
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            'y8ovu6kl' /* Start Trip */,
                                                          ),
                                                          options:
                                                              FFButtonOptions(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            height: 65.0,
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
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .buttonGreen,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          24.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                            elevation: 0.0,
                                                            borderSide:
                                                                BorderSide(
                                                              color: Colors
                                                                  .transparent,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        11.0),
                                                          ),
                                                        ),
                                                      );
                                                    } else if (CargoGroup
                                                            .cargoBookingViewConfirmCall
                                                            .bookingStatus(
                                                          cargoPickupCargoBookingViewConfirmResponse
                                                              .jsonBody,
                                                        ) ==
                                                        'transit') {
                                                      return Builder(
                                                        builder: (context) =>
                                                            FFButtonWidget(
                                                          onPressed: () async {
                                                            logFirebaseEvent(
                                                                'CARGO_PICKUP_REACHED_DROP_LOCATION_BTN_O');
                                                            currentUserLocationValue =
                                                                await getCurrentUserLocation(
                                                                    defaultLocation:
                                                                        LatLng(
                                                                            0.0,
                                                                            0.0));
                                                            logFirebaseEvent(
                                                                'Button_backend_call');
                                                            _model.checkDestination =
                                                                await DriverAPIGroup
                                                                    .checkDestinationCargoCall
                                                                    .call(
                                                              authToken:
                                                                  FFAppState()
                                                                      .authtoken,
                                                              bookingId: widget
                                                                  .bookingId,
                                                              latitude:
                                                                  getJsonField(
                                                                functions
                                                                    .getLatLngByLocation(
                                                                        currentUserLocationValue),
                                                                r'''$.lat''',
                                                              ).toString(),
                                                              longitude:
                                                                  getJsonField(
                                                                functions
                                                                    .getLatLngByLocation(
                                                                        currentUserLocationValue),
                                                                r'''$.lng''',
                                                              ).toString(),
                                                              graphurl:
                                                                  FFAppConstants
                                                                      .graphqlurl,
                                                            );

                                                            if (DriverAPIGroup
                                                                    .checkDestinationCargoCall
                                                                    .status(
                                                                  (_model.checkDestination
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                ) ==
                                                                'not_reached') {
                                                              logFirebaseEvent(
                                                                  'Button_bottom_sheet');
                                                              await showModalBottomSheet(
                                                                isScrollControlled:
                                                                    true,
                                                                backgroundColor:
                                                                    Colors
                                                                        .transparent,
                                                                enableDrag:
                                                                    false,
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (context) {
                                                                  return WebViewAware(
                                                                    child:
                                                                        GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        FocusScope.of(context)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            MediaQuery.viewInsetsOf(context),
                                                                        child:
                                                                            CargoReasonFroCompletedWidget(
                                                                          distance: DriverAPIGroup
                                                                              .checkDestinationCargoCall
                                                                              .distance(
                                                                                (_model.checkDestination?.jsonBody ?? ''),
                                                                              )!
                                                                              .toString(),
                                                                          bookingId:
                                                                              widget.bookingId!,
                                                                          refreshAction:
                                                                              () async {
                                                                            logFirebaseEvent('_refresh_database_request');
                                                                            safeSetState(() {
                                                                              _model.clearCargoBookingViewConfirmCache();
                                                                              _model.apiRequestCompleted = false;
                                                                            });
                                                                            await _model.waitForApiRequestCompleted();
                                                                          },
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ).then((value) =>
                                                                  safeSetState(
                                                                      () {}));
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'Button_alert_dialog');
                                                              await showDialog(
                                                                barrierDismissible:
                                                                    false,
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (dialogContext) {
                                                                  return Dialog(
                                                                    elevation:
                                                                        0,
                                                                    insetPadding:
                                                                        EdgeInsets
                                                                            .zero,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0)
                                                                        .resolve(
                                                                            Directionality.of(context)),
                                                                    child:
                                                                        WebViewAware(
                                                                      child:
                                                                          GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          FocusScope.of(dialogContext)
                                                                              .unfocus();
                                                                          FocusManager
                                                                              .instance
                                                                              .primaryFocus
                                                                              ?.unfocus();
                                                                        },
                                                                        child:
                                                                            CargoReachDropLocationWidget(
                                                                          bookingId:
                                                                              widget.bookingId!,
                                                                          refreshaction:
                                                                              () async {
                                                                            logFirebaseEvent('_refresh_database_request');
                                                                            safeSetState(() {
                                                                              _model.clearCargoBookingViewConfirmCache();
                                                                              _model.apiRequestCompleted = false;
                                                                            });
                                                                            await _model.waitForApiRequestCompleted();
                                                                          },
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              );

                                                              logFirebaseEvent(
                                                                  'Button_stop_periodic_action');
                                                              _model.LoadTimer
                                                                  ?.cancel();
                                                              logFirebaseEvent(
                                                                  'Button_stop_periodic_action');
                                                              _model
                                                                  .starttimernew
                                                                  ?.cancel();
                                                              logFirebaseEvent(
                                                                  'Button_stop_periodic_action');
                                                              _model
                                                                  .starttimernewpre
                                                                  ?.cancel();
                                                              logFirebaseEvent(
                                                                  'Button_stop_periodic_action');
                                                              _model
                                                                  .starttimernewreach
                                                                  ?.cancel();
                                                              logFirebaseEvent(
                                                                  'Button_stop_periodic_action');
                                                              _model
                                                                  .starttimernewaccept
                                                                  ?.cancel();
                                                              logFirebaseEvent(
                                                                  'Button_backend_call');
                                                              _model.cargoBookViewnew2 =
                                                                  await CargoGroup
                                                                      .cargoBookingViewConfirmCall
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
                                                                  'Button_backend_call');
                                                              _model.waitingtime2 =
                                                                  await CargoGroup
                                                                      .findVehicleWaitingTimeCall
                                                                      .call(
                                                                vehicleTypeId:
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .vehicleTypeId(
                                                                  (_model.cargoBookViewnew2
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                ),
                                                                graphurl:
                                                                    FFAppConstants
                                                                        .graphqlurl,
                                                                authToken:
                                                                    FFAppState()
                                                                        .authtoken,
                                                              );

                                                              logFirebaseEvent(
                                                                  'Button_update_page_state');
                                                              _model.timertextNew = functions.difference(
                                                                  functions.minToMilli(CargoGroup.findVehicleWaitingTimeCall.min(
                                                                    (_model.waitingtime2
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )),
                                                                  functions.addition(
                                                                      functions.twoDateTimeInterval(
                                                                          CargoGroup.cargoBookingViewConfirmCall.reachtime(
                                                                            (_model.cargoBookViewnew2?.jsonBody ??
                                                                                ''),
                                                                          ),
                                                                          CargoGroup.cargoBookingViewConfirmCall.starttime(
                                                                            (_model.cargoBookViewnew2?.jsonBody ??
                                                                                ''),
                                                                          )),
                                                                      functions.twoDateTimeInterval(
                                                                          functions.addFiveyearsReverceTimer(CargoGroup.cargoBookingViewConfirmCall.droptime(
                                                                            (_model.cargoBookViewnew2?.jsonBody ??
                                                                                ''),
                                                                          )),
                                                                          getCurrentTimestamp.toString())))!;
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'Button_start_periodic_action');
                                                              _model.starttimernewreach =
                                                                  InstantTimer
                                                                      .periodic(
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        1000),
                                                                callback:
                                                                    (timer) async {
                                                                  if (_model
                                                                      .endtimer) {
                                                                    logFirebaseEvent(
                                                                        'Button_update_page_state');
                                                                    _model.timertextNew =
                                                                        _model.timertextNew +
                                                                            1000;
                                                                    safeSetState(
                                                                        () {});
                                                                  } else {
                                                                    logFirebaseEvent(
                                                                        'Button_update_page_state');
                                                                    _model.timertextNew =
                                                                        _model.timertextNew +
                                                                            -1000;
                                                                    safeSetState(
                                                                        () {});
                                                                    if (_model
                                                                            .timertextNew <=
                                                                        0) {
                                                                      logFirebaseEvent(
                                                                          'Button_update_page_state');
                                                                      _model.endtimer =
                                                                          true;
                                                                      _model.timertextNew =
                                                                          functions
                                                                              .minusToPlus(_model.timertextNew)!;
                                                                      safeSetState(
                                                                          () {});
                                                                    }
                                                                  }
                                                                },
                                                                startImmediately:
                                                                    true,
                                                              );
                                                            }

                                                            safeSetState(() {});
                                                          },
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            'mlpgq1tr' /* Reached Drop Location */,
                                                          ),
                                                          options:
                                                              FFButtonOptions(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            height: 65.0,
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
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          24.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                            elevation: 0.0,
                                                            borderSide:
                                                                BorderSide(
                                                              color: Colors
                                                                  .transparent,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        11.0),
                                                          ),
                                                        ),
                                                      );
                                                    } else {
                                                      return Builder(
                                                        builder: (context) =>
                                                            FFButtonWidget(
                                                          onPressed: () async {
                                                            logFirebaseEvent(
                                                                'CARGO_PICKUP_PAGE_END_TRIP_BTN_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Button_alert_dialog');
                                                            await showDialog(
                                                              barrierDismissible:
                                                                  false,
                                                              context: context,
                                                              builder:
                                                                  (dialogContext) {
                                                                return Dialog(
                                                                  elevation: 0,
                                                                  insetPadding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  alignment: AlignmentDirectional(
                                                                          0.0,
                                                                          0.0)
                                                                      .resolve(
                                                                          Directionality.of(
                                                                              context)),
                                                                  child:
                                                                      WebViewAware(
                                                                    child:
                                                                        GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        FocusScope.of(dialogContext)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          CargoCompleteTripWidget(
                                                                        bookingId:
                                                                            widget.bookingId!,
                                                                        refreshaction:
                                                                            () async {
                                                                          logFirebaseEvent(
                                                                              '_refresh_database_request');
                                                                          safeSetState(
                                                                              () {
                                                                            _model.clearCargoBookingViewConfirmCache();
                                                                            _model.apiRequestCompleted =
                                                                                false;
                                                                          });
                                                                          await _model
                                                                              .waitForApiRequestCompleted();
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );

                                                            logFirebaseEvent(
                                                                'Button_stop_periodic_action');
                                                            _model
                                                                .starttimernewreach
                                                                ?.cancel();
                                                          },
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            '54dkrt9r' /* End Trip */,
                                                          ),
                                                          options:
                                                              FFButtonOptions(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            height: 65.0,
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
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          24.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                            elevation: 0.0,
                                                            borderSide:
                                                                BorderSide(
                                                              color: Colors
                                                                  .transparent,
                                                              width: 1.0,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        11.0),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                ),
                                              ]
                                                  .divide(
                                                      SizedBox(height: 10.0))
                                                  .addToStart(
                                                      SizedBox(height: 15.0))
                                                  .addToEnd(
                                                      SizedBox(height: 15.0)),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  } else if (CargoGroup
                                          .cargoBookingViewConfirmCall
                                          .beforeDestReasonStatus(
                                        cargoPickupCargoBookingViewConfirmResponse
                                            .jsonBody,
                                      ) ==
                                      'yes') {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          15.0, 20.0, 15.0, 50.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              'uq7un0ul' /* Wait For Customer Responce for... */,
                                            ),
                                            textAlign: TextAlign.center,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ],
                                      ),
                                    );
                                  } else {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.CargoBookingMessageListen(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child: custom_widgets.CargoPrePickUpListner(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: () async {
                                logFirebaseEvent(
                                    'CARGO_PICKUP_Container_gafd4g2v_CALLBACK');
                                logFirebaseEvent(
                                    'CargoPrePickUpListner_refresh_database_r');
                                safeSetState(() {
                                  _model.clearCargoBookingViewConfirmCache();
                                  _model.apiRequestCompleted = false;
                                });
                                await _model.waitForApiRequestCompleted();
                                logFirebaseEvent(
                                    'CargoPrePickUpListner_custom_action');
                                await actions.startVibration();
                                logFirebaseEvent(
                                    'CargoPrePickUpListner_custom_action');
                                await actions.showToastMessage(
                                  context,
                                  FFAppState().language == 'tamil'
                                      ? 'வாடிக்கையாளர் முன் பிக் அப் செய்ய அனுமதிக்கிறார்'
                                      : 'Customer Allows to pre Pick Up',
                                  'success',
                                  3,
                                );
                              },
                            ),
                          ),
                          Container(
                            width: 0.0,
                            height: 0.0,
                            child:
                                custom_widgets.CargoBookingbeforeCompleteDest(
                              width: 0.0,
                              height: 0.0,
                              bookingId: widget.bookingId,
                              refreshAction: (status) async {
                                logFirebaseEvent(
                                    'CARGO_PICKUP_Container_jddrsxtl_CALLBACK');
                                logFirebaseEvent(
                                    'CargoBookingbeforeCompleteDest_refresh_d');
                                safeSetState(() {
                                  _model.clearCargoBookingViewConfirmCache();
                                  _model.apiRequestCompleted = false;
                                });
                                await _model.waitForApiRequestCompleted();
                                if (status == 'reject') {
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_custom_ac');
                                  await actions.showToastMessage(
                                    context,
                                    FFAppState().language == 'tamil'
                                        ? 'வாடிக்கையாளர் முன் இலக்கு கோரிக்கையை நிராகரித்தார்'
                                        : 'Customer Reject Pre Destination Request',
                                    'error',
                                    5,
                                  );
                                } else {
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_stop_peri');
                                  _model.LoadTimer?.cancel();
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_stop_peri');
                                  _model.starttimernew?.cancel();
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_stop_peri');
                                  _model.starttimernewpre?.cancel();
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_stop_peri');
                                  _model.starttimernewreach?.cancel();
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_stop_peri');
                                  _model.starttimernewaccept?.cancel();
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_backend_c');
                                  _model.cargoBookViewaccept = await CargoGroup
                                      .cargoBookingViewConfirmCall
                                      .call(
                                    authToken: FFAppState().authtoken,
                                    cargoBookingId: widget.bookingId,
                                    driverId: FFAppState().DriverId,
                                    graphurl: FFAppConstants.graphqlurl,
                                  );

                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_backend_c');
                                  _model.waitingtimeaccept = await CargoGroup
                                      .findVehicleWaitingTimeCall
                                      .call(
                                    vehicleTypeId: CargoGroup
                                        .cargoBookingViewConfirmCall
                                        .vehicleTypeId(
                                      (_model.cargoBookViewaccept?.jsonBody ??
                                          ''),
                                    ),
                                    graphurl: FFAppConstants.graphqlurl,
                                    authToken: FFAppState().authtoken,
                                  );

                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_update_pa');
                                  _model.timertextNew = functions.difference(
                                      functions.minToMilli(CargoGroup
                                          .findVehicleWaitingTimeCall
                                          .min(
                                        (_model.waitingtimeaccept?.jsonBody ??
                                            ''),
                                      )),
                                      functions.addition(
                                          functions.twoDateTimeInterval(
                                              CargoGroup
                                                  .cargoBookingViewConfirmCall
                                                  .reachtime(
                                                (_model.cargoBookViewaccept
                                                        ?.jsonBody ??
                                                    ''),
                                              ),
                                              CargoGroup
                                                  .cargoBookingViewConfirmCall
                                                  .starttime(
                                                (_model.cargoBookViewaccept
                                                        ?.jsonBody ??
                                                    ''),
                                              )),
                                          functions.twoDateTimeInterval(
                                              functions.addFiveyearsReverceTimer(
                                                  CargoGroup
                                                      .cargoBookingViewConfirmCall
                                                      .droptime(
                                                (_model.cargoBookViewaccept
                                                        ?.jsonBody ??
                                                    ''),
                                              )),
                                              getCurrentTimestamp
                                                  .toString())))!;
                                  safeSetState(() {});
                                  logFirebaseEvent(
                                      'CargoBookingbeforeCompleteDest_start_per');
                                  _model.starttimernewaccept =
                                      InstantTimer.periodic(
                                    duration: Duration(milliseconds: 1000),
                                    callback: (timer) async {
                                      if (_model.endtimer) {
                                        logFirebaseEvent(
                                            'CargoBookingbeforeCompleteDest_update_pa');
                                        _model.timertextNew =
                                            _model.timertextNew + 1000;
                                        safeSetState(() {});
                                      } else {
                                        logFirebaseEvent(
                                            'CargoBookingbeforeCompleteDest_update_pa');
                                        _model.timertextNew =
                                            _model.timertextNew + -1000;
                                        safeSetState(() {});
                                        if (_model.timertextNew <= 0) {
                                          logFirebaseEvent(
                                              'CargoBookingbeforeCompleteDest_update_pa');
                                          _model.endtimer = true;
                                          _model.timertextNew =
                                              functions.minusToPlus(
                                                  _model.timertextNew)!;
                                          safeSetState(() {});
                                        }
                                      }
                                    },
                                    startImmediately: true,
                                  );
                                }

                                logFirebaseEvent(
                                    'CargoBookingbeforeCompleteDest_custom_ac');
                                await actions.startVibration();

                                safeSetState(() {});
                              },
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(),
                        child: Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                15.0, 20.0, 15.0, 0.0),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(5.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .containerBorder,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(15.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 15.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.5,
                                                  decoration: BoxDecoration(),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'od43e492' /* Total Earnings */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyLarge
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                                Container(
                                                  width: 15.0,
                                                  decoration: BoxDecoration(),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'pjlbbgot' /* : */,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 15.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                                Text(
                                                  valueOrDefault<String>(
                                                    functions.amountSymbol(
                                                        valueOrDefault<String>(
                                                          functions
                                                              .cargoTripFateCalculate(
                                                                  (valueOrDefault<
                                                                                  int>(
                                                                                CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null
                                                                                    ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                      )
                                                                                    : 0,
                                                                                0,
                                                                              ) +
                                                                              valueOrDefault<
                                                                                  int>(
                                                                                CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null
                                                                                    ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                      )
                                                                                    : 0,
                                                                                0,
                                                                              )) >
                                                                          0
                                                                      ? functions
                                                                          .subractValues(
                                                                              CargoGroup.cargoBookingViewConfirmCall
                                                                                  .cargoPrice(
                                                                                cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                              ),
                                                                              valueOrDefault<
                                                                                      int>(
                                                                                    CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                            ) !=
                                                                                            null
                                                                                        ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                          )
                                                                                        : 0,
                                                                                    0,
                                                                                  ) +
                                                                                  valueOrDefault<
                                                                                      int>(
                                                                                    CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                              cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                            ) !=
                                                                                            null
                                                                                        ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                            cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                          )
                                                                                        : 0,
                                                                                    0,
                                                                                  ))
                                                                      : CargoGroup
                                                                          .cargoBookingViewConfirmCall
                                                                          .cargoPrice(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        ),
                                                                  valueOrDefault<
                                                                      int>(
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .waitingCharge(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    ),
                                                                    0,
                                                                  ),
                                                                  valueOrDefault<
                                                                      int>(
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .donation(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    ),
                                                                    0,
                                                                  ),
                                                                  valueOrDefault<
                                                                      int>(
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .surgeCharge(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    ),
                                                                    0,
                                                                  ),
                                                                  valueOrDefault<
                                                                      int>(
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .nightCharge(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    ),
                                                                    0,
                                                                  ),
                                                                  0,
                                                                  valueOrDefault<
                                                                      int>(
                                                                    CargoGroup
                                                                        .cargoBookingViewConfirmCall
                                                                        .dryRun(
                                                                      cargoPickupCargoBookingViewConfirmResponse
                                                                          .jsonBody,
                                                                    ),
                                                                    0,
                                                                  ))
                                                              ?.toString(),
                                                          '0',
                                                        ),
                                                        FFAppState()
                                                            .amountsymbol),
                                                    '0',
                                                  ),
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
                                                        fontSize: 20.0,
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
                                              ].divide(SizedBox(width: 5.0)),
                                            ),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.5,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                    ),
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        '9bze6iw6' /* Trip Fare */,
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
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 15.0,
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
                                                  ),
                                                  Container(
                                                    width: 15.0,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                    ),
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'sap2ahz1' /* : */,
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
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 15.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                    ),
                                                    child: Text(
                                                      valueOrDefault<String>(
                                                        functions.amountSymbol(
                                                            ((valueOrDefault<int>(
                                                                              CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                      ) !=
                                                                                      null
                                                                                  ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                    )
                                                                                  : 0,
                                                                              0,
                                                                            ) +
                                                                            valueOrDefault<int>(
                                                                              CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                      ) !=
                                                                                      null
                                                                                  ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                    )
                                                                                  : 0,
                                                                              0,
                                                                            )) >
                                                                        0
                                                                    ? functions.subractValues(
                                                                        CargoGroup.cargoBookingViewConfirmCall.cargoPrice(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        ),
                                                                        valueOrDefault<int>(
                                                                              CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                      ) !=
                                                                                      null
                                                                                  ? CargoGroup.cargoBookingViewConfirmCall.nightCharge(
                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                    )
                                                                                  : 0,
                                                                              0,
                                                                            ) +
                                                                            valueOrDefault<int>(
                                                                              CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                        cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                      ) !=
                                                                                      null
                                                                                  ? CargoGroup.cargoBookingViewConfirmCall.surgeCharge(
                                                                                      cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                    )
                                                                                  : 0,
                                                                              0,
                                                                            ))
                                                                    : CargoGroup.cargoBookingViewConfirmCall.cargoPrice(
                                                                        cargoPickupCargoBookingViewConfirmResponse
                                                                            .jsonBody,
                                                                      ))
                                                                ?.toString(),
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
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 15.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 5.0)),
                                              ),
                                              if ((CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .waitingCharge(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      ) !=
                                                      null) &&
                                                  (CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .waitingCharge(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      )! >
                                                      0))
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.5,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          '64s8mnd9' /* Waiting Charge */,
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
                                                              fontSize: 15.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 15.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'wz7mornz' /* : */,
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
                                                              fontSize: 15.0,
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
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          functions.amountSymbol(
                                                              CargoGroup.cargoBookingViewConfirmCall
                                                                  .waitingCharge(
                                                                    cargoPickupCargoBookingViewConfirmResponse
                                                                        .jsonBody,
                                                                  )
                                                                  ?.toString(),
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
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 15.0,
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
                                                  ].divide(
                                                      SizedBox(width: 5.0)),
                                                ),
                                              if ((CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .donation(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      ) !=
                                                      null) &&
                                                  (CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .donation(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      )! >
                                                      0))
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.5,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          '1e2hiagy' /* Donate */,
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
                                                              fontSize: 15.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 15.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'yl8njdta' /* : */,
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
                                                              fontSize: 15.0,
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
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          functions
                                                              .amountSymbol(
                                                                  CargoGroup
                                                                      .cargoBookingViewConfirmCall
                                                                      .donation(
                                                                        cargoPickupCargoBookingViewConfirmResponse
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
                                                              fontSize: 15.0,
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
                                                  ].divide(
                                                      SizedBox(width: 5.0)),
                                                ),
                                              if ((CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .surgeCharge(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      ) !=
                                                      null) &&
                                                  (CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .surgeCharge(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      )! >
                                                      0))
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.5,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'm20t171p' /* Additional Charge */,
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
                                                              fontSize: 15.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 15.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          '0vy22zyl' /* : */,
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
                                                              fontSize: 15.0,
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
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          functions
                                                              .amountSymbol(
                                                                  CargoGroup
                                                                      .cargoBookingViewConfirmCall
                                                                      .surgeCharge(
                                                                        cargoPickupCargoBookingViewConfirmResponse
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
                                                              fontSize: 15.0,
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
                                                  ].divide(
                                                      SizedBox(width: 5.0)),
                                                ),
                                              if ((CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .nightCharge(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      ) !=
                                                      null) &&
                                                  (CargoGroup
                                                          .cargoBookingViewConfirmCall
                                                          .nightCharge(
                                                        cargoPickupCargoBookingViewConfirmResponse
                                                            .jsonBody,
                                                      )! >
                                                      0))
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.5,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'v32puhue' /* Night Time Charge */,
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
                                                              fontSize: 15.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 15.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'q12vu4ss' /* : */,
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
                                                              fontSize: 15.0,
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
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          functions
                                                              .amountSymbol(
                                                                  CargoGroup
                                                                      .cargoBookingViewConfirmCall
                                                                      .nightCharge(
                                                                        cargoPickupCargoBookingViewConfirmResponse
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
                                                              fontSize: 15.0,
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
                                                  ].divide(
                                                      SizedBox(width: 5.0)),
                                                ),
                                              StyledDivider(
                                                height: 0.0,
                                                thickness: 1.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                lineStyle:
                                                    DividerLineStyle.dashed,
                                              ),
                                              if (((CargoGroup.cargoBookingViewConfirmCall
                                                              .couponprice(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null) &&
                                                      (CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .couponprice(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          )! >
                                                          0)) ||
                                                  ((CargoGroup.cargoBookingViewConfirmCall
                                                              .dryRun(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          ) !=
                                                          null) &&
                                                      (CargoGroup
                                                              .cargoBookingViewConfirmCall
                                                              .dryRun(
                                                            cargoPickupCargoBookingViewConfirmResponse
                                                                .jsonBody,
                                                          )! >
                                                          0)))
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  0.5,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'cxexwar1' /* Wallet Credit */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .displaySmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .displaySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .displaySmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                        Container(
                                                          width: 15.0,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'akjc8nf4' /* : */,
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
                                                                  fontSize:
                                                                      15.0,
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
                                                        Text(
                                                          valueOrDefault<
                                                              String>(
                                                            functions
                                                                .amountSymbol(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      (valueOrDefault<int>(
                                                                                CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null
                                                                                    ? valueOrDefault<int>(
                                                                                        CargoGroup.cargoBookingViewConfirmCall.couponprice(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ),
                                                                                        0,
                                                                                      )
                                                                                    : 0,
                                                                                0,
                                                                              ) +
                                                                              valueOrDefault<int>(
                                                                                CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ) !=
                                                                                        null
                                                                                    ? valueOrDefault<int>(
                                                                                        CargoGroup.cargoBookingViewConfirmCall.dryRun(
                                                                                          cargoPickupCargoBookingViewConfirmResponse.jsonBody,
                                                                                        ),
                                                                                        0,
                                                                                      )
                                                                                    : 0,
                                                                                0,
                                                                              ))
                                                                          .toString(),
                                                                      '0',
                                                                    ),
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
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 18.0,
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
                                                      ].divide(
                                                          SizedBox(width: 5.0)),
                                                    ),
                                                    if ((CargoGroup
                                                                .cargoBookingViewConfirmCall
                                                                .couponprice(
                                                              cargoPickupCargoBookingViewConfirmResponse
                                                                  .jsonBody,
                                                            ) !=
                                                            null) &&
                                                        (CargoGroup
                                                                .cargoBookingViewConfirmCall
                                                                .couponprice(
                                                              cargoPickupCargoBookingViewConfirmResponse
                                                                  .jsonBody,
                                                            )! >
                                                            0))
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.5,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'g9bab2vv' /* Coupon */,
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
                                                                    fontSize:
                                                                        15.0,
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
                                                          ),
                                                          Container(
                                                            width: 15.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'lkjlk4ys' /* : */,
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
                                                                    fontSize:
                                                                        15.0,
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
                                                          Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                functions.amountSymbol(
                                                                    CargoGroup.cargoBookingViewConfirmCall
                                                                        .couponprice(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        )
                                                                        ?.toString(),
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
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize:
                                                                        15.0,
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
                                                        ].divide(SizedBox(
                                                            width: 5.0)),
                                                      ),
                                                    if ((CargoGroup
                                                                .cargoBookingViewConfirmCall
                                                                .dryRun(
                                                              cargoPickupCargoBookingViewConfirmResponse
                                                                  .jsonBody,
                                                            ) !=
                                                            null) &&
                                                        (CargoGroup
                                                                .cargoBookingViewConfirmCall
                                                                .dryRun(
                                                              cargoPickupCargoBookingViewConfirmResponse
                                                                  .jsonBody,
                                                            )! >
                                                            0))
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.5,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '48n4wi2k' /* Semja Incentive */,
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
                                                                    fontSize:
                                                                        15.0,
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
                                                          ),
                                                          Container(
                                                            width: 15.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'pkouzrne' /* : */,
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
                                                                    fontSize:
                                                                        15.0,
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
                                                          Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                functions.amountSymbol(
                                                                    CargoGroup.cargoBookingViewConfirmCall
                                                                        .dryRun(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        )
                                                                        ?.toString(),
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
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize:
                                                                        16.0,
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
                                                        ].divide(SizedBox(
                                                            width: 5.0)),
                                                      ),
                                                  ].divide(
                                                      SizedBox(height: 15.0)),
                                                ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              '5g7vdj9i' /* Cash to Collect */,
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
                                                                  fontSize:
                                                                      26.0,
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
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      5.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                functions.amountSymbol(
                                                                    CargoGroup.cargoBookingViewConfirmCall
                                                                        .price(
                                                                          cargoPickupCargoBookingViewConfirmResponse
                                                                              .jsonBody,
                                                                        )
                                                                        ?.toString(),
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
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize:
                                                                        28.0,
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
                                                      ],
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 5.0)),
                                              ),
                                            ].divide(SizedBox(height: 15.0)),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 20.0, 0.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Expanded(
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'CARGO_PICKUP_PAYMENT_RECEIVED_BTN_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_backend_call');
                                              _model.bookingCompleteResult =
                                                  await CargoGroup
                                                      .cargoDoneStatusChangeCall
                                                      .call(
                                                authToken:
                                                    FFAppState().authtoken,
                                                cargoBookingId:
                                                    widget.bookingId,
                                                paymentMode: 'cash',
                                                graphurl:
                                                    FFAppConstants.graphqlurl,
                                              );

                                              if ((_model.bookingCompleteResult
                                                      ?.succeeded ??
                                                  true)) {
                                                logFirebaseEvent(
                                                    'Button_custom_action');
                                                await actions.showToastMessage(
                                                  context,
                                                  FFAppState().language ==
                                                          'tamil'
                                                      ? 'பயணம் முடிந்தது. மற்றொரு பயணத்திற்காக காத்திருங்கள், நன்றி'
                                                      : 'Trip  Completed. Wait For Another Trip , Thanks',
                                                  'success',
                                                  5,
                                                );
                                                logFirebaseEvent(
                                                    'Button_navigate_back');
                                                context.safePop();
                                              } else {
                                                logFirebaseEvent(
                                                    'Button_custom_action');
                                                await actions.showToastMessage(
                                                  context,
                                                  FFAppState().language ==
                                                          'tamil'
                                                      ? 'ஏதோ தவறாகிவிட்டது. மீண்டும் முயற்சிக்கவும்'
                                                      : 'Something went wrong.Please try again',
                                                  'error',
                                                  5,
                                                );
                                              }

                                              safeSetState(() {});
                                            },
                                            text: FFLocalizations.of(context)
                                                .getText(
                                              'cd9b8ouo' /* Payment Received */,
                                            ),
                                            options: FFButtonOptions(
                                              height: 40.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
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
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                                    color: Colors.white,
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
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
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
