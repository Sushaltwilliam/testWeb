import '/backend/api_requests/api_calls.dart';
import '/cargo/cargo_new_list/cargo_new_list_widget.dart';
import '/components/driver_income_widget.dart';
import '/components/new_request_widget.dart';
import '/drawer/side_bar/side_bar_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/negotiation/negotiations/negotiations_widget.dart';
import 'package:flutter/gestures.dart';
import '/outstation/outstation_city_search/outstation_city_search_widget.dart';
import '/outstation/outstation_negotiation/outstation_negotiation_widget.dart';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:styled_divider/styled_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

import 'dashboard_model.dart';
export 'dashboard_model.dart';

class DashboardWidget extends StatefulWidget {
  const DashboardWidget({super.key});

  static String routeName = 'Dashboard';
  static String routePath = '/dashboard';

  @override
  State<DashboardWidget> createState() => _DashboardWidgetState();
}

class _DashboardWidgetState extends State<DashboardWidget>
    with TickerProviderStateMixin {
  late DashboardModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DashboardModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Dashboard'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('DASHBOARD_PAGE_Dashboard_ON_INIT_STATE');
      if (FFAppState().authtoken != null && FFAppState().authtoken != '') {
        if (isAndroid || isiOS) {
          logFirebaseEvent('Dashboard_custom_action');
          await actions.appUpdateRequest(
            context,
          );
        }
        logFirebaseEvent('Dashboard_custom_action');
        await actions.otherdevicelogin(
          context,
        );
        logFirebaseEvent('Dashboard_action_block');
        await action_blocks.stateCheck(context);
        logFirebaseEvent('Dashboard_custom_action');
        await actions.driverIncome(
          getJsonField(
            functions.fromTo(getCurrentTimestamp),
            r'''$.start''',
          ).toString().toString(),
          getJsonField(
            functions.fromTo(getCurrentTimestamp),
            r'''$.end''',
          ).toString().toString(),
        );
        logFirebaseEvent('Dashboard_custom_action');
        await actions.cargoDriverIncome(
          getJsonField(
            functions.fromTo(getCurrentTimestamp),
            r'''$.start''',
          ).toString().toString(),
          getJsonField(
            functions.fromTo(getCurrentTimestamp),
            r'''$.end''',
          ).toString().toString(),
        );
        logFirebaseEvent('Dashboard_custom_action');
        await actions.bookingRequestSubscription(
          context,
        );
        logFirebaseEvent('Dashboard_custom_action');
        await actions.networkListen(
          context,
        );
        logFirebaseEvent('Dashboard_action_block');
        await action_blocks.scratch(context);
        logFirebaseEvent('Dashboard_action_block');
        await action_blocks.cargobookingstatuscount(context);
        logFirebaseEvent('Dashboard_action_block');
        await action_blocks.outstationbookingstatuscount(context);
      } else {
        logFirebaseEvent('Dashboard_navigate_to');

        context.goNamed(LoginWidget.routeName);

        logFirebaseEvent('Dashboard_custom_action');
        await actions.showToastMessage(
          context,
          'Session Expired',
          'success',
          5,
        );
        return;
      }

      if (!(FFAppState().authtoken != null && FFAppState().authtoken != '')) {
        logFirebaseEvent('Dashboard_navigate_to');

        context.goNamed(LoginWidget.routeName);

        logFirebaseEvent('Dashboard_custom_action');
        await actions.showToastMessage(
          context,
          'Session Expired.Please Login Again',
          'success',
          5,
        );
      }
      logFirebaseEvent('Dashboard_backend_call');
      _model.toketExpireCheck =
          await DriverDetailApisGroup.driverDashboardCall.call(
        id: FFAppState().DriverId,
        authToken: FFAppState().authtoken,
        graphurl: FFAppConstants.graphqlurl,
      );

      if (!(_model.toketExpireCheck?.succeeded ?? true)) {}
      logFirebaseEvent('Dashboard_action_block');
      await action_blocks.deviceInfoUpdated(context);
      logFirebaseEvent('Dashboard_action_block');
      await action_blocks.flutterUpgradeVersion(context);
      logFirebaseEvent('Dashboard_action_block');
      await action_blocks.preSetImageBoolean(context);
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    _model.tabBarController = TabController(
      vsync: this,
      length: 3,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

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
            width: 30,
            height: 30,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                FlutterFlowTheme.of(context).buttonGreen,
              ),
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        drawer: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          child: Drawer(
            elevation: 16,
            child: WebViewAware(
              child: wrapWithModel(
                model: _model.sideBarModel,
                updateCallback: () => safeSetState(() {}),
                child: SideBarWidget(),
              ),
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          leading: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              logFirebaseEvent('DASHBOARD_PAGE_Column_xrwjsmbj_ON_TAP');
              logFirebaseEvent('Column_drawer');
              scaffoldKey.currentState!.openDrawer();
            },
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 35.0,
                  child: Stack(
                    children: [
                      Icon(
                        Icons.menu,
                        color: FlutterFlowTheme.of(context).backArrowColor,
                        size: 24,
                      ),
                      if (FFAppState().notificationCount > 0)
                        Align(
                          alignment: AlignmentDirectional(0.5, -1.0),
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).locationGreen,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  width: 0.0,
                  height: 0.0,
                  child: custom_widgets.BookingConfirm(
                    width: 0,
                    height: 0,
                    refreshAction: () async {
                      logFirebaseEvent('DASHBOARD_Container_1208y48t_CALLBACK');
                      logFirebaseEvent('BookingConfirm_navigate_to');

                      context.pushNamed(
                        PickupWidget.routeName,
                        queryParameters: {
                          'bookingId': serializeParam(
                            FFAppState().currBookingId,
                            ParamType.int,
                          ),
                        }.withoutNulls,
                      );

                      logFirebaseEvent('BookingConfirm_custom_action');
                      await actions.showToastMessage(
                        context,
                        'Ride has been confirmed by customer',
                        'success',
                        3,
                      );
                    },
                  ),
                ),
                Container(
                  width: 0.0,
                  height: 0.0,
                  child: custom_widgets.CargoBookingConfirm(
                    width: 0,
                    height: 0,
                    refreshAction: (bookingId) async {
                      logFirebaseEvent('DASHBOARD_Container_hc8yiodu_CALLBACK');
                      logFirebaseEvent('CargoBookingConfirm_wait__delay');
                      await Future.delayed(const Duration(milliseconds: 500));
                      logFirebaseEvent('CargoBookingConfirm_navigate_to');
                      if (Navigator.of(context).canPop()) {
                        context.pop();
                      }
                      context.pushNamed(
                        CargoPickupWidget.routeName,
                        queryParameters: {
                          'bookingId': serializeParam(
                            bookingId,
                            ParamType.int,
                          ),
                        }.withoutNulls,
                      );
                    },
                  ),
                ),
                Container(
                  width: 0.0,
                  height: 0.0,
                  child: custom_widgets.LifecycleEvent(
                    width: 0,
                    height: 0,
                  ),
                ),
              ],
            ),
          ),
          title: Builder(
            builder: (context) {
              if (FFAppState().driverStatus || FFAppState().drivercargostatus) {
                return InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('DASHBOARD_PAGE_Row_uepaaaa5_ON_TAP');
                    logFirebaseEvent('Row_bottom_sheet');
                    await showModalBottomSheet(
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      enableDrag: false,
                      useSafeArea: true,
                      context: context,
                      builder: (context) {
                        return WebViewAware(
                          child: GestureDetector(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: DriverIncomeWidget(),
                            ),
                          ),
                        );
                      },
                    ).then((value) => safeSetState(() {}));
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          FFLocalizations.of(context).getText(
                            'nt1y537i' /* Today's Earnings */,
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).textHead,
                                fontSize: 19,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              !FFAppState().driverStatus ||
                                      !FFAppState().drivercargostatus
                                  ? valueOrDefault<String>(
                                      functions.amountSymbol(
                                          valueOrDefault<String>(
                                            ((functions.jsonToDouble(
                                                        getJsonField(
                                                      FFAppState().DriverIncome,
                                                      r'''$.sum.price''',
                                                    ))!) +
                                                    (functions.jsonToDouble(
                                                        getJsonField(
                                                      FFAppState().CargoIncome,
                                                      r'''$.sum.price''',
                                                    ))!))
                                                .toString(),
                                            '0',
                                          ),
                                          FFAppState().amountsymbol),
                                      '0',
                                    )
                                  : functions.amountSymbol(
                                      '0', FFAppState().amountsymbol),
                              '0',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.roboto(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).textHead,
                                  fontSize: 16,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          Icon(
                            Icons.arrow_drop_down_outlined,
                            color: FlutterFlowTheme.of(context).textHead,
                            size: 24,
                          ),
                        ],
                      ),
                    ].divide(SizedBox(width: 15.0)),
                  ),
                );
              } else {
                return InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('DASHBOARD_PAGE_Row_ouqswyqk_ON_TAP');
                    logFirebaseEvent('Row_bottom_sheet');
                    await showModalBottomSheet(
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      enableDrag: false,
                      useSafeArea: true,
                      context: context,
                      builder: (context) {
                        return WebViewAware(
                          child: GestureDetector(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: DriverIncomeWidget(),
                            ),
                          ),
                        );
                      },
                    ).then((value) => safeSetState(() {}));
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        FFLocalizations.of(context).getText(
                          'aii0qm7b' /* Today's Earnings */,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).textHead,
                              fontSize: 19,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              !FFAppState().driverStatus ||
                                      !FFAppState().drivercargostatus
                                  ? valueOrDefault<String>(
                                      functions.amountSymbol(
                                          valueOrDefault<String>(
                                            ((functions.jsonToDouble(
                                                        getJsonField(
                                                      FFAppState().DriverIncome,
                                                      r'''$.sum.price''',
                                                    ))!) +
                                                    (functions.jsonToDouble(
                                                        getJsonField(
                                                      FFAppState().CargoIncome,
                                                      r'''$.sum.price''',
                                                    ))!))
                                                .toString(),
                                            '0',
                                          ),
                                          FFAppState().amountsymbol),
                                      '0',
                                    )
                                  : functions.amountSymbol(
                                      '0', FFAppState().amountsymbol),
                              '0',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.roboto(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).textHead,
                                  fontSize: 16,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          Icon(
                            Icons.arrow_drop_down_outlined,
                            color: FlutterFlowTheme.of(context).textHead,
                            size: 24,
                          ),
                        ],
                      ),
                    ].divide(SizedBox(width: 15.0)),
                  ),
                );
              }
            },
          ),
          actions: [],
          centerTitle: false,
          elevation: 0,
        ),
        body: SafeArea(
          top: true,
          child: Builder(
            builder: (context) {
              if ((FFAppState().DriverStateCheckNew == 'approved') ||
                  (FFAppState().DriverStateCheckCargoNew == 'approved')) {
                return Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).lightBlueBg,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 10.0, 0.0, 10.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (FFAppState().isCargo)
                                  Flexible(
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.5,
                                      decoration: BoxDecoration(),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 5.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Builder(
                                              builder: (context) {
                                                if (FFAppState()
                                                        .DriverStateCheckCargoNew ==
                                                    'approved') {
                                                  return Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.4,
                                                    height: 40,
                                                    child: custom_widgets
                                                        .OnlineOfflineCargo(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.4,
                                                      height: 40,
                                                      refreshAction:
                                                          (status) async {},
                                                    ),
                                                  );
                                                } else if (FFAppState()
                                                        .DriverStateCheckCargoNew ==
                                                    'new') {
                                                  return Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'smktkvzt' /* Wait for Approval */,
                                                        ),
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .textHead,
                                                                  fontSize: 14,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Container(
                                                        width: 0.0,
                                                        height: 0.0,
                                                        child: custom_widgets
                                                            .DriverApproveCheckCargo(
                                                          width: 0,
                                                          height: 0,
                                                          refreshAction:
                                                              () async {},
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                } else if (FFAppState()
                                                        .DriverStateCheckCargoNew ==
                                                    'on_hold') {
                                                  return Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '2503j0pt' /* Account is Hold */,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .headlineMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textHead,
                                                          fontSize: 14,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                  );
                                                } else {
                                                  return Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'guw7km36' /*  Account Rejected */,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .headlineMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textHead,
                                                          fontSize: 14,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                  );
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                if (FFAppState().isRide &&
                                    !FFAppState().rideNotAvaliable)
                                  Flexible(
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.5,
                                      decoration: BoxDecoration(),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 5.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Builder(
                                              builder: (context) {
                                                if (FFAppState()
                                                        .DriverStateCheckNew ==
                                                    'approved') {
                                                  return Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        0.4,
                                                    height: 40,
                                                    child: custom_widgets
                                                        .OnlineOffline(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.4,
                                                      height: 40,
                                                      refreshAction:
                                                          (status) async {
                                                        logFirebaseEvent(
                                                            'DASHBOARD_Container_32s90yed_CALLBACK');
                                                        logFirebaseEvent(
                                                            'OnlineOffline_action_block');
                                                        await action_blocks
                                                            .updateLicenseDate(
                                                                context);
                                                      },
                                                    ),
                                                  );
                                                } else if (FFAppState()
                                                        .DriverStateCheckNew ==
                                                    'new') {
                                                  return Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'kzv26n11' /* Wait for Approval */,
                                                          ),
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .headlineMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .textHead,
                                                                fontSize: 14,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: 0.0,
                                                        height: 0.0,
                                                        child: custom_widgets
                                                            .DriverApproveCheck(
                                                          width: 0,
                                                          height: 0,
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                } else if (FFAppState()
                                                        .DriverStateCheckNew ==
                                                    'on_hold') {
                                                  return Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'zoib6i4m' /* Account is Hold */,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .headlineMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textHead,
                                                          fontSize: 14,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                  );
                                                } else {
                                                  return Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '8c6suwje' /* Account Rejected */,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .headlineMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textHead,
                                                          fontSize: 14,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineMedium
                                                                  .fontStyle,
                                                        ),
                                                  );
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                Container(
                                  width: 0.0,
                                  height: 0.0,
                                  child: custom_widgets.AudioInitialize(
                                    width: 0,
                                    height: 0,
                                  ),
                                ),
                              ]
                                  .divide(SizedBox(width: 10.0))
                                  .addToStart(SizedBox(width: 15.0))
                                  .addToEnd(SizedBox(width: 15.0)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: MediaQuery.sizeOf(context).height * 0.8,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Builder(
                          builder: (context) {
                            if (!FFAppState().driverStatus &&
                                !FFAppState().drivercargostatus) {
                              return Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (FFAppState().isCargo &&
                                      !FFAppState().drivercargostatus)
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFF3C3C3C),
                                      ),
                                      child: Builder(
                                        builder: (context) {
                                          if (functions
                                                  .jsonToString(getJsonField(
                                                FFAppState().updateLicence,
                                                r'''$.status''',
                                              )) ==
                                              'valid') {
                                            return Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      12.0, 10.0, 12.0, 10.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    child: Image.asset(
                                                      'assets/images/Group_601.png',
                                                      fit: BoxFit.contain,
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'jyhlf20y' /* You are offline */,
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
                                                                    .white,
                                                                fontSize: 19,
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
                                                        Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'oita3dup' /* Go online to start accepting j... */,
                                                          ),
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .white,
                                                                fontSize: 12,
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
                                                      ],
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 10.0)),
                                              ),
                                            );
                                          } else {
                                            return Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      12.0, 10.0, 12.0, 10.0),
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
                                                      Text(
                                                        functions.jsonToString(
                                                                    getJsonField(
                                                                  FFAppState()
                                                                      .updateLicence,
                                                                  r'''$.status''',
                                                                )) ==
                                                                'expiring'
                                                            ? 'You License is expiring on ${functions.listDateFormate(getJsonField(
                                                                FFAppState()
                                                                    .updateLicence,
                                                                r'''$.date''',
                                                              ).toString())}'
                                                            : 'Your License in Expired',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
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
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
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
                                                      Icon(
                                                        Icons.warning_amber,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .tertiary,
                                                        size: 28,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  Expanded(
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width,
                                      height:
                                          MediaQuery.sizeOf(context).height *
                                              0.52,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: FlutterFlowGoogleMap(
                                        controller: _model.googleMapsController,
                                        onCameraIdle: (latLng) =>
                                            _model.googleMapsCenter = latLng,
                                        initialLocation: _model
                                                .googleMapsCenter ??=
                                            FFAppState().currentLocation != null
                                                ? FFAppState().currentLocation!
                                                : currentUserLocationValue!,
                                        markerColor: GoogleMarkerColor.violet,
                                        mapType: MapType.normal,
                                        style: GoogleMapStyle.standard,
                                        initialZoom: 14,
                                        allowInteraction: true,
                                        allowZoom: true,
                                        showZoomControls: false,
                                        showLocation: true,
                                        showCompass: false,
                                        showMapToolbar: false,
                                        showTraffic: false,
                                        centerMapOnMarkerTap: true,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 1.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(0.0),
                                          bottomRight: Radius.circular(0.0),
                                          topLeft: Radius.circular(0.0),
                                          topRight: Radius.circular(0.0),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(15.0),
                                        child: FutureBuilder<ApiCallResponse>(
                                          future: _model.offerImageList(
                                            requestFn: () => DriverAPIGroup
                                                .offerImageListCall
                                                .call(
                                              authToken: FFAppState().authtoken,
                                              userType: 'driver',
                                              graphurl:
                                                  FFAppConstants.graphqlurl,
                                            ),
                                          ),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 30,
                                                  height: 30,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .buttonGreen,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            final columnOfferImageListResponse =
                                                snapshot.data!;

                                            return SingleChildScrollView(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  if (DriverAPIGroup
                                                          .offerImageListCall
                                                          .offerImage(
                                                            columnOfferImageListResponse
                                                                .jsonBody,
                                                          )
                                                          ?.firstOrNull !=
                                                      null)
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0, 0, 0, 10),
                                                      child: Builder(
                                                        builder: (context) {
                                                          final offerCarousel =
                                                              DriverAPIGroup
                                                                      .offerImageListCall
                                                                      .offerImage(
                                                                        columnOfferImageListResponse
                                                                            .jsonBody,
                                                                      )
                                                                      ?.toList() ??
                                                                  [];

                                                          return Container(
                                                            width: MediaQuery
                                                                    .sizeOf(
                                                                        context)
                                                                .width,
                                                            height: 130,
                                                            child:
                                                                CarouselSlider
                                                                    .builder(
                                                              itemCount:
                                                                  offerCarousel
                                                                      .length,
                                                              itemBuilder: (context,
                                                                  offerCarouselIndex,
                                                                  _) {
                                                                final offerCarouselItem =
                                                                    offerCarousel[
                                                                        offerCarouselIndex];
                                                                return ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  child: Image
                                                                      .network(
                                                                    functions.imageConverterFAQ(
                                                                        valueOrDefault<int>(
                                                                          getJsonField(
                                                                            offerCarouselItem,
                                                                            r'''$.id''',
                                                                          ),
                                                                          0,
                                                                        ),
                                                                        'offer.image',
                                                                        FFAppConstants.weburl,
                                                                        'image')!,
                                                                    width: 300,
                                                                    height: 200,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                );
                                                              },
                                                              carouselController:
                                                                  _model.carouselController ??=
                                                                      CarouselSliderController(),
                                                              options:
                                                                  CarouselOptions(
                                                                initialPage: max(
                                                                    0,
                                                                    min(
                                                                        1,
                                                                        offerCarousel.length -
                                                                            1)),
                                                                viewportFraction:
                                                                    0.8,
                                                                disableCenter:
                                                                    true,
                                                                enlargeCenterPage:
                                                                    true,
                                                                enlargeFactor:
                                                                    0.25,
                                                                enableInfiniteScroll:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                autoPlay: true,
                                                                autoPlayAnimationDuration:
                                                                    Duration(
                                                                        milliseconds:
                                                                            800),
                                                                autoPlayInterval: Duration(
                                                                    milliseconds:
                                                                        (800 +
                                                                            4000)),
                                                                autoPlayCurve:
                                                                    Curves
                                                                        .linear,
                                                                pauseAutoPlayInFiniteScroll:
                                                                    true,
                                                                onPageChanged: (index,
                                                                        _) =>
                                                                    _model.carouselCurrentIndex =
                                                                        index,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Builder(
                                                        builder: (context) {
                                                          if (FFAppState()
                                                                  .DriverStateCheckCargoNew ==
                                                              'approved') {
                                                            return Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0,
                                                                          0,
                                                                          0,
                                                                          10),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      if (!FFAppState()
                                                                              .isRide &&
                                                                          !FFAppState()
                                                                              .rideNotAvaliable)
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
                                                                            logFirebaseEvent('DASHBOARD_PAGE_Column_wu28rmv8_ON_TAP');
                                                                            logFirebaseEvent('Column_navigate_to');

                                                                            context.pushNamed(
                                                                              DriverRegister2CargoWidget.routeName,
                                                                              queryParameters: {
                                                                                'rideorcargo': serializeParam(
                                                                                  'ride',
                                                                                  ParamType.String,
                                                                                ),
                                                                              }.withoutNulls,
                                                                            );
                                                                          },
                                                                          child:
                                                                              Column(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children:
                                                                                [
                                                                              Text(
                                                                                FFLocalizations.of(context).getText(
                                                                                  'a8nlz7vt' /* You are not register for ride ... */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.poppins(
                                                                                        fontWeight: FontWeight.w500,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      fontSize: 18.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w500,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              FFButtonWidget(
                                                                                onPressed: () async {
                                                                                  logFirebaseEvent('DASHBOARD_PAGE_GO_TO_REGISTER_BTN_ON_TAP');
                                                                                  logFirebaseEvent('Button_navigate_to');

                                                                                  context.pushNamed(
                                                                                    DriverRegister2CargoWidget.routeName,
                                                                                    queryParameters: {
                                                                                      'rideorcargo': serializeParam(
                                                                                        'ride',
                                                                                        ParamType.String,
                                                                                      ),
                                                                                    }.withoutNulls,
                                                                                  );
                                                                                },
                                                                                text: FFLocalizations.of(context).getText(
                                                                                  '24979qii' /* Go  to Register */,
                                                                                ),
                                                                                options: FFButtonOptions(
                                                                                  height: 40.0,
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                                                                                  iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                  color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                        font: GoogleFonts.poppins(
                                                                                          fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                        ),
                                                                                        color: Colors.white,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                      ),
                                                                                  elevation: 3.0,
                                                                                  borderSide: BorderSide(
                                                                                    color: Colors.transparent,
                                                                                    width: 1,
                                                                                  ),
                                                                                  borderRadius: BorderRadius.circular(8),
                                                                                ),
                                                                              ),
                                                                            ].divide(SizedBox(height: 10.0)),
                                                                          ),
                                                                        ),
                                                                      if (!FFAppState()
                                                                          .isCargo)
                                                                        Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children:
                                                                              [
                                                                            Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'k5esiljz' /* You are not register for cargo... */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.poppins(
                                                                                      fontWeight: FontWeight.w500,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    fontSize: 18.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w500,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                            FFButtonWidget(
                                                                              onPressed: () async {
                                                                                logFirebaseEvent('DASHBOARD_PAGE_GO_TO_REGISTER_BTN_ON_TAP');
                                                                                logFirebaseEvent('Button_navigate_to');

                                                                                context.pushNamed(
                                                                                  DriverRegister2CargoWidget.routeName,
                                                                                  queryParameters: {
                                                                                    'rideorcargo': serializeParam(
                                                                                      'cargo',
                                                                                      ParamType.String,
                                                                                    ),
                                                                                  }.withoutNulls,
                                                                                );
                                                                              },
                                                                              text: FFLocalizations.of(context).getText(
                                                                                'gsop5kan' /* Go  to Register */,
                                                                              ),
                                                                              options: FFButtonOptions(
                                                                                height: 40.0,
                                                                                padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                                                                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                      font: GoogleFonts.poppins(
                                                                                        fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                      ),
                                                                                      color: Colors.white,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                    ),
                                                                                elevation: 3.0,
                                                                                borderSide: BorderSide(
                                                                                  color: Colors.transparent,
                                                                                  width: 1,
                                                                                ),
                                                                                borderRadius: BorderRadius.circular(8),
                                                                              ),
                                                                            ),
                                                                          ].divide(SizedBox(height: 10.0)),
                                                                        ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0,
                                                                          10,
                                                                          0,
                                                                          0),
                                                                  child:
                                                                      Container(
                                                                    width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Color(
                                                                          0xFF282828),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              20),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              10.0),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        children:
                                                                            [
                                                                          Expanded(
                                                                            child:
                                                                                Container(
                                                                              width: MediaQuery.sizeOf(context).width * 0.333,
                                                                              height: 80.0,
                                                                              decoration: BoxDecoration(),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  Icon(
                                                                                    Icons.business_center,
                                                                                    color: FlutterFlowTheme.of(context).white,
                                                                                    size: 30,
                                                                                  ),
                                                                                  Text(
                                                                                    valueOrDefault<String>(
                                                                                      ((functions.jsonToInteger(getJsonField(
                                                                                                FFAppState().DriverIncome,
                                                                                                r'''$.count''',
                                                                                              ))!) +
                                                                                              (functions.jsonToInteger(getJsonField(
                                                                                                FFAppState().CargoIncome,
                                                                                                r'''$.count''',
                                                                                              ))!))
                                                                                          .toString(),
                                                                                      '0',
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FlutterFlowTheme.of(context).white,
                                                                                          fontSize: 15,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                  Text(
                                                                                    FFLocalizations.of(context).getText(
                                                                                      'xc44n8l3' /* Total Jobs */,
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FlutterFlowTheme.of(context).white,
                                                                                          fontSize: 11,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ].divide(SizedBox(height: 3.0)),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Container(
                                                                              width: MediaQuery.sizeOf(context).width * 0.333,
                                                                              height: 80.0,
                                                                              decoration: BoxDecoration(),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  Icon(
                                                                                    Icons.wallet,
                                                                                    color: FlutterFlowTheme.of(context).white,
                                                                                    size: 30,
                                                                                  ),
                                                                                  Text(
                                                                                    valueOrDefault<String>(
                                                                                      functions.amountSymbol(
                                                                                          valueOrDefault<String>(
                                                                                            ((functions.jsonToDouble(getJsonField(
                                                                                                      FFAppState().DriverIncome,
                                                                                                      r'''$.sum.price''',
                                                                                                    ))!) +
                                                                                                    (functions.jsonToDouble(getJsonField(
                                                                                                      FFAppState().CargoIncome,
                                                                                                      r'''$.sum.price''',
                                                                                                    ))!))
                                                                                                .toString(),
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
                                                                                          color: FlutterFlowTheme.of(context).white,
                                                                                          fontSize: 16,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          lineHeight: 1.5,
                                                                                        ),
                                                                                  ),
                                                                                  Text(
                                                                                    FFLocalizations.of(context).getText(
                                                                                      'ml86sa6d' /* Earned */,
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FlutterFlowTheme.of(context).white,
                                                                                          fontSize: 11,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ].divide(SizedBox(height: 3.0)),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 5.0)),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          } else {
                                                            return FutureBuilder<
                                                                ApiCallResponse>(
                                                              future: _model
                                                                  .driverDocumentRejectReason(
                                                                requestFn: () =>
                                                                    CargoGroup
                                                                        .driverDocumentRejectReasonCall
                                                                        .call(
                                                                  authToken:
                                                                      FFAppState()
                                                                          .authtoken,
                                                                  driverId:
                                                                      FFAppState()
                                                                          .DriverId,
                                                                  type: 'ride',
                                                                  graphurl:
                                                                      FFAppConstants
                                                                          .graphqlurl,
                                                                ),
                                                              )
                                                                  .then(
                                                                      (result) {
                                                                _model.apiRequestCompleted4 =
                                                                    true;
                                                                return result;
                                                              }),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width: 30,
                                                                      height:
                                                                          30,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .buttonGreen,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final containerDriverDocumentRejectReasonResponse =
                                                                    snapshot
                                                                        .data!;

                                                                return Container(
                                                                  width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width,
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
                                                                    children: [
                                                                      if (CargoGroup
                                                                              .driverDocumentRejectReasonCall
                                                                              .cancelReason(
                                                                                containerDriverDocumentRejectReasonResponse.jsonBody,
                                                                              )!
                                                                              .length >
                                                                          0)
                                                                        Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: [
                                                                            Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'cqhukwrq' /* Reason for reject Ride */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.poppins(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    fontSize: 16.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                                                                              child: Builder(
                                                                                builder: (context) {
                                                                                  final reason = CargoGroup.driverDocumentRejectReasonCall
                                                                                          .cancelReason(
                                                                                            containerDriverDocumentRejectReasonResponse.jsonBody,
                                                                                          )
                                                                                          ?.toList() ??
                                                                                      [];

                                                                                  return ListView.separated(
                                                                                    padding: EdgeInsets.fromLTRB(
                                                                                      0,
                                                                                      10,
                                                                                      0,
                                                                                      0,
                                                                                    ),
                                                                                    shrinkWrap: true,
                                                                                    scrollDirection: Axis.vertical,
                                                                                    itemCount: reason.length,
                                                                                    separatorBuilder: (_, __) => SizedBox(height: 13.0),
                                                                                    itemBuilder: (context, reasonIndex) {
                                                                                      final reasonItem = reason[reasonIndex];
                                                                                      return Column(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        children: [
                                                                                          Row(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                              Text(
                                                                                                '${(reasonIndex + 1).toString()})',
                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                      font: GoogleFonts.poppins(
                                                                                                        fontWeight: FontWeight.w600,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                      fontSize: 16.0,
                                                                                                      letterSpacing: 0.0,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                              ),
                                                                                              Expanded(
                                                                                                child: Text(
                                                                                                  valueOrDefault<String>(
                                                                                                    getJsonField(
                                                                                                      reasonItem,
                                                                                                      r'''$.reason''',
                                                                                                    )?.toString(),
                                                                                                    '-',
                                                                                                  ),
                                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                        font: GoogleFonts.poppins(
                                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                        ),
                                                                                                        fontSize: 15.0,
                                                                                                        letterSpacing: 0.0,
                                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                      ),
                                                                                                ),
                                                                                              ),
                                                                                            ].divide(SizedBox(width: 5.0)),
                                                                                          ),
                                                                                        ],
                                                                                      );
                                                                                    },
                                                                                  );
                                                                                },
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      Container(
                                                                        width:
                                                                            0,
                                                                        height:
                                                                            0,
                                                                        child: custom_widgets
                                                                            .ReasonForRejectListner(
                                                                          width:
                                                                              0,
                                                                          height:
                                                                              0,
                                                                          driverId:
                                                                              FFAppState().DriverId,
                                                                          type:
                                                                              'ride',
                                                                          refreshAction:
                                                                              () async {
                                                                            logFirebaseEvent('DASHBOARD_Container_qbkiinn0_CALLBACK');
                                                                            logFirebaseEvent('ReasonForRejectListner_refresh_database_');
                                                                            safeSetState(() {
                                                                              _model.clearDriverDocumentRejectReasonCache();
                                                                              _model.apiRequestCompleted4 = false;
                                                                            });
                                                                            await _model.waitForApiRequestCompleted4();
                                                                          },
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          }
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (FFAppState().driverStatus) {
                              return Builder(
                                builder: (context) {
                                  if (_model.pages == 1) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            width: double.infinity,
                                            height: MediaQuery.sizeOf(context)
                                                    .height *
                                                1.0,
                                            decoration: BoxDecoration(),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          15.0, 0.0, 0.0, 0.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'yati51lh' /* Ride Request List */,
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
                                                          fontSize: 20.0,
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
                                                Expanded(
                                                  child: Container(
                                                    width: double.infinity,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                    ),
                                                    child: Builder(
                                                      builder: (context) {
                                                        final bookingRequest =
                                                            FFAppState()
                                                                .bookingRequestList
                                                                .toList();
                                                        if (bookingRequest
                                                            .isEmpty) {
                                                          return Center(
                                                            child:
                                                                NewRequestWidget(),
                                                          );
                                                        }

                                                        return ListView
                                                            .separated(
                                                          padding: EdgeInsets
                                                              .fromLTRB(
                                                            0,
                                                            15,
                                                            0,
                                                            20,
                                                          ),
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          itemCount:
                                                              bookingRequest
                                                                  .length,
                                                          separatorBuilder: (_,
                                                                  __) =>
                                                              SizedBox(
                                                                  height: 10.0),
                                                          itemBuilder: (context,
                                                              bookingRequestIndex) {
                                                            final bookingRequestItem =
                                                                bookingRequest[
                                                                    bookingRequestIndex];
                                                            return Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          15,
                                                                          0,
                                                                          15,
                                                                          0),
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
                                                                onTap:
                                                                    () async {
                                                                  logFirebaseEvent(
                                                                      'DASHBOARD_PAGE_Container_gloebta8_ON_TAP');
                                                                  logFirebaseEvent(
                                                                      'Container_bottom_sheet');
                                                                  await showModalBottomSheet(
                                                                    isScrollControlled:
                                                                        true,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .transparent,
                                                                    enableDrag:
                                                                        false,
                                                                    useSafeArea:
                                                                        true,
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (context) {
                                                                      return WebViewAware(
                                                                        child:
                                                                            GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(context).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                MediaQuery.viewInsetsOf(context),
                                                                            child:
                                                                                NegotiationsWidget(
                                                                              id: getJsonField(
                                                                                bookingRequestItem,
                                                                                r'''$.vb_book_master.id''',
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  ).then((value) =>
                                                                      safeSetState(
                                                                          () {}));
                                                                },
                                                                child: Material(
                                                                  color: Colors
                                                                      .transparent,
                                                                  elevation: 2,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            11),
                                                                  ),
                                                                  child:
                                                                      Container(
                                                                    width: 100,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: valueOrDefault<
                                                                          Color>(
                                                                        functions.jsonToString(getJsonField(
                                                                                  bookingRequestItem,
                                                                                  r'''$.vb_book_master.special_booking''',
                                                                                )) ==
                                                                                'true'
                                                                            ? Color(0xC879C9FD)
                                                                            : FlutterFlowTheme.of(context).onboardImgBack,
                                                                        FlutterFlowTheme.of(context)
                                                                            .onboardImgBack,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              11),
                                                                      shape: BoxShape
                                                                          .rectangle,
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: functions.jsonToString(getJsonField(
                                                                                  bookingRequestItem,
                                                                                  r'''$.request_status''',
                                                                                )) ==
                                                                                'yes'
                                                                            ? FlutterFlowTheme.of(context).buttonGreen
                                                                            : Color(0x00000000),
                                                                        width:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              10.0),
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                0.0,
                                                                                0.0,
                                                                                5.0),
                                                                            child:
                                                                                Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Flexible(
                                                                                  child: Row(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Text(
                                                                                        valueOrDefault<String>(
                                                                                          functions.isNull(getJsonField(
                                                                                            bookingRequestItem,
                                                                                            r'''$.vb_book_master.user_master.user_seq''',
                                                                                          ).toString()),
                                                                                          '-',
                                                                                        ),
                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                              font: GoogleFonts.poppins(
                                                                                                fontWeight: FontWeight.w600,
                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                              ),
                                                                                              fontSize: 14.0,
                                                                                              letterSpacing: 0.0,
                                                                                              fontWeight: FontWeight.w600,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                      ),
                                                                                    ].divide(SizedBox(width: 6.0)),
                                                                                  ),
                                                                                ),
                                                                                Column(
                                                                                  mainAxisSize: MainAxisSize.min,
                                                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                                                  children: [
                                                                                    Text(
                                                                                      valueOrDefault<String>(
                                                                                        functions.amountSymbol(
                                                                                            getJsonField(
                                                                                              bookingRequestItem,
                                                                                              r'''$.vb_book_master.customer_offer''',
                                                                                            ).toString(),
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
                                                                                    Text(
                                                                                      '${getJsonField(
                                                                                        bookingRequestItem,
                                                                                        r'''$.km''',
                                                                                      ).toString()} KM (${valueOrDefault<String>(
                                                                                        getJsonField(
                                                                                          bookingRequestItem,
                                                                                          r'''$.eta''',
                                                                                        )?.toString(),
                                                                                        '-',
                                                                                      )} min)',
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            font: GoogleFonts.poppins(
                                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                            ),
                                                                                            color: FlutterFlowTheme.of(context).textHead,
                                                                                            fontSize: 12,
                                                                                            letterSpacing: 0.0,
                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                    ),
                                                                                  ].divide(SizedBox(height: 5.0)),
                                                                                ),
                                                                              ].divide(SizedBox(width: 5.0)),
                                                                            ),
                                                                          ),
                                                                          Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children:
                                                                                [
                                                                              Container(
                                                                                width: 20,
                                                                                height: 20,
                                                                                decoration: BoxDecoration(
                                                                                  color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                  shape: BoxShape.circle,
                                                                                ),
                                                                                child: Align(
                                                                                  alignment: AlignmentDirectional(0.0, 0.0),
                                                                                  child: Text(
                                                                                    FFLocalizations.of(context).getText(
                                                                                      'n0q2fbol' /* A */,
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FlutterFlowTheme.of(context).white,
                                                                                          fontSize: 12,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Expanded(
                                                                                child: Container(
                                                                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                  height: 70.0,
                                                                                  decoration: BoxDecoration(),
                                                                                  child: Text(
                                                                                    valueOrDefault<String>(
                                                                                      functions.isNull(getJsonField(
                                                                                        bookingRequestItem,
                                                                                        r'''$.vb_book_master.pickup_location''',
                                                                                      ).toString()),
                                                                                      '-',
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FontWeight.w500,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          fontSize: 12.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ].divide(SizedBox(width: 10.0)),
                                                                          ),
                                                                          StyledDivider(
                                                                            height:
                                                                                10,
                                                                            thickness:
                                                                                1,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).containerBorder,
                                                                            lineStyle:
                                                                                DividerLineStyle.dashed,
                                                                          ),
                                                                          Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children:
                                                                                [
                                                                              Container(
                                                                                width: 20,
                                                                                height: 20,
                                                                                decoration: BoxDecoration(
                                                                                  color: FlutterFlowTheme.of(context).locationRed,
                                                                                  shape: BoxShape.circle,
                                                                                ),
                                                                                child: Align(
                                                                                  alignment: AlignmentDirectional(0.0, 0.0),
                                                                                  child: Text(
                                                                                    FFLocalizations.of(context).getText(
                                                                                      'ylv2ygu6' /* B */,
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FlutterFlowTheme.of(context).white,
                                                                                          fontSize: 12,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Expanded(
                                                                                child: Container(
                                                                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                  height: 70.0,
                                                                                  decoration: BoxDecoration(),
                                                                                  child: Text(
                                                                                    valueOrDefault<String>(
                                                                                      functions.isNull(getJsonField(
                                                                                        bookingRequestItem,
                                                                                        r'''$.vb_book_master.drop_location''',
                                                                                      ).toString()),
                                                                                      '-',
                                                                                    ),
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FontWeight.w500,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          fontSize: 12.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ].divide(SizedBox(width: 10.0)),
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                5.0,
                                                                                0.0,
                                                                                0.0),
                                                                            child:
                                                                                Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.end,
                                                                              children: [
                                                                                FFButtonWidget(
                                                                                  onPressed: () async {
                                                                                    logFirebaseEvent('DASHBOARD_PAGE_ACCEPT_BTN_ON_TAP');
                                                                                    logFirebaseEvent('Button_backend_call');
                                                                                    _model.bookingAccept = await DriverAPIGroup.bettingAmountUpdateCall.call(
                                                                                      id: getJsonField(
                                                                                        bookingRequestItem,
                                                                                        r'''$.id''',
                                                                                      ),
                                                                                      amount: functions.jsonToDouble(getJsonField(
                                                                                        bookingRequestItem,
                                                                                        r'''$.vb_book_master.customer_offer''',
                                                                                      )),
                                                                                      authToken: FFAppState().authtoken,
                                                                                      graphurl: FFAppConstants.graphqlurl,
                                                                                    );

                                                                                    if ((_model.bookingAccept?.succeeded ?? true)) {
                                                                                      logFirebaseEvent('Button_bottom_sheet');
                                                                                      await showModalBottomSheet(
                                                                                        isScrollControlled: true,
                                                                                        backgroundColor: Colors.transparent,
                                                                                        enableDrag: false,
                                                                                        useSafeArea: true,
                                                                                        context: context,
                                                                                        builder: (context) {
                                                                                          return WebViewAware(
                                                                                            child: GestureDetector(
                                                                                              onTap: () {
                                                                                                FocusScope.of(context).unfocus();
                                                                                                FocusManager.instance.primaryFocus?.unfocus();
                                                                                              },
                                                                                              child: Padding(
                                                                                                padding: MediaQuery.viewInsetsOf(context),
                                                                                                child: NegotiationsWidget(
                                                                                                  id: getJsonField(
                                                                                                    bookingRequestItem,
                                                                                                    r'''$.vb_book_master.id''',
                                                                                                  ),
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          );
                                                                                        },
                                                                                      ).then((value) => safeSetState(() {}));
                                                                                    } else {
                                                                                      logFirebaseEvent('Button_custom_action');
                                                                                      await actions.showToastMessage(
                                                                                        context,
                                                                                        'Error While Accept',
                                                                                        'success',
                                                                                        5,
                                                                                      );
                                                                                    }

                                                                                    safeSetState(() {});
                                                                                  },
                                                                                  text: FFLocalizations.of(context).getText(
                                                                                    'hm7qn3vp' /* Accept */,
                                                                                  ),
                                                                                  options: FFButtonOptions(
                                                                                    height: 26.0,
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                                                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                    color: FlutterFlowTheme.of(context).locationGreen,
                                                                                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                          ),
                                                                                          color: Colors.white,
                                                                                          fontSize: 12,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                        ),
                                                                                    elevation: 0.0,
                                                                                    borderSide: BorderSide(
                                                                                      color: Colors.transparent,
                                                                                      width: 1,
                                                                                    ),
                                                                                    borderRadius: BorderRadius.circular(8),
                                                                                  ),
                                                                                ),
                                                                                FFButtonWidget(
                                                                                  onPressed: () async {
                                                                                    logFirebaseEvent('DASHBOARD_PAGE_IGNORE_BTN_ON_TAP');
                                                                                    var _shouldSetState = false;
                                                                                    logFirebaseEvent('Button_backend_call');
                                                                                    _model.ignore = await DriverAPIGroup.unlinkTrasactionIdCall.call(
                                                                                      authToken: FFAppState().authtoken,
                                                                                      tractionId: getJsonField(
                                                                                        bookingRequestItem,
                                                                                        r'''$.id''',
                                                                                      ),
                                                                                      graphurl: FFAppConstants.graphqlurl,
                                                                                    );

                                                                                    _shouldSetState = true;
                                                                                    if ((_model.ignore?.succeeded ?? true)) {
                                                                                      if (_shouldSetState) safeSetState(() {});
                                                                                      return;
                                                                                    }

                                                                                    if (_shouldSetState) safeSetState(() {});
                                                                                    return;
                                                                                    if (_shouldSetState) safeSetState(() {});
                                                                                  },
                                                                                  text: FFLocalizations.of(context).getText(
                                                                                    'guibnb0a' /* Ignore */,
                                                                                  ),
                                                                                  options: FFButtonOptions(
                                                                                    height: 26.0,
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                                                                                    iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                    color: FlutterFlowTheme.of(context).locationRed,
                                                                                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                          font: GoogleFonts.poppins(
                                                                                            fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                            fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                          ),
                                                                                          color: Colors.white,
                                                                                          fontSize: 12,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                        ),
                                                                                    elevation: 0.0,
                                                                                    borderSide: BorderSide(
                                                                                      color: Colors.transparent,
                                                                                      width: 1,
                                                                                    ),
                                                                                    borderRadius: BorderRadius.circular(8),
                                                                                  ),
                                                                                ),
                                                                              ].divide(SizedBox(width: 15.0)),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ].addToStart(
                                                  SizedBox(height: 15.0)),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 1.0),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                  .width,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 6,
                                                    color: Color(0x1B000000),
                                                    offset: Offset(
                                                      0,
                                                      0,
                                                    ),
                                                    spreadRadius: 2,
                                                  )
                                                ],
                                                borderRadius: BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(0),
                                                  bottomRight:
                                                      Radius.circular(0),
                                                  topLeft: Radius.circular(15),
                                                  topRight: Radius.circular(15),
                                                ),
                                              ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                15, 20, 20, 20),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        Stack(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  1.55, -3.0),
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0,
                                                                          6,
                                                                          0,
                                                                          0),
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
                                                                onTap:
                                                                    () async {
                                                                  logFirebaseEvent(
                                                                      'DASHBOARD_PAGE_Row_k0livb0m_ON_TAP');
                                                                  if (FFAppState()
                                                                      .driverStatus) {
                                                                    logFirebaseEvent(
                                                                        'Row_update_page_state');
                                                                    _model.pages =
                                                                        1;
                                                                    safeSetState(
                                                                        () {});
                                                                  } else {
                                                                    logFirebaseEvent(
                                                                        'Row_custom_action');
                                                                    await actions
                                                                        .showToastMessage(
                                                                      context,
                                                                      'No Ride While Offline',
                                                                      'error',
                                                                      5,
                                                                    );
                                                                  }
                                                                },
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Builder(
                                                                      builder:
                                                                          (context) {
                                                                        if (FFAppState().RideType ==
                                                                            'Bike') {
                                                                          return FaIcon(
                                                                            FontAwesomeIcons.motorcycle,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).buttonGreen,
                                                                            size:
                                                                                18,
                                                                          );
                                                                        } else if (FFAppState().RideType ==
                                                                            'Ride') {
                                                                          return FaIcon(
                                                                            FontAwesomeIcons.carAlt,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).buttonGreen,
                                                                            size:
                                                                                18,
                                                                          );
                                                                        } else {
                                                                          return Icon(
                                                                            Icons.electric_rickshaw_sharp,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).buttonGreen,
                                                                            size:
                                                                                22,
                                                                          );
                                                                        }
                                                                      },
                                                                    ),
                                                                    Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'qyz4yii2' /* Ride */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).buttonGreen,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          5.0)),
                                                                ),
                                                              ),
                                                            ),
                                                            if (FFAppState()
                                                                    .bookingRequestList
                                                                    .length >
                                                                0)
                                                              Container(
                                                                width: 20,
                                                                height: 20,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .chatRightBorder,
                                                                  shape: BoxShape
                                                                      .circle,
                                                                ),
                                                                child: Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    FFAppState()
                                                                        .bookingRequestList
                                                                        .length
                                                                        .toString(),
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
                                                                              12,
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
                                                          ],
                                                        ),
                                                        if (FFAppState()
                                                                .RideType ==
                                                            'Ride')
                                                          Stack(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    1.55, -3.0),
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0,
                                                                            6,
                                                                            0,
                                                                            0),
                                                                child: InkWell(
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
                                                                        'DASHBOARD_PAGE_Row_f98bwbq3_ON_TAP');
                                                                    if (FFAppState()
                                                                        .driverStatus) {
                                                                      logFirebaseEvent(
                                                                          'Row_update_page_state');
                                                                      _model.pages =
                                                                          3;
                                                                      safeSetState(
                                                                          () {});
                                                                    } else {
                                                                      logFirebaseEvent(
                                                                          'Row_custom_action');
                                                                      await actions
                                                                          .showToastMessage(
                                                                        context,
                                                                        'No Ride While Offline',
                                                                        'error',
                                                                        3,
                                                                      );
                                                                    }
                                                                  },
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      FaIcon(
                                                                        FontAwesomeIcons
                                                                            .carSide,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .navBarMenuColor,
                                                                        size:
                                                                            18,
                                                                      ),
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '0o3cy7lt' /* Outstation */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).navBarMenuColor,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            5)),
                                                                  ),
                                                                ),
                                                              ),
                                                              if (FFAppState()
                                                                      .bookingOutstationRequestList
                                                                      .length >
                                                                  0)
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0,
                                                                          0,
                                                                          12,
                                                                          0),
                                                                  child:
                                                                      Container(
                                                                    width: 20,
                                                                    height: 20,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .chatRightBorder,
                                                                      shape: BoxShape
                                                                          .circle,
                                                                    ),
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Text(
                                                                        FFAppState()
                                                                            .bookingOutstationRequestList
                                                                            .length
                                                                            .toString(),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).white,
                                                                              fontSize: 12,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  } else {
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            width: double.infinity,
                                            height: MediaQuery.sizeOf(context)
                                                    .height *
                                                1,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Expanded(
                                                  child: Builder(
                                                    builder: (context) {
                                                      if (FFAppState()
                                                          .OutstationUpdate) {
                                                        return Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          15,
                                                                          0,
                                                                          0,
                                                                          0),
                                                              child: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'qglktlst' /* Outstation Request List */,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize:
                                                                          20,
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
                                                            Expanded(
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Column(
                                                                  children: [
                                                                    Align(
                                                                      alignment:
                                                                          Alignment(
                                                                              0.0,
                                                                              0),
                                                                      child:
                                                                          TabBar(
                                                                        labelColor:
                                                                            FlutterFlowTheme.of(context).buttonGreen,
                                                                        unselectedLabelColor:
                                                                            FlutterFlowTheme.of(context).secondaryText,
                                                                        labelStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                              ),
                                                                              fontSize: 14.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                            ),
                                                                        unselectedLabelStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .override(
                                                                              font: GoogleFonts.poppins(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                              ),
                                                                              fontSize: 14.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                            ),
                                                                        indicatorColor:
                                                                            FlutterFlowTheme.of(context).buttonGreen,
                                                                        indicatorWeight:
                                                                            1,
                                                                        padding:
                                                                            EdgeInsets.all(10.0),
                                                                        tabs: [
                                                                          Tab(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              '99dy7l6n' /* NEW */,
                                                                            ),
                                                                          ),
                                                                          Tab(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              'bmwenhgb' /* SENT */,
                                                                            ),
                                                                          ),
                                                                          Tab(
                                                                            text:
                                                                                FFLocalizations.of(context).getText(
                                                                              'oxjokt4z' /* CONFIRM */,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                        controller:
                                                                            _model.tabBarController,
                                                                        onTap:
                                                                            (i) async {
                                                                          [
                                                                            () async {},
                                                                            () async {},
                                                                            () async {}
                                                                          ][i]();
                                                                        },
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          TabBarView(
                                                                        controller:
                                                                            _model.tabBarController,
                                                                        children: [
                                                                          FutureBuilder<
                                                                              ApiCallResponse>(
                                                                            future: _model
                                                                                .outstationBookinglist(
                                                                              requestFn: () => OutstationGroup.outstationBookingListCall.call(
                                                                                authToken: FFAppState().authtoken,
                                                                                cityId: getJsonField(
                                                                                  FFAppState().CityIDNAME,
                                                                                  r'''$.id''',
                                                                                ),
                                                                                driverIdNotIn: FFAppState().DriverId,
                                                                                graphurl: FFAppConstants.graphqlurl,
                                                                              ),
                                                                            )
                                                                                .then((result) {
                                                                              _model.apiRequestCompleted1 = true;
                                                                              return result;
                                                                            }),
                                                                            builder:
                                                                                (context, snapshot) {
                                                                              // Customize what your widget looks like when it's loading.
                                                                              if (!snapshot.hasData) {
                                                                                return Center(
                                                                                  child: SizedBox(
                                                                                    width: 30,
                                                                                    height: 30,
                                                                                    child: CircularProgressIndicator(
                                                                                      valueColor: AlwaysStoppedAnimation<Color>(
                                                                                        FlutterFlowTheme.of(context).buttonGreen,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              }
                                                                              final outstationOutstationBookingListResponse = snapshot.data!;

                                                                              return RefreshIndicator(
                                                                                key: Key('RefreshIndicator_9gn6ogtk'),
                                                                                color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                onRefresh: () async {
                                                                                  logFirebaseEvent('DASHBOARD_outstation_ON_PULL_TO_REFRESH');
                                                                                  logFirebaseEvent('outstation_refresh_database_request');
                                                                                  safeSetState(() {
                                                                                    _model.clearOutstationBookinglistCache();
                                                                                    _model.apiRequestCompleted1 = false;
                                                                                  });
                                                                                  await _model.waitForApiRequestCompleted1();
                                                                                },
                                                                                child: SingleChildScrollView(
                                                                                  physics: const AlwaysScrollableScrollPhysics(),
                                                                                  child: Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(20.0, 15.0, 20.0, 0.0),
                                                                                        child: InkWell(
                                                                                          splashColor: Colors.transparent,
                                                                                          focusColor: Colors.transparent,
                                                                                          hoverColor: Colors.transparent,
                                                                                          highlightColor: Colors.transparent,
                                                                                          onTap: () async {
                                                                                            logFirebaseEvent('DASHBOARD_PAGE_Container_69h8047k_ON_TAP');
                                                                                            logFirebaseEvent('Container_bottom_sheet');
                                                                                            await showModalBottomSheet(
                                                                                              isScrollControlled: true,
                                                                                              backgroundColor: Colors.transparent,
                                                                                              enableDrag: false,
                                                                                              useSafeArea: true,
                                                                                              context: context,
                                                                                              builder: (context) {
                                                                                                return WebViewAware(
                                                                                                  child: GestureDetector(
                                                                                                    onTap: () {
                                                                                                      FocusScope.of(context).unfocus();
                                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                                    },
                                                                                                    child: Padding(
                                                                                                      padding: MediaQuery.viewInsetsOf(context),
                                                                                                      child: OutstationCitySearchWidget(
                                                                                                        refresh: () async {
                                                                                                          logFirebaseEvent('_refresh_database_request');
                                                                                                          safeSetState(() {
                                                                                                            _model.clearOutstationBookinglistCache();
                                                                                                            _model.apiRequestCompleted1 = false;
                                                                                                          });
                                                                                                          await _model.waitForApiRequestCompleted1();
                                                                                                        },
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                );
                                                                                              },
                                                                                            ).then((value) => safeSetState(() {}));
                                                                                          },
                                                                                          child: Container(
                                                                                            width: MediaQuery.sizeOf(context).width,
                                                                                            decoration: BoxDecoration(
                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                              borderRadius: BorderRadius.circular(8),
                                                                                              border: Border.all(
                                                                                                color: FlutterFlowTheme.of(context).containerBorder,
                                                                                              ),
                                                                                            ),
                                                                                            child: Column(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              children: [
                                                                                                Padding(
                                                                                                  padding: EdgeInsets.all(10.0),
                                                                                                  child: Row(
                                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                    children: [
                                                                                                      Flexible(
                                                                                                        child: Padding(
                                                                                                          padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                                                                                                          child: Text(
                                                                                                            getJsonField(
                                                                                                              FFAppState().CityIDNAME,
                                                                                                              r'''$.city_name''',
                                                                                                            ).toString(),
                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                  font: GoogleFonts.poppins(
                                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                  ),
                                                                                                                  letterSpacing: 0.0,
                                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      ),
                                                                                                      Icon(
                                                                                                        Icons.arrow_drop_down_sharp,
                                                                                                        color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                        size: 28,
                                                                                                      ),
                                                                                                    ],
                                                                                                  ),
                                                                                                ),
                                                                                                Container(
                                                                                                  width: 0.0,
                                                                                                  height: 0.0,
                                                                                                  child: custom_widgets.Outstationlist(
                                                                                                    width: 0,
                                                                                                    height: 0,
                                                                                                    driverId: FFAppState().DriverId,
                                                                                                    cityId: getJsonField(
                                                                                                      FFAppState().CityIDNAME,
                                                                                                      r'''$.id''',
                                                                                                    ),
                                                                                                    booktypeId: FFAppState().RideTypeBookingId,
                                                                                                    refreshAction: () async {
                                                                                                      logFirebaseEvent('DASHBOARD_Container_e26vhufn_CALLBACK');
                                                                                                      logFirebaseEvent('Outstationlist_refresh_database_request');
                                                                                                      safeSetState(() {
                                                                                                        _model.clearOutstationBookinglistCache();
                                                                                                        _model.apiRequestCompleted1 = false;
                                                                                                      });
                                                                                                      await _model.waitForApiRequestCompleted1();
                                                                                                    },
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                                                                                        child: Builder(
                                                                                          builder: (context) {
                                                                                            final outstationList = OutstationGroup.outstationBookingListCall
                                                                                                    .outstationList(
                                                                                                      outstationOutstationBookingListResponse.jsonBody,
                                                                                                    )
                                                                                                    ?.toList() ??
                                                                                                [];
                                                                                            if (outstationList.isEmpty) {
                                                                                              return Center(
                                                                                                child: Image.asset(
                                                                                                  'assets/images/hIe8Ns0ZnU.png',
                                                                                                  width: MediaQuery.sizeOf(context).width,
                                                                                                  fit: BoxFit.contain,
                                                                                                ),
                                                                                              );
                                                                                            }

                                                                                            return Column(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              children: List.generate(outstationList.length, (outstationListIndex) {
                                                                                                final outstationListItem = outstationList[outstationListIndex];
                                                                                                return InkWell(
                                                                                                  splashColor: Colors.transparent,
                                                                                                  focusColor: Colors.transparent,
                                                                                                  hoverColor: Colors.transparent,
                                                                                                  highlightColor: Colors.transparent,
                                                                                                  onTap: () async {
                                                                                                    logFirebaseEvent('DASHBOARD_PAGE_Container_2grm8pss_ON_TAP');
                                                                                                    logFirebaseEvent('Container_bottom_sheet');
                                                                                                    await showModalBottomSheet(
                                                                                                      isScrollControlled: true,
                                                                                                      backgroundColor: Colors.transparent,
                                                                                                      enableDrag: false,
                                                                                                      useSafeArea: true,
                                                                                                      context: context,
                                                                                                      builder: (context) {
                                                                                                        return WebViewAware(
                                                                                                          child: GestureDetector(
                                                                                                            onTap: () {
                                                                                                              FocusScope.of(context).unfocus();
                                                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                                                            },
                                                                                                            child: Padding(
                                                                                                              padding: MediaQuery.viewInsetsOf(context),
                                                                                                              child: OutstationNegotiationWidget(
                                                                                                                bookingId: getJsonField(
                                                                                                                  outstationListItem,
                                                                                                                  r'''$.id''',
                                                                                                                ),
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        );
                                                                                                      },
                                                                                                    ).then((value) => safeSetState(() {}));
                                                                                                  },
                                                                                                  child: Container(
                                                                                                    width: MediaQuery.sizeOf(context).width,
                                                                                                    decoration: BoxDecoration(
                                                                                                      color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                      borderRadius: BorderRadius.circular(8),
                                                                                                      border: Border.all(
                                                                                                        color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                        width: 1,
                                                                                                      ),
                                                                                                    ),
                                                                                                    child: Padding(
                                                                                                      padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                                                                                                      child: Column(
                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                        children: [
                                                                                                          Padding(
                                                                                                            padding: EdgeInsetsDirectional.fromSTEB(10.0, 10.0, 10.0, 0.0),
                                                                                                            child: Row(
                                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                                                                              children: [
                                                                                                                Text(
                                                                                                                  valueOrDefault<String>(
                                                                                                                    functions.amountSymbol(
                                                                                                                        getJsonField(
                                                                                                                          outstationListItem,
                                                                                                                          r'''$.customer_offer_price''',
                                                                                                                        ).toString(),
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
                                                                                                                Expanded(
                                                                                                                  child: Column(
                                                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                    children: [
                                                                                                                      Text(
                                                                                                                        valueOrDefault<String>(
                                                                                                                          getJsonField(
                                                                                                                            outstationListItem,
                                                                                                                            r'''$.vehicle_category.category_name''',
                                                                                                                          )?.toString(),
                                                                                                                          '-',
                                                                                                                        ),
                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                              fontSize: 13.0,
                                                                                                                              letterSpacing: 0.0,
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                      ),
                                                                                                                      Text(
                                                                                                                        valueOrDefault<String>(
                                                                                                                          functions.changeLowerCaseToFirstLetterUpperCase(getJsonField(
                                                                                                                            outstationListItem,
                                                                                                                            r'''$.trip_type''',
                                                                                                                          ).toString()),
                                                                                                                          '-',
                                                                                                                        ),
                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                              color: FlutterFlowTheme.of(context).textColor5A5A5A,
                                                                                                                              fontSize: 14,
                                                                                                                              letterSpacing: 0.0,
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                      ),
                                                                                                                    ].divide(SizedBox(height: 5.0)),
                                                                                                                  ),
                                                                                                                ),
                                                                                                                ClipRRect(
                                                                                                                  borderRadius: BorderRadius.circular(8),
                                                                                                                  child: Image.network(
                                                                                                                    functions.imageConverterFAQ(
                                                                                                                        getJsonField(
                                                                                                                          outstationListItem,
                                                                                                                          r'''$.vehicle_category.id''',
                                                                                                                        ),
                                                                                                                        'vehicle.category',
                                                                                                                        FFAppConstants.weburl,
                                                                                                                        'image')!,
                                                                                                                    width: 40,
                                                                                                                    height: 40,
                                                                                                                    fit: BoxFit.contain,
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ].divide(SizedBox(width: 8.0)),
                                                                                                            ),
                                                                                                          ),
                                                                                                          Divider(
                                                                                                            thickness: 1,
                                                                                                            color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                          ),
                                                                                                          Padding(
                                                                                                            padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                            child: Row(
                                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                                              children: [
                                                                                                                Expanded(
                                                                                                                  child: Row(
                                                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                                                    children: [
                                                                                                                      Text(
                                                                                                                        FFLocalizations.of(context).getText(
                                                                                                                          '4sb7etxk' /* Base Fare :  */,
                                                                                                                        ),
                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                              fontSize: 12.0,
                                                                                                                              letterSpacing: 0.0,
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                      ),
                                                                                                                      Expanded(
                                                                                                                        child: Text(
                                                                                                                          valueOrDefault<String>(
                                                                                                                            functions.amountSymbol(
                                                                                                                                getJsonField(
                                                                                                                                  outstationListItem,
                                                                                                                                  r'''$.base_fare''',
                                                                                                                                ).toString(),
                                                                                                                                FFAppState().amountsymbol),
                                                                                                                            '-',
                                                                                                                          ),
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                font: GoogleFonts.roboto(
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                                fontSize: 12.0,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    ],
                                                                                                                  ),
                                                                                                                ),
                                                                                                                Row(
                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                                                                                  children: [
                                                                                                                    Text(
                                                                                                                      FFLocalizations.of(context).getText(
                                                                                                                        'pg6dxvzk' /* Seq :  */,
                                                                                                                      ),
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            font: GoogleFonts.poppins(
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                            fontSize: 12.0,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                    Text(
                                                                                                                      valueOrDefault<String>(
                                                                                                                        getJsonField(
                                                                                                                          outstationListItem,
                                                                                                                          r'''$.out_seq''',
                                                                                                                        )?.toString(),
                                                                                                                        '-',
                                                                                                                      ),
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            font: GoogleFonts.poppins(
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                            fontSize: 12.0,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                  ],
                                                                                                                ),
                                                                                                              ].divide(SizedBox(width: 10.0)),
                                                                                                            ),
                                                                                                          ),
                                                                                                          Divider(
                                                                                                            thickness: 1,
                                                                                                            color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                          ),
                                                                                                          Builder(
                                                                                                            builder: (context) {
                                                                                                              if (functions.jsonToString(getJsonField(
                                                                                                                    outstationListItem,
                                                                                                                    r'''$.trip_type''',
                                                                                                                  )) ==
                                                                                                                  'round') {
                                                                                                                return Padding(
                                                                                                                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                  child: Row(
                                                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                                                    children: [
                                                                                                                      Icon(
                                                                                                                        Icons.date_range_sharp,
                                                                                                                        color: FlutterFlowTheme.of(context).textHead,
                                                                                                                        size: 20,
                                                                                                                      ),
                                                                                                                      Expanded(
                                                                                                                        child: Column(
                                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                          children: [
                                                                                                                            RichText(
                                                                                                                              textScaler: MediaQuery.of(context).textScaler,
                                                                                                                              text: TextSpan(
                                                                                                                                children: [
                                                                                                                                  TextSpan(
                                                                                                                                    text: valueOrDefault<String>(
                                                                                                                                      functions.dateTimeFormat(getJsonField(
                                                                                                                                        outstationListItem,
                                                                                                                                        r'''$.leave_on''',
                                                                                                                                      ).toString()),
                                                                                                                                      '-',
                                                                                                                                    ),
                                                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                          font: GoogleFonts.poppins(
                                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                          ),
                                                                                                                                          color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                          fontSize: 11,
                                                                                                                                          letterSpacing: 0.0,
                                                                                                                                          fontWeight: FontWeight.w500,
                                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                        ),
                                                                                                                                  ),
                                                                                                                                  TextSpan(
                                                                                                                                    text: FFLocalizations.of(context).getText(
                                                                                                                                      '4ky33mlw' /*  /  */,
                                                                                                                                    ),
                                                                                                                                    style: TextStyle(),
                                                                                                                                  ),
                                                                                                                                  TextSpan(
                                                                                                                                    text: valueOrDefault<String>(
                                                                                                                                      functions.dateTimeFormat(getJsonField(
                                                                                                                                        outstationListItem,
                                                                                                                                        r'''$.return_by''',
                                                                                                                                      ).toString()),
                                                                                                                                      '-',
                                                                                                                                    ),
                                                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                          font: GoogleFonts.poppins(
                                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                          ),
                                                                                                                                          fontSize: 11.0,
                                                                                                                                          letterSpacing: 0.0,
                                                                                                                                          fontWeight: FontWeight.w500,
                                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                        ),
                                                                                                                                  )
                                                                                                                                ],
                                                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                      font: GoogleFonts.poppins(
                                                                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                      ),
                                                                                                                                      letterSpacing: 0.0,
                                                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                              ),
                                                                                                                            ),
                                                                                                                            Text(
                                                                                                                              valueOrDefault<String>(
                                                                                                                                getJsonField(
                                                                                                                                  outstationListItem,
                                                                                                                                  r'''$.total_hours''',
                                                                                                                                )?.toString(),
                                                                                                                                '-',
                                                                                                                              ),
                                                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                    font: GoogleFonts.poppins(
                                                                                                                                      fontWeight: FontWeight.w500,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                                    fontSize: 11.0,
                                                                                                                                    letterSpacing: 0.0,
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                            ),
                                                                                                                          ],
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    ].divide(SizedBox(width: 15.0)),
                                                                                                                  ),
                                                                                                                );
                                                                                                              } else {
                                                                                                                return Padding(
                                                                                                                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                  child: Row(
                                                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                                                    children: [
                                                                                                                      Icon(
                                                                                                                        Icons.date_range_sharp,
                                                                                                                        color: FlutterFlowTheme.of(context).textHead,
                                                                                                                        size: 20,
                                                                                                                      ),
                                                                                                                      Expanded(
                                                                                                                        child: Column(
                                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                          children: [
                                                                                                                            RichText(
                                                                                                                              textScaler: MediaQuery.of(context).textScaler,
                                                                                                                              text: TextSpan(
                                                                                                                                children: [
                                                                                                                                  TextSpan(
                                                                                                                                    text: valueOrDefault<String>(
                                                                                                                                      functions.dateTimeFormat(getJsonField(
                                                                                                                                        outstationListItem,
                                                                                                                                        r'''$.leave_on''',
                                                                                                                                      ).toString()),
                                                                                                                                      '-',
                                                                                                                                    ),
                                                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                          font: GoogleFonts.poppins(
                                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                          ),
                                                                                                                                          color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                          fontSize: 11,
                                                                                                                                          letterSpacing: 0.0,
                                                                                                                                          fontWeight: FontWeight.w500,
                                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                        ),
                                                                                                                                  )
                                                                                                                                ],
                                                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                      font: GoogleFonts.poppins(
                                                                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                      ),
                                                                                                                                      letterSpacing: 0.0,
                                                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                              ),
                                                                                                                            ),
                                                                                                                          ],
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    ].divide(SizedBox(width: 15.0)),
                                                                                                                  ),
                                                                                                                );
                                                                                                              }
                                                                                                            },
                                                                                                          ),
                                                                                                          Divider(
                                                                                                            thickness: 1,
                                                                                                            color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                          ),
                                                                                                          Padding(
                                                                                                            padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                            child: Row(
                                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                                              children: [
                                                                                                                Container(
                                                                                                                  width: 20,
                                                                                                                  height: 20,
                                                                                                                  decoration: BoxDecoration(
                                                                                                                    color: FlutterFlowTheme.of(context).tertiary,
                                                                                                                    shape: BoxShape.circle,
                                                                                                                  ),
                                                                                                                  child: Align(
                                                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                    child: Text(
                                                                                                                      FFLocalizations.of(context).getText(
                                                                                                                        'pigvrgnx' /* A */,
                                                                                                                      ),
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            font: GoogleFonts.poppins(
                                                                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                            color: FlutterFlowTheme.of(context).white,
                                                                                                                            fontSize: 11,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                                Expanded(
                                                                                                                  child: Text(
                                                                                                                    valueOrDefault<String>(
                                                                                                                      getJsonField(
                                                                                                                        outstationListItem,
                                                                                                                        r'''$.pickup_location''',
                                                                                                                      )?.toString(),
                                                                                                                      '-',
                                                                                                                    ),
                                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                          font: GoogleFonts.poppins(
                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                          ),
                                                                                                                          fontSize: 11.0,
                                                                                                                          letterSpacing: 0.0,
                                                                                                                          fontWeight: FontWeight.w500,
                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                        ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ].divide(SizedBox(width: 15.0)),
                                                                                                            ),
                                                                                                          ),
                                                                                                          Divider(
                                                                                                            thickness: 1,
                                                                                                            color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                          ),
                                                                                                          Padding(
                                                                                                            padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                            child: Row(
                                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                                              children: [
                                                                                                                Container(
                                                                                                                  width: 20,
                                                                                                                  height: 20,
                                                                                                                  decoration: BoxDecoration(
                                                                                                                    color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                                                    shape: BoxShape.circle,
                                                                                                                  ),
                                                                                                                  child: Align(
                                                                                                                    alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                    child: Text(
                                                                                                                      FFLocalizations.of(context).getText(
                                                                                                                        'zbt56fd3' /* B */,
                                                                                                                      ),
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            font: GoogleFonts.poppins(
                                                                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                            color: FlutterFlowTheme.of(context).white,
                                                                                                                            fontSize: 11,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                                Expanded(
                                                                                                                  child: Text(
                                                                                                                    valueOrDefault<String>(
                                                                                                                      getJsonField(
                                                                                                                        outstationListItem,
                                                                                                                        r'''$.drop_location''',
                                                                                                                      )?.toString(),
                                                                                                                      '-',
                                                                                                                    ),
                                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                          font: GoogleFonts.poppins(
                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                          ),
                                                                                                                          fontSize: 11.0,
                                                                                                                          letterSpacing: 0.0,
                                                                                                                          fontWeight: FontWeight.w500,
                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                        ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ].divide(SizedBox(width: 15.0)),
                                                                                                            ),
                                                                                                          ),
                                                                                                        ],
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                );
                                                                                              }).divide(SizedBox(height: 15.0)).addToStart(SizedBox(height: 15.0)).addToEnd(SizedBox(height: 15.0)),
                                                                                            );
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ),
                                                                          FutureBuilder<
                                                                              ApiCallResponse>(
                                                                            future: _model
                                                                                .outstationSendList(
                                                                              requestFn: () => OutstationGroup.outstationSendListCall.call(
                                                                                authToken: FFAppState().authtoken,
                                                                                driverId: FFAppState().DriverId,
                                                                                graphurl: FFAppConstants.graphqlurl,
                                                                              ),
                                                                            )
                                                                                .then((result) {
                                                                              _model.apiRequestCompleted2 = true;
                                                                              return result;
                                                                            }),
                                                                            builder:
                                                                                (context, snapshot) {
                                                                              // Customize what your widget looks like when it's loading.
                                                                              if (!snapshot.hasData) {
                                                                                return Center(
                                                                                  child: SizedBox(
                                                                                    width: 30,
                                                                                    height: 30,
                                                                                    child: CircularProgressIndicator(
                                                                                      valueColor: AlwaysStoppedAnimation<Color>(
                                                                                        FlutterFlowTheme.of(context).buttonGreen,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              }
                                                                              final outstationSentOutstationSendListResponse = snapshot.data!;

                                                                              return InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  logFirebaseEvent('DASHBOARD_PAGE_outstationSent_ON_TAP');
                                                                                  logFirebaseEvent('outstationSent_refresh_database_request');
                                                                                  safeSetState(() {
                                                                                    _model.clearOutstationSendListCache();
                                                                                    _model.apiRequestCompleted2 = false;
                                                                                  });
                                                                                  await _model.waitForApiRequestCompleted2();
                                                                                },
                                                                                child: SingleChildScrollView(
                                                                                  child: Column(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      Container(
                                                                                        width: 0.0,
                                                                                        height: 0.0,
                                                                                        child: custom_widgets.Outstationrequestsent(
                                                                                          width: 0,
                                                                                          height: 0,
                                                                                          driverId: FFAppState().DriverId,
                                                                                          refreshAction: () async {
                                                                                            logFirebaseEvent('DASHBOARD_Container_1ucbnpcc_CALLBACK');
                                                                                            logFirebaseEvent('Outstationrequestsent_refresh_database_r');
                                                                                            safeSetState(() {
                                                                                              _model.clearOutstationSendListCache();
                                                                                              _model.apiRequestCompleted2 = false;
                                                                                            });
                                                                                            await _model.waitForApiRequestCompleted2();
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding: EdgeInsets.all(20.0),
                                                                                        child: Builder(
                                                                                          builder: (context) {
                                                                                            final outstationSentList = OutstationGroup.outstationSendListCall
                                                                                                    .outstationSendList(
                                                                                                      outstationSentOutstationSendListResponse.jsonBody,
                                                                                                    )
                                                                                                    ?.toList() ??
                                                                                                [];
                                                                                            if (outstationSentList.isEmpty) {
                                                                                              return Center(
                                                                                                child: Image.asset(
                                                                                                  'assets/images/hIe8Ns0ZnU.png',
                                                                                                  width: MediaQuery.sizeOf(context).width,
                                                                                                  fit: BoxFit.contain,
                                                                                                ),
                                                                                              );
                                                                                            }

                                                                                            return Column(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              children: List.generate(outstationSentList.length, (outstationSentListIndex) {
                                                                                                final outstationSentListItem = outstationSentList[outstationSentListIndex];
                                                                                                return Stack(
                                                                                                  children: [
                                                                                                    InkWell(
                                                                                                      splashColor: Colors.transparent,
                                                                                                      focusColor: Colors.transparent,
                                                                                                      hoverColor: Colors.transparent,
                                                                                                      highlightColor: Colors.transparent,
                                                                                                      onTap: () async {
                                                                                                        logFirebaseEvent('DASHBOARD_PAGE_Container_b0vnvbed_ON_TAP');
                                                                                                        logFirebaseEvent('Container_bottom_sheet');
                                                                                                        await showModalBottomSheet(
                                                                                                          isScrollControlled: true,
                                                                                                          backgroundColor: Colors.transparent,
                                                                                                          enableDrag: false,
                                                                                                          useSafeArea: true,
                                                                                                          context: context,
                                                                                                          builder: (context) {
                                                                                                            return WebViewAware(
                                                                                                              child: GestureDetector(
                                                                                                                onTap: () {
                                                                                                                  FocusScope.of(context).unfocus();
                                                                                                                  FocusManager.instance.primaryFocus?.unfocus();
                                                                                                                },
                                                                                                                child: Padding(
                                                                                                                  padding: MediaQuery.viewInsetsOf(context),
                                                                                                                  child: OutstationNegotiationWidget(
                                                                                                                    bookingId: getJsonField(
                                                                                                                      outstationSentListItem,
                                                                                                                      r'''$.id''',
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ),
                                                                                                              ),
                                                                                                            );
                                                                                                          },
                                                                                                        ).then((value) => safeSetState(() {}));
                                                                                                      },
                                                                                                      child: Container(
                                                                                                        width: MediaQuery.sizeOf(context).width,
                                                                                                        decoration: BoxDecoration(
                                                                                                          color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                          borderRadius: BorderRadius.circular(8),
                                                                                                          border: Border.all(
                                                                                                            color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                            width: 1,
                                                                                                          ),
                                                                                                        ),
                                                                                                        child: Padding(
                                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                                                                                                          child: Column(
                                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                            children: [
                                                                                                              Row(
                                                                                                                mainAxisSize: MainAxisSize.max,
                                                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                                                children: [
                                                                                                                  Expanded(
                                                                                                                    child: Column(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                      children: [
                                                                                                                        Text(
                                                                                                                          valueOrDefault<String>(
                                                                                                                            functions.amountSymbol(
                                                                                                                                getJsonField(
                                                                                                                                  outstationSentListItem,
                                                                                                                                  r'''$.customer_offer_price''',
                                                                                                                                ).toString(),
                                                                                                                                FFAppState().amountsymbol),
                                                                                                                            '-',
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
                                                                                                                        Text(
                                                                                                                          valueOrDefault<String>(
                                                                                                                            functions.changeLowerCaseToFirstLetterUpperCase(getJsonField(
                                                                                                                              outstationSentListItem,
                                                                                                                              r'''$.trip_type''',
                                                                                                                            ).toString()),
                                                                                                                            '-',
                                                                                                                          ),
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                font: GoogleFonts.poppins(
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                                color: FlutterFlowTheme.of(context).textColor5A5A5A,
                                                                                                                                fontSize: 14,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                      ].divide(SizedBox(height: 5.0)),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                  ClipRRect(
                                                                                                                    borderRadius: BorderRadius.circular(8),
                                                                                                                    child: Image.network(
                                                                                                                      functions.imageConverterFAQ(
                                                                                                                          getJsonField(
                                                                                                                            outstationSentListItem,
                                                                                                                            r'''$.vehicle_category.id''',
                                                                                                                          ),
                                                                                                                          'vehicle.category',
                                                                                                                          FFAppConstants.weburl,
                                                                                                                          'image')!,
                                                                                                                      width: 40,
                                                                                                                      height: 40,
                                                                                                                      fit: BoxFit.contain,
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ].divide(SizedBox(width: 10.0)).addToStart(SizedBox(width: 10.0)).addToEnd(SizedBox(width: 10.0)),
                                                                                                              ),
                                                                                                              Divider(
                                                                                                                thickness: 1,
                                                                                                                color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                              ),
                                                                                                              Padding(
                                                                                                                padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                child: Row(
                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                  children: [
                                                                                                                    Expanded(
                                                                                                                      child: Row(
                                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                                        children: [
                                                                                                                          Text(
                                                                                                                            FFLocalizations.of(context).getText(
                                                                                                                              '17qpg4sx' /* Base Fare :  */,
                                                                                                                            ),
                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                  font: GoogleFonts.poppins(
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                                  fontSize: 12.0,
                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                          ),
                                                                                                                          Expanded(
                                                                                                                            child: Text(
                                                                                                                              valueOrDefault<String>(
                                                                                                                                functions.amountSymbol(
                                                                                                                                    getJsonField(
                                                                                                                                      outstationSentListItem,
                                                                                                                                      r'''$.base_fare''',
                                                                                                                                    ).toString(),
                                                                                                                                    FFAppState().amountsymbol),
                                                                                                                                '-',
                                                                                                                              ),
                                                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                    font: GoogleFonts.roboto(
                                                                                                                                      fontWeight: FontWeight.w500,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                                    fontSize: 12.0,
                                                                                                                                    letterSpacing: 0.0,
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                            ),
                                                                                                                          ),
                                                                                                                        ],
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                    Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                                                                                      children: [
                                                                                                                        Text(
                                                                                                                          FFLocalizations.of(context).getText(
                                                                                                                            '4k74078i' /* Seq :  */,
                                                                                                                          ),
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                font: GoogleFonts.poppins(
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                                fontSize: 12.0,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                        Text(
                                                                                                                          valueOrDefault<String>(
                                                                                                                            getJsonField(
                                                                                                                              outstationSentListItem,
                                                                                                                              r'''$.out_seq''',
                                                                                                                            )?.toString(),
                                                                                                                            '-',
                                                                                                                          ),
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                font: GoogleFonts.poppins(
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                                fontSize: 12.0,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                      ],
                                                                                                                    ),
                                                                                                                  ].divide(SizedBox(width: 10.0)),
                                                                                                                ),
                                                                                                              ),
                                                                                                              Divider(
                                                                                                                thickness: 1,
                                                                                                                color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                              ),
                                                                                                              Builder(
                                                                                                                builder: (context) {
                                                                                                                  if (functions.jsonToString(getJsonField(
                                                                                                                        outstationSentListItem,
                                                                                                                        r'''$.trip_type''',
                                                                                                                      )) ==
                                                                                                                      'round') {
                                                                                                                    return Padding(
                                                                                                                      padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                      child: Row(
                                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                                        children: [
                                                                                                                          Icon(
                                                                                                                            Icons.date_range_sharp,
                                                                                                                            color: FlutterFlowTheme.of(context).textHead,
                                                                                                                            size: 20,
                                                                                                                          ),
                                                                                                                          Expanded(
                                                                                                                            child: Column(
                                                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                              children: [
                                                                                                                                RichText(
                                                                                                                                  textScaler: MediaQuery.of(context).textScaler,
                                                                                                                                  text: TextSpan(
                                                                                                                                    children: [
                                                                                                                                      TextSpan(
                                                                                                                                        text: valueOrDefault<String>(
                                                                                                                                          functions.dateTimeFormat(getJsonField(
                                                                                                                                            outstationSentListItem,
                                                                                                                                            r'''$.leave_on''',
                                                                                                                                          ).toString()),
                                                                                                                                          '-',
                                                                                                                                        ),
                                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                              ),
                                                                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                              fontSize: 11,
                                                                                                                                              letterSpacing: 0.0,
                                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                            ),
                                                                                                                                      ),
                                                                                                                                      TextSpan(
                                                                                                                                        text: FFLocalizations.of(context).getText(
                                                                                                                                          'qd19sqgl' /*  /  */,
                                                                                                                                        ),
                                                                                                                                        style: TextStyle(),
                                                                                                                                      ),
                                                                                                                                      TextSpan(
                                                                                                                                        text: valueOrDefault<String>(
                                                                                                                                          functions.dateTimeFormat(getJsonField(
                                                                                                                                            outstationSentListItem,
                                                                                                                                            r'''$.return_by''',
                                                                                                                                          ).toString()),
                                                                                                                                          '-',
                                                                                                                                        ),
                                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                              ),
                                                                                                                                              fontSize: 11.0,
                                                                                                                                              letterSpacing: 0.0,
                                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                            ),
                                                                                                                                      )
                                                                                                                                    ],
                                                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                          font: GoogleFonts.poppins(
                                                                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                          ),
                                                                                                                                          letterSpacing: 0.0,
                                                                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                        ),
                                                                                                                                  ),
                                                                                                                                ),
                                                                                                                                Text(
                                                                                                                                  valueOrDefault<String>(
                                                                                                                                    getJsonField(
                                                                                                                                      outstationSentListItem,
                                                                                                                                      r'''$.total_hours''',
                                                                                                                                    )?.toString(),
                                                                                                                                    '-',
                                                                                                                                  ),
                                                                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                        font: GoogleFonts.poppins(
                                                                                                                                          fontWeight: FontWeight.w500,
                                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                        ),
                                                                                                                                        fontSize: 11.0,
                                                                                                                                        letterSpacing: 0.0,
                                                                                                                                        fontWeight: FontWeight.w500,
                                                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                      ),
                                                                                                                                ),
                                                                                                                              ],
                                                                                                                            ),
                                                                                                                          ),
                                                                                                                        ].divide(SizedBox(width: 15.0)),
                                                                                                                      ),
                                                                                                                    );
                                                                                                                  } else {
                                                                                                                    return Padding(
                                                                                                                      padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                      child: Row(
                                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                                        children: [
                                                                                                                          Icon(
                                                                                                                            Icons.date_range_sharp,
                                                                                                                            color: FlutterFlowTheme.of(context).textHead,
                                                                                                                            size: 20,
                                                                                                                          ),
                                                                                                                          Expanded(
                                                                                                                            child: Column(
                                                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                              children: [
                                                                                                                                RichText(
                                                                                                                                  textScaler: MediaQuery.of(context).textScaler,
                                                                                                                                  text: TextSpan(
                                                                                                                                    children: [
                                                                                                                                      TextSpan(
                                                                                                                                        text: valueOrDefault<String>(
                                                                                                                                          functions.dateTimeFormat(getJsonField(
                                                                                                                                            outstationSentListItem,
                                                                                                                                            r'''$.leave_on''',
                                                                                                                                          ).toString()),
                                                                                                                                          '-',
                                                                                                                                        ),
                                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                              ),
                                                                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                              fontSize: 11,
                                                                                                                                              letterSpacing: 0.0,
                                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                            ),
                                                                                                                                      )
                                                                                                                                    ],
                                                                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                          font: GoogleFonts.poppins(
                                                                                                                                            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                          ),
                                                                                                                                          letterSpacing: 0.0,
                                                                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                        ),
                                                                                                                                  ),
                                                                                                                                ),
                                                                                                                              ],
                                                                                                                            ),
                                                                                                                          ),
                                                                                                                        ].divide(SizedBox(width: 15.0)),
                                                                                                                      ),
                                                                                                                    );
                                                                                                                  }
                                                                                                                },
                                                                                                              ),
                                                                                                              Divider(
                                                                                                                thickness: 1,
                                                                                                                color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                              ),
                                                                                                              Padding(
                                                                                                                padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                child: Row(
                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                  children: [
                                                                                                                    Container(
                                                                                                                      width: 20,
                                                                                                                      height: 20,
                                                                                                                      decoration: BoxDecoration(
                                                                                                                        color: FlutterFlowTheme.of(context).menuIcon,
                                                                                                                        shape: BoxShape.circle,
                                                                                                                      ),
                                                                                                                      child: Align(
                                                                                                                        alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                        child: Text(
                                                                                                                          FFLocalizations.of(context).getText(
                                                                                                                            '6wbu8vob' /* A */,
                                                                                                                          ),
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                font: GoogleFonts.poppins(
                                                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                                                                fontSize: 11,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                    Flexible(
                                                                                                                      child: Text(
                                                                                                                        functions.isNull(getJsonField(
                                                                                                                          outstationSentListItem,
                                                                                                                          r'''$.pickup_location''',
                                                                                                                        ).toString()),
                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                              fontSize: 11.0,
                                                                                                                              letterSpacing: 0.0,
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                  ].divide(SizedBox(width: 15.0)),
                                                                                                                ),
                                                                                                              ),
                                                                                                              Divider(
                                                                                                                thickness: 1,
                                                                                                                color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                              ),
                                                                                                              Padding(
                                                                                                                padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                child: Row(
                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                  children: [
                                                                                                                    Container(
                                                                                                                      width: 20,
                                                                                                                      height: 20,
                                                                                                                      decoration: BoxDecoration(
                                                                                                                        color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                                                        shape: BoxShape.circle,
                                                                                                                      ),
                                                                                                                      child: Align(
                                                                                                                        alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                        child: Text(
                                                                                                                          FFLocalizations.of(context).getText(
                                                                                                                            '3d5aikov' /* B */,
                                                                                                                          ),
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                font: GoogleFonts.poppins(
                                                                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                                color: FlutterFlowTheme.of(context).white,
                                                                                                                                fontSize: 11,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                    Flexible(
                                                                                                                      child: Text(
                                                                                                                        functions.isNull(getJsonField(
                                                                                                                          outstationSentListItem,
                                                                                                                          r'''$.drop_location''',
                                                                                                                        ).toString()),
                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                              fontSize: 11.0,
                                                                                                                              letterSpacing: 0.0,
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                  ].divide(SizedBox(width: 15.0)),
                                                                                                                ),
                                                                                                              ),
                                                                                                              Divider(
                                                                                                                thickness: 1,
                                                                                                                color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                              ),
                                                                                                              Padding(
                                                                                                                padding: EdgeInsetsDirectional.fromSTEB(10.0, 5.0, 10.0, 5.0),
                                                                                                                child: Row(
                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                  children: [
                                                                                                                    Container(
                                                                                                                      width: 20,
                                                                                                                      height: 20,
                                                                                                                      decoration: BoxDecoration(
                                                                                                                        color: FlutterFlowTheme.of(context).locationRed,
                                                                                                                        shape: BoxShape.circle,
                                                                                                                      ),
                                                                                                                      child: Icon(
                                                                                                                        Icons.person_2_rounded,
                                                                                                                        color: FlutterFlowTheme.of(context).white,
                                                                                                                        size: 11,
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                    Text(
                                                                                                                      valueOrDefault<String>(
                                                                                                                        functions.isNull(getJsonField(
                                                                                                                          outstationSentListItem,
                                                                                                                          r'''$.user_master.user_seq''',
                                                                                                                        ).toString()),
                                                                                                                        '-',
                                                                                                                      ),
                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                            font: GoogleFonts.poppins(
                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                            ),
                                                                                                                            fontSize: 11.0,
                                                                                                                            letterSpacing: 0.0,
                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                          ),
                                                                                                                    ),
                                                                                                                  ].divide(SizedBox(width: 15.0)),
                                                                                                                ),
                                                                                                              ),
                                                                                                            ].addToStart(SizedBox(height: 10.0)),
                                                                                                          ),
                                                                                                        ),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ],
                                                                                                );
                                                                                              }).divide(SizedBox(height: 15.0)).addToEnd(SizedBox(height: 15.0)),
                                                                                            );
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ),
                                                                          FutureBuilder<
                                                                              ApiCallResponse>(
                                                                            future: _model
                                                                                .outstationConfirmList(
                                                                              requestFn: () => OutstationGroup.outstationConfirmListCall.call(
                                                                                authToken: FFAppState().authtoken,
                                                                                driverId: FFAppState().DriverId,
                                                                                graphurl: FFAppConstants.graphqlurl,
                                                                              ),
                                                                            )
                                                                                .then((result) {
                                                                              _model.apiRequestCompleted3 = true;
                                                                              return result;
                                                                            }),
                                                                            builder:
                                                                                (context, snapshot) {
                                                                              // Customize what your widget looks like when it's loading.
                                                                              if (!snapshot.hasData) {
                                                                                return Center(
                                                                                  child: SizedBox(
                                                                                    width: 30,
                                                                                    height: 30,
                                                                                    child: CircularProgressIndicator(
                                                                                      valueColor: AlwaysStoppedAnimation<Color>(
                                                                                        FlutterFlowTheme.of(context).buttonGreen,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              }
                                                                              final confirmListOutstationConfirmListResponse = snapshot.data!;

                                                                              return InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  logFirebaseEvent('DASHBOARD_PAGE_confirmList_ON_TAP');
                                                                                  logFirebaseEvent('confirmList_refresh_database_request');
                                                                                  safeSetState(() {
                                                                                    _model.clearOutstationConfirmListCache();
                                                                                    _model.apiRequestCompleted3 = false;
                                                                                  });
                                                                                  await _model.waitForApiRequestCompleted3();
                                                                                },
                                                                                child: RefreshIndicator(
                                                                                  key: Key('RefreshIndicator_6745dv87'),
                                                                                  color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                  onRefresh: () async {
                                                                                    logFirebaseEvent('DASHBOARD_confirmList_ON_PULL_TO_REFRESH');
                                                                                    logFirebaseEvent('confirmList_refresh_database_request');
                                                                                    safeSetState(() {
                                                                                      _model.clearOutstationConfirmListCache();
                                                                                      _model.apiRequestCompleted3 = false;
                                                                                    });
                                                                                    await _model.waitForApiRequestCompleted3();
                                                                                  },
                                                                                  child: SingleChildScrollView(
                                                                                    physics: const AlwaysScrollableScrollPhysics(),
                                                                                    child: Column(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      children: [
                                                                                        Container(
                                                                                          width: 0.0,
                                                                                          height: 0.0,
                                                                                          child: custom_widgets.Outstationconfirm(
                                                                                            width: 0,
                                                                                            height: 0,
                                                                                            driverId: FFAppState().DriverId,
                                                                                            refreshAction: () async {
                                                                                              logFirebaseEvent('DASHBOARD_Container_ifwkvq5e_CALLBACK');
                                                                                              logFirebaseEvent('Outstationconfirm_refresh_database_reque');
                                                                                              safeSetState(() {
                                                                                                _model.clearOutstationConfirmListCache();
                                                                                                _model.apiRequestCompleted3 = false;
                                                                                              });
                                                                                              await _model.waitForApiRequestCompleted3();
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                                                                                          child: Builder(
                                                                                            builder: (context) {
                                                                                              final confirmrequest = OutstationGroup.outstationConfirmListCall
                                                                                                      .outstationConfirmList(
                                                                                                        confirmListOutstationConfirmListResponse.jsonBody,
                                                                                                      )
                                                                                                      ?.toList() ??
                                                                                                  [];
                                                                                              if (confirmrequest.isEmpty) {
                                                                                                return Image.asset(
                                                                                                  'assets/images/hIe8Ns0ZnU.png',
                                                                                                );
                                                                                              }

                                                                                              return SingleChildScrollView(
                                                                                                child: Column(
                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                  children: List.generate(confirmrequest.length, (confirmrequestIndex) {
                                                                                                    final confirmrequestItem = confirmrequest[confirmrequestIndex];
                                                                                                    return Stack(
                                                                                                      children: [
                                                                                                        InkWell(
                                                                                                          splashColor: Colors.transparent,
                                                                                                          focusColor: Colors.transparent,
                                                                                                          hoverColor: Colors.transparent,
                                                                                                          highlightColor: Colors.transparent,
                                                                                                          onTap: () async {
                                                                                                            logFirebaseEvent('DASHBOARD_PAGE_Container_k3mjk9ig_ON_TAP');
                                                                                                            logFirebaseEvent('Container_navigate_to');

                                                                                                            context.pushNamed(
                                                                                                              OutstationPickupWidget.routeName,
                                                                                                              queryParameters: {
                                                                                                                'bookingId': serializeParam(
                                                                                                                  getJsonField(
                                                                                                                    confirmrequestItem,
                                                                                                                    r'''$.id''',
                                                                                                                  ),
                                                                                                                  ParamType.int,
                                                                                                                ),
                                                                                                              }.withoutNulls,
                                                                                                            );
                                                                                                          },
                                                                                                          child: Container(
                                                                                                            width: MediaQuery.sizeOf(context).width,
                                                                                                            decoration: BoxDecoration(
                                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                              borderRadius: BorderRadius.circular(8),
                                                                                                              border: Border.all(
                                                                                                                color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                                width: 1,
                                                                                                              ),
                                                                                                            ),
                                                                                                            child: Padding(
                                                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 10.0),
                                                                                                              child: Column(
                                                                                                                mainAxisSize: MainAxisSize.max,
                                                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                children: [
                                                                                                                  Row(
                                                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                                                                    children: [
                                                                                                                      Expanded(
                                                                                                                        child: Column(
                                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                          children: [
                                                                                                                            Text(
                                                                                                                              valueOrDefault<String>(
                                                                                                                                functions.amountSymbol(
                                                                                                                                    getJsonField(
                                                                                                                                      confirmrequestItem,
                                                                                                                                      r'''$.lock_price''',
                                                                                                                                    ).toString(),
                                                                                                                                    FFAppState().amountsymbol),
                                                                                                                                '-',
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
                                                                                                                            Text(
                                                                                                                              valueOrDefault<String>(
                                                                                                                                functions.changeLowerCaseToFirstLetterUpperCase(getJsonField(
                                                                                                                                  confirmrequestItem,
                                                                                                                                  r'''$.trip_type''',
                                                                                                                                ).toString()),
                                                                                                                                '-',
                                                                                                                              ),
                                                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                    font: GoogleFonts.poppins(
                                                                                                                                      fontWeight: FontWeight.w500,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                                    color: FlutterFlowTheme.of(context).textColor5A5A5A,
                                                                                                                                    fontSize: 14,
                                                                                                                                    letterSpacing: 0.0,
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                            ),
                                                                                                                          ].divide(SizedBox(height: 5.0)),
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                      ClipRRect(
                                                                                                                        borderRadius: BorderRadius.circular(8),
                                                                                                                        child: Image.network(
                                                                                                                          functions.imageConverterFAQ(
                                                                                                                              getJsonField(
                                                                                                                                confirmrequestItem,
                                                                                                                                r'''$.vehicle_category.id''',
                                                                                                                              ),
                                                                                                                              'vehicle.category',
                                                                                                                              FFAppConstants.weburl,
                                                                                                                              'image')!,
                                                                                                                          width: 40,
                                                                                                                          height: 40,
                                                                                                                          fit: BoxFit.contain,
                                                                                                                        ),
                                                                                                                      ),
                                                                                                                    ].divide(SizedBox(width: 10.0)).addToStart(SizedBox(width: 15.0)).addToEnd(SizedBox(width: 15.0)),
                                                                                                                  ),
                                                                                                                  Divider(
                                                                                                                    thickness: 1,
                                                                                                                    color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                                  ),
                                                                                                                  Padding(
                                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Expanded(
                                                                                                                          child: Row(
                                                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                                                            children: [
                                                                                                                              Text(
                                                                                                                                FFLocalizations.of(context).getText(
                                                                                                                                  'mmmw3gzi' /* Base Fare :  */,
                                                                                                                                ),
                                                                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                      font: GoogleFonts.poppins(
                                                                                                                                        fontWeight: FontWeight.w500,
                                                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                      ),
                                                                                                                                      fontSize: 12.0,
                                                                                                                                      letterSpacing: 0.0,
                                                                                                                                      fontWeight: FontWeight.w500,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                              ),
                                                                                                                              Expanded(
                                                                                                                                child: Text(
                                                                                                                                  valueOrDefault<String>(
                                                                                                                                    functions.amountSymbol(
                                                                                                                                        getJsonField(
                                                                                                                                          confirmrequestItem,
                                                                                                                                          r'''$.base_fare''',
                                                                                                                                        ).toString(),
                                                                                                                                        FFAppState().amountsymbol),
                                                                                                                                    '-',
                                                                                                                                  ),
                                                                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                        font: GoogleFonts.roboto(
                                                                                                                                          fontWeight: FontWeight.w500,
                                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                        ),
                                                                                                                                        fontSize: 12.0,
                                                                                                                                        letterSpacing: 0.0,
                                                                                                                                        fontWeight: FontWeight.w500,
                                                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                      ),
                                                                                                                                ),
                                                                                                                              ),
                                                                                                                            ],
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                        Row(
                                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                                          mainAxisAlignment: MainAxisAlignment.end,
                                                                                                                          children: [
                                                                                                                            Text(
                                                                                                                              FFLocalizations.of(context).getText(
                                                                                                                                'gvhu19fx' /* Seq :  */,
                                                                                                                              ),
                                                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                    font: GoogleFonts.poppins(
                                                                                                                                      fontWeight: FontWeight.w500,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                                    fontSize: 12.0,
                                                                                                                                    letterSpacing: 0.0,
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                            ),
                                                                                                                            Text(
                                                                                                                              valueOrDefault<String>(
                                                                                                                                getJsonField(
                                                                                                                                  confirmrequestItem,
                                                                                                                                  r'''$.out_seq''',
                                                                                                                                )?.toString(),
                                                                                                                                '-',
                                                                                                                              ),
                                                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                    font: GoogleFonts.poppins(
                                                                                                                                      fontWeight: FontWeight.w500,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                                    fontSize: 12.0,
                                                                                                                                    letterSpacing: 0.0,
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                            ),
                                                                                                                          ],
                                                                                                                        ),
                                                                                                                      ].divide(SizedBox(width: 10.0)),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                  Divider(
                                                                                                                    thickness: 1,
                                                                                                                    color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                                  ),
                                                                                                                  Builder(
                                                                                                                    builder: (context) {
                                                                                                                      if (functions.jsonToString(getJsonField(
                                                                                                                            confirmrequestItem,
                                                                                                                            r'''$.trip_type''',
                                                                                                                          )) ==
                                                                                                                          'round') {
                                                                                                                        return Padding(
                                                                                                                          padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                          child: Row(
                                                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                                                            children: [
                                                                                                                              Icon(
                                                                                                                                Icons.date_range_sharp,
                                                                                                                                color: FlutterFlowTheme.of(context).textHead,
                                                                                                                                size: 20,
                                                                                                                              ),
                                                                                                                              Expanded(
                                                                                                                                child: Column(
                                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                                  children: [
                                                                                                                                    RichText(
                                                                                                                                      textScaler: MediaQuery.of(context).textScaler,
                                                                                                                                      text: TextSpan(
                                                                                                                                        children: [
                                                                                                                                          TextSpan(
                                                                                                                                            text: valueOrDefault<String>(
                                                                                                                                              functions.dateTimeFormat(getJsonField(
                                                                                                                                                confirmrequestItem,
                                                                                                                                                r'''$.leave_on''',
                                                                                                                                              ).toString()),
                                                                                                                                              '-',
                                                                                                                                            ),
                                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                                  font: GoogleFonts.poppins(
                                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                                  ),
                                                                                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                                  fontSize: 11,
                                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                                ),
                                                                                                                                          ),
                                                                                                                                          TextSpan(
                                                                                                                                            text: FFLocalizations.of(context).getText(
                                                                                                                                              'em4q8zf4' /*  /  */,
                                                                                                                                            ),
                                                                                                                                            style: TextStyle(),
                                                                                                                                          ),
                                                                                                                                          TextSpan(
                                                                                                                                            text: valueOrDefault<String>(
                                                                                                                                              functions.dateTimeFormat(getJsonField(
                                                                                                                                                confirmrequestItem,
                                                                                                                                                r'''$.return_by''',
                                                                                                                                              ).toString()),
                                                                                                                                              '-',
                                                                                                                                            ),
                                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                                  font: GoogleFonts.poppins(
                                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                                  ),
                                                                                                                                                  fontSize: 11.0,
                                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                                ),
                                                                                                                                          )
                                                                                                                                        ],
                                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                              ),
                                                                                                                                              letterSpacing: 0.0,
                                                                                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                            ),
                                                                                                                                      ),
                                                                                                                                    ),
                                                                                                                                    Text(
                                                                                                                                      valueOrDefault<String>(
                                                                                                                                        getJsonField(
                                                                                                                                          confirmrequestItem,
                                                                                                                                          r'''$.total_hours''',
                                                                                                                                        )?.toString(),
                                                                                                                                        '-',
                                                                                                                                      ),
                                                                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                            font: GoogleFonts.poppins(
                                                                                                                                              fontWeight: FontWeight.w500,
                                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                            ),
                                                                                                                                            fontSize: 11.0,
                                                                                                                                            letterSpacing: 0.0,
                                                                                                                                            fontWeight: FontWeight.w500,
                                                                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                          ),
                                                                                                                                    ),
                                                                                                                                  ],
                                                                                                                                ),
                                                                                                                              ),
                                                                                                                            ].divide(SizedBox(width: 15.0)),
                                                                                                                          ),
                                                                                                                        );
                                                                                                                      } else {
                                                                                                                        return Padding(
                                                                                                                          padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                          child: Row(
                                                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                                                            children: [
                                                                                                                              Icon(
                                                                                                                                Icons.date_range_sharp,
                                                                                                                                color: FlutterFlowTheme.of(context).textHead,
                                                                                                                                size: 20,
                                                                                                                              ),
                                                                                                                              Expanded(
                                                                                                                                child: Column(
                                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                                  children: [
                                                                                                                                    RichText(
                                                                                                                                      textScaler: MediaQuery.of(context).textScaler,
                                                                                                                                      text: TextSpan(
                                                                                                                                        children: [
                                                                                                                                          TextSpan(
                                                                                                                                            text: valueOrDefault<String>(
                                                                                                                                              functions.dateTimeFormat(getJsonField(
                                                                                                                                                confirmrequestItem,
                                                                                                                                                r'''$.leave_on''',
                                                                                                                                              ).toString()),
                                                                                                                                              '-',
                                                                                                                                            ),
                                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                                  font: GoogleFonts.poppins(
                                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                                  ),
                                                                                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                                  fontSize: 11,
                                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                                ),
                                                                                                                                          )
                                                                                                                                        ],
                                                                                                                                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                              font: GoogleFonts.poppins(
                                                                                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                              ),
                                                                                                                                              letterSpacing: 0.0,
                                                                                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                            ),
                                                                                                                                      ),
                                                                                                                                    ),
                                                                                                                                  ],
                                                                                                                                ),
                                                                                                                              ),
                                                                                                                            ].divide(SizedBox(width: 15.0)),
                                                                                                                          ),
                                                                                                                        );
                                                                                                                      }
                                                                                                                    },
                                                                                                                  ),
                                                                                                                  Divider(
                                                                                                                    thickness: 1,
                                                                                                                    color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                                  ),
                                                                                                                  Padding(
                                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Container(
                                                                                                                          width: 20,
                                                                                                                          height: 20,
                                                                                                                          decoration: BoxDecoration(
                                                                                                                            color: FlutterFlowTheme.of(context).menuIcon,
                                                                                                                            shape: BoxShape.circle,
                                                                                                                          ),
                                                                                                                          child: Align(
                                                                                                                            alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                            child: Text(
                                                                                                                              FFLocalizations.of(context).getText(
                                                                                                                                'wxtq8kuq' /* A */,
                                                                                                                              ),
                                                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                    font: GoogleFonts.poppins(
                                                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                                    color: FlutterFlowTheme.of(context).white,
                                                                                                                                    fontSize: 11,
                                                                                                                                    letterSpacing: 0.0,
                                                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                            ),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                        Flexible(
                                                                                                                          child: Text(
                                                                                                                            functions.isNull(getJsonField(
                                                                                                                              confirmrequestItem,
                                                                                                                              r'''$.pickup_location''',
                                                                                                                            ).toString()),
                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                  font: GoogleFonts.poppins(
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                                  fontSize: 11.0,
                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ].divide(SizedBox(width: 15.0)),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                  Divider(
                                                                                                                    thickness: 1,
                                                                                                                    color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                                  ),
                                                                                                                  Padding(
                                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Container(
                                                                                                                          width: 20,
                                                                                                                          height: 20,
                                                                                                                          decoration: BoxDecoration(
                                                                                                                            color: FlutterFlowTheme.of(context).buttonGreen,
                                                                                                                            shape: BoxShape.circle,
                                                                                                                          ),
                                                                                                                          child: Align(
                                                                                                                            alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                                            child: Text(
                                                                                                                              FFLocalizations.of(context).getText(
                                                                                                                                'hx8g8xkk' /* B */,
                                                                                                                              ),
                                                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                    font: GoogleFonts.poppins(
                                                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                    ),
                                                                                                                                    color: FlutterFlowTheme.of(context).white,
                                                                                                                                    fontSize: 11,
                                                                                                                                    letterSpacing: 0.0,
                                                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                            ),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                        Flexible(
                                                                                                                          child: Text(
                                                                                                                            functions.isNull(getJsonField(
                                                                                                                              confirmrequestItem,
                                                                                                                              r'''$.drop_location''',
                                                                                                                            ).toString()),
                                                                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                  font: GoogleFonts.poppins(
                                                                                                                                    fontWeight: FontWeight.w500,
                                                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                  ),
                                                                                                                                  fontSize: 11.0,
                                                                                                                                  letterSpacing: 0.0,
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ].divide(SizedBox(width: 15.0)),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                  Divider(
                                                                                                                    thickness: 1,
                                                                                                                    color: FlutterFlowTheme.of(context).containerBorder,
                                                                                                                  ),
                                                                                                                  Padding(
                                                                                                                    padding: EdgeInsetsDirectional.fromSTEB(10.0, 5.0, 10.0, 5.0),
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Container(
                                                                                                                          width: 20,
                                                                                                                          height: 20,
                                                                                                                          decoration: BoxDecoration(
                                                                                                                            color: FlutterFlowTheme.of(context).locationRed,
                                                                                                                            shape: BoxShape.circle,
                                                                                                                          ),
                                                                                                                          child: Icon(
                                                                                                                            Icons.person_2_rounded,
                                                                                                                            color: FlutterFlowTheme.of(context).white,
                                                                                                                            size: 11,
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                        Text(
                                                                                                                          valueOrDefault<String>(
                                                                                                                            functions.isNull(getJsonField(
                                                                                                                              confirmrequestItem,
                                                                                                                              r'''$.user_master.user_seq''',
                                                                                                                            ).toString()),
                                                                                                                            '-',
                                                                                                                          ),
                                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                                font: GoogleFonts.poppins(
                                                                                                                                  fontWeight: FontWeight.w500,
                                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                                ),
                                                                                                                                fontSize: 11.0,
                                                                                                                                letterSpacing: 0.0,
                                                                                                                                fontWeight: FontWeight.w500,
                                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                              ),
                                                                                                                        ),
                                                                                                                      ].divide(SizedBox(width: 15.0)),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ],
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      ],
                                                                                                    );
                                                                                                  }).divide(SizedBox(height: 15.0)).addToEnd(SizedBox(height: 15.0)),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ]
                                                              .addToStart(
                                                                  SizedBox(
                                                                      height:
                                                                          15.0))
                                                              .addToEnd(SizedBox(
                                                                  height:
                                                                      15.0)),
                                                        );
                                                      } else {
                                                        return Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      15.0,
                                                                      0.0,
                                                                      15.0,
                                                                      0.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '3ddu2izb' /* Are you willing to take an out... */,
                                                                      ),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                16,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        10.0)),
                                                              ),
                                                              FFButtonWidget(
                                                                onPressed:
                                                                    () async {
                                                                  logFirebaseEvent(
                                                                      'DASHBOARD_PAGE_ENABLE_BTN_ON_TAP');
                                                                  logFirebaseEvent(
                                                                      'Button_backend_call');
                                                                  _model.driverOutstationUpdate =
                                                                      await OutstationGroup
                                                                          .driverOutstationUpdateCall
                                                                          .call(
                                                                    authToken:
                                                                        FFAppState()
                                                                            .authtoken,
                                                                    driverId:
                                                                        FFAppState()
                                                                            .DriverId,
                                                                    graphurl:
                                                                        FFAppConstants
                                                                            .graphqlurl,
                                                                  );

                                                                  logFirebaseEvent(
                                                                      'Button_update_app_state');
                                                                  FFAppState()
                                                                          .OutstationUpdate =
                                                                      true;
                                                                  safeSetState(
                                                                      () {});

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'jfn6tw3l' /* Enable */,
                                                                ),
                                                                options:
                                                                    FFButtonOptions(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      0.4,
                                                                  height: 40.0,
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          24.0,
                                                                          0.0,
                                                                          24.0,
                                                                          0.0),
                                                                  iconPadding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .buttonGreen,
                                                                  textStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .poppins(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: Colors
                                                                            .white,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                  elevation:
                                                                      0.0,
                                                                  borderSide:
                                                                      BorderSide(
                                                                    color: Colors
                                                                        .transparent,
                                                                    width: 0,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 20.0)),
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 6,
                                                color: Color(0x1B000000),
                                                offset: Offset(
                                                  0,
                                                  0,
                                                ),
                                                spreadRadius: 2,
                                              )
                                            ],
                                            borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(0.0),
                                              bottomRight: Radius.circular(0.0),
                                              topLeft: Radius.circular(15.0),
                                              topRight: Radius.circular(15.0),
                                            ),
                                          ),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    15.0, 20.0, 20.0, 20.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Stack(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          1.55, -3.0),
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0, 6, 0, 0),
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
                                                              'DASHBOARD_PAGE_Row_k97az53e_ON_TAP');
                                                          if (FFAppState()
                                                              .driverStatus) {
                                                            logFirebaseEvent(
                                                                'Row_update_page_state');
                                                            _model.pages = 1;
                                                            safeSetState(() {});
                                                          } else {
                                                            logFirebaseEvent(
                                                                'Row_custom_action');
                                                            await actions
                                                                .showToastMessage(
                                                              context,
                                                              'No Ride While Offline',
                                                              'error',
                                                              5,
                                                            );
                                                          }
                                                        },
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Builder(
                                                              builder:
                                                                  (context) {
                                                                if (FFAppState()
                                                                        .RideType ==
                                                                    'Bike') {
                                                                  return FaIcon(
                                                                    FontAwesomeIcons
                                                                        .motorcycle,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .navBarMenuColor,
                                                                    size: 18,
                                                                  );
                                                                } else if (FFAppState()
                                                                        .RideType ==
                                                                    'Ride') {
                                                                  return FaIcon(
                                                                    FontAwesomeIcons
                                                                        .carAlt,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .navBarMenuColor,
                                                                    size: 18,
                                                                  );
                                                                } else {
                                                                  return Icon(
                                                                    Icons
                                                                        .electric_rickshaw_sharp,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .navBarMenuColor,
                                                                    size: 22,
                                                                  );
                                                                }
                                                              },
                                                            ),
                                                            Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'p4ophde8' /* Ride */,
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
                                                                        .navBarMenuColor,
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
                                                          ].divide(SizedBox(
                                                              width: 5.0)),
                                                        ),
                                                      ),
                                                    ),
                                                    if (FFAppState()
                                                            .bookingRequestList
                                                            .length >
                                                        0)
                                                      Container(
                                                        width: 20,
                                                        height: 20,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .chatRightBorder,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            FFAppState()
                                                                .bookingRequestList
                                                                .length
                                                                .toString(),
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
                                                                      .white,
                                                                  fontSize: 12,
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
                                                      ),
                                                  ],
                                                ),
                                                if (FFAppState().RideType ==
                                                    'Ride')
                                                  Stack(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            1.55, -3.0),
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0, 6, 0, 0),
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
                                                                'DASHBOARD_PAGE_Row_eiw41hou_ON_TAP');
                                                            if (FFAppState()
                                                                .driverStatus) {
                                                              logFirebaseEvent(
                                                                  'Row_update_page_state');
                                                              _model.pages = 3;
                                                              safeSetState(
                                                                  () {});
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'Row_custom_action');
                                                              await actions
                                                                  .showToastMessage(
                                                                context,
                                                                'No Ride While Offline',
                                                                'error',
                                                                5,
                                                              );
                                                            }
                                                          },
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              FaIcon(
                                                                FontAwesomeIcons
                                                                    .carSide,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .buttonGreen,
                                                                size: 18,
                                                              ),
                                                              Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  '8q1laqvj' /* Outstation */,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .buttonGreen,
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
                                                            ].divide(SizedBox(
                                                                width: 5.0)),
                                                          ),
                                                        ),
                                                      ),
                                                      if (FFAppState()
                                                              .bookingOutstationRequestList
                                                              .length >
                                                          0)
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      12.0,
                                                                      0.0),
                                                          child: Container(
                                                            width: 20,
                                                            height: 20,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .chatRightBorder,
                                                              shape: BoxShape
                                                                  .circle,
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: Text(
                                                                FFAppState()
                                                                    .bookingOutstationRequestList
                                                                    .length
                                                                    .toString(),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .poppins(
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .white,
                                                                      fontSize:
                                                                          12,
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
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                },
                              );
                            } else {
                              return Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        15.0, 0.0, 0.0, 0.0),
                                    child: Text(
                                      FFLocalizations.of(context).getText(
                                        'bzg8rhqq' /* Order List */,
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
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: FutureBuilder<ApiCallResponse>(
                                      future: _model.generalAdverticement(
                                        requestFn: () => CargoGroup
                                            .generalAdvertisementCall
                                            .call(
                                          graphurl: FFAppConstants.graphqlurl,
                                          authToken: FFAppState().authtoken,
                                        ),
                                      ),
                                      builder: (context, snapshot) {
                                        // Customize what your widget looks like when it's loading.
                                        if (!snapshot.hasData) {
                                          return Center(
                                            child: SizedBox(
                                              width: 30,
                                              height: 30,
                                              child: CircularProgressIndicator(
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  FlutterFlowTheme.of(context)
                                                      .buttonGreen,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        final containerGeneralAdvertisementResponse =
                                            snapshot.data!;

                                        return Container(
                                          width: 300.0,
                                          decoration: BoxDecoration(),
                                          child: Visibility(
                                            visible: (CargoGroup
                                                            .generalAdvertisementCall
                                                            .driverBool(
                                                          containerGeneralAdvertisementResponse
                                                              .jsonBody,
                                                        ) !=
                                                        null
                                                    ? CargoGroup
                                                        .generalAdvertisementCall
                                                        .driverBool(
                                                        containerGeneralAdvertisementResponse
                                                            .jsonBody,
                                                      )!
                                                    : false) &&
                                                !_model.imageshow &&
                                                (FFAppState()
                                                        .cargoRequestList
                                                        .length ==
                                                    0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          1.12, -1.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(15.0, 0.0,
                                                                0.0, 0.0),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    1, 0, 0, 0),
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
                                                                'DASHBOARD_PAGE_Icon_ds8ipzbg_ON_TAP');
                                                            logFirebaseEvent(
                                                                'Icon_update_page_state');
                                                            _model.imageshow =
                                                                true;
                                                            safeSetState(() {});
                                                          },
                                                          child: Icon(
                                                            Icons.close_rounded,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryBackground,
                                                            size: 30,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  child: Image.network(
                                                    FFAppState().language ==
                                                            'tamil'
                                                        ? functions
                                                            .imageConverterFAQ(
                                                                3,
                                                                'km.set',
                                                                FFAppConstants
                                                                    .weburl,
                                                                'image_get_driver_tamil')!
                                                        : functions
                                                            .imageConverterFAQ(
                                                                3,
                                                                'km.set',
                                                                FFAppConstants
                                                                    .weburl,
                                                                'image_get_driver_english')!,
                                                    width: 2800,
                                                    height: 130,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: wrapWithModel(
                                      model: _model.cargoNewListModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CargoNewListWidget(),
                                    ),
                                  ),
                                  Container(
                                    width: 0.0,
                                    height: 0.0,
                                    child: custom_widgets.Cargonewlist(
                                      width: 0,
                                      height: 0,
                                      driverId: FFAppState().DriverId,
                                      refreshAction: () async {},
                                    ),
                                  ),
                                ]
                                    .addToStart(SizedBox(height: 15.0))
                                    .addToEnd(SizedBox(height: 15.0)),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                return Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Text(
                          FFLocalizations.of(context).getText(
                            'c6lzt8b8' /* Wait for Approval */,
                          ),
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).textHead,
                                fontSize: 20,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                        ),
                      ),
                      Container(
                        width: 0.0,
                        height: 0.0,
                        child: custom_widgets.DriverApproveCheck(
                          width: 0,
                          height: 0,
                        ),
                      ),
                      Container(
                        width: 0.0,
                        height: 0.0,
                        child: custom_widgets.DriverApproveCheckCargo(
                          width: 0,
                          height: 0,
                          refreshAction: () async {},
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
