import '/backend/api_requests/api_calls.dart';
import '/drawer/upload_documentation/aadar_driver/aadar_driver_widget.dart';
import '/drawer/upload_documentation/aadar_owner/aadar_owner_widget.dart';
import '/drawer/upload_documentation/driver_image/driver_image_widget.dart';
import '/drawer/upload_documentation/driver_licence/driver_licence_widget.dart';
import '/drawer/upload_documentation/insurance/insurance_widget.dart';
import '/drawer/upload_documentation/rc_book/rc_book_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/input_feild_popup/vehicle_number/vehicle_number_widget.dart';
import '/search_components/vehicle_color_search/vehicle_color_search_widget.dart';
import '/search_components/vehicle_search_cargo/vehicle_search_cargo_widget.dart';
import '/search_components/vehicle_search_ride/vehicle_search_ride_widget.dart';
import '/search_components/year_search/year_search_widget.dart';
import '/terms_and_help_support_and_policy/help_list/help_list_widget.dart';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/permissions_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'driver_register2_model.dart';
export 'driver_register2_model.dart';

class DriverRegister2Widget extends StatefulWidget {
  const DriverRegister2Widget({super.key});

  static String routeName = 'Driver_register_2';
  static String routePath = '/driverRegister2';

  @override
  State<DriverRegister2Widget> createState() => _DriverRegister2WidgetState();
}

class _DriverRegister2WidgetState extends State<DriverRegister2Widget> {
  late DriverRegister2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DriverRegister2Model());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'Driver_register_2'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('DRIVER_REGISTER_2_Driver_register_2_ON_I');
      logFirebaseEvent('Driver_register_2_update_page_state');
      _model.step =
          FFAppState().progressPage == 'register2' ? 'step2' : 'step3';
      _model.typeOfService = 'cargo';
      safeSetState(() {});
      logFirebaseEvent('Driver_register_2_update_app_state');
      FFAppState().registerStep2 = functions.registerForm2Json(
          'rideOrcargo',
          functions.stringToJasonEncode('name', _model.typeOfService),
          FFAppState().registerStep2)!;
      FFAppState().update(() {});
      if (getJsonField(
            FFAppState().registerStep2,
            r'''$.rideOrcargo.name''',
          ) !=
          null) {
        logFirebaseEvent('Driver_register_2_set_form_field');
        safeSetState(() {
          _model.servicetypeValueController?.value = getJsonField(
            FFAppState().registerStep2,
            r'''$.rideOrcargo.name''',
          ).toString().toString();
        });
        logFirebaseEvent('Driver_register_2_update_page_state');
        _model.serviceSelected = 'yes';
        _model.typeOfService = getJsonField(
          FFAppState().registerStep2,
          r'''$.rideOrcargo.name''',
        ).toString().toString();
        safeSetState(() {});
      } else {
        logFirebaseEvent('Driver_register_2_update_app_state');
        FFAppState().registerStep2 = functions.registerForm2Json(
            'rideOrcargo',
            functions.stringToJasonEncode('name', _model.typeOfService),
            FFAppState().registerStep2)!;
        FFAppState().update(() {});
      }

      if (getJsonField(
            FFAppState().registerStep2,
            r'''$.number.name''',
          ) !=
          null) {
        logFirebaseEvent('Driver_register_2_update_page_state');
        _model.vehicleNumber = getJsonField(
          FFAppState().registerStep2,
          r'''$.number.name''',
        ).toString().toString();
        safeSetState(() {});
      }
      logFirebaseEvent('Driver_register_2_update_page_state');
      _model.fitsttime = true;
      safeSetState(() {});
      logFirebaseEvent('Driver_register_2_backend_call');
      _model.apiResultx32 = await CargoGroup.cargoVehicleViewDriverCall.call(
        authToken: FFAppState().authtoken,
        graphurl: FFAppConstants.graphqlurl,
        driverId: FFAppState().DriverId,
      );

      if (CargoGroup.cargoVehicleViewDriverCall.id(
            (_model.apiResultx32?.jsonBody ?? ''),
          ) !=
          null) {
        logFirebaseEvent('Driver_register_2_update_app_state');
        FFAppState().registerStep2 = functions.registerForm2Json(
            'vehicleSearch',
            CargoGroup.cargoVehicleViewDriverCall.vehicletype(
              (_model.apiResultx32?.jsonBody ?? ''),
            ),
            FFAppState().registerStep2)!;
        safeSetState(() {});
        logFirebaseEvent('Driver_register_2_update_app_state');
        FFAppState().registerStep2 = functions.registerForm2Json(
            'vehicleBookType',
            CargoGroup.cargoVehicleViewDriverCall.bookingTypeByBookingType(
              (_model.apiResultx32?.jsonBody ?? ''),
            ),
            FFAppState().registerStep2)!;
        safeSetState(() {});
        logFirebaseEvent('Driver_register_2_update_app_state');
        FFAppState().registerStep2 = functions.registerForm2Json(
            'vehicleCategory',
            CargoGroup.cargoVehicleViewDriverCall.vehiclecategory(
              (_model.apiResultx32?.jsonBody ?? ''),
            ),
            FFAppState().registerStep2)!;
        safeSetState(() {});
        logFirebaseEvent('Driver_register_2_update_app_state');
        FFAppState().registerStep2 = functions.registerForm2Json(
            'Year',
            functions.stringToJasonEncode(
                'name',
                CargoGroup.cargoVehicleViewDriverCall
                    .year(
                      (_model.apiResultx32?.jsonBody ?? ''),
                    )
                    ?.toString()),
            FFAppState().registerStep2)!;
        safeSetState(() {});
        logFirebaseEvent('Driver_register_2_update_app_state');
        FFAppState().registerStep2 = functions.registerForm2Json(
            'Color',
            functions.stringToJasonEncode(
                'name',
                CargoGroup.cargoVehicleViewDriverCall.color(
                  (_model.apiResultx32?.jsonBody ?? ''),
                )),
            FFAppState().registerStep2)!;
        safeSetState(() {});
        logFirebaseEvent('Driver_register_2_update_app_state');
        FFAppState().registerStep2 = functions.registerForm2Json(
            'number',
            functions.stringToJasonEncode(
                'name',
                CargoGroup.cargoVehicleViewDriverCall.number(
                  (_model.apiResultx32?.jsonBody ?? ''),
                )),
            FFAppState().registerStep2)!;
        safeSetState(() {});
      }
    });

    _model.outSwitchValue = false;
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
          title: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_model.step == 'step3')
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'DRIVER_REGISTER_2_Icon_rox6fpeg_ON_TAP');
                            logFirebaseEvent('Icon_update_page_state');
                            _model.step = 'step2';
                            safeSetState(() {});
                          },
                          child: Icon(
                            Icons.arrow_back_ios_rounded,
                            color: FlutterFlowTheme.of(context).backArrowColor,
                            size: 24.0,
                          ),
                        ),
                    ],
                  ),
                  Flexible(
                    child: Builder(
                      builder: (context) {
                        if (_model.step == 'step2') {
                          return Text(
                            FFLocalizations.of(context).getText(
                              '6i3qau11' /* Vehicle Registration */,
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
                                  fontSize: 20.0,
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
                              'bqyua3gu' /* Upload Documents */,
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
                                  fontSize: 20.0,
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
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent(
                          'DRIVER_REGISTER_2_Container_60fn2qtg_ON_');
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
                                child: HelpListWidget(
                                  name: 'registration',
                                ),
                              ),
                            ),
                          );
                        },
                      ).then((value) => safeSetState(() {}));
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.0),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).secondaryText,
                          width: 0.5,
                        ),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 4.0, 8.0, 4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              FFLocalizations.of(context).getText(
                                'uzzr2huf' /* Help */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .buttonGreen,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            FaIcon(
                              FontAwesomeIcons.headset,
                              color: FlutterFlowTheme.of(context).buttonGreen,
                              size: 18.0,
                            ),
                          ].divide(SizedBox(width: 5.0)),
                        ),
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 10.0)),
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
              if (_model.step == 'step2') {
                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        decoration: BoxDecoration(),
                        child: Form(
                          key: _model.formKey,
                          autovalidateMode: AutovalidateMode.disabled,
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                15.0, 0.0, 15.0, 0.0),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 10.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Text(
                                            FFLocalizations.of(context).getText(
                                              '79yk76u3' /* Step 2 of 3 */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .swipeColor,
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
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
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 10.0, 0.0, 0.0),
                                          child: Text(
                                            FFLocalizations.of(context).getText(
                                              '0ypm635j' /* Add your vehicle */,
                                            ),
                                            textAlign: TextAlign.center,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 18.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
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
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        FFLocalizations.of(context).getText(
                                          'bpadn8si' /* Type of Service */,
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
                                                      .inputTitleColor,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          FlutterFlowDropDown<String>(
                                            controller: _model
                                                    .servicetypeValueController ??=
                                                FormFieldController<String>(
                                              _model.servicetypeValue ??=
                                                  'cargo',
                                            ),
                                            options:
                                                List<String>.from(['cargo']),
                                            optionLabels: [
                                              FFLocalizations.of(context)
                                                  .getText(
                                                'a8ai6u12' /* Load Vehicle */,
                                              )
                                            ],
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                  .servicetypeValue = val);
                                              logFirebaseEvent(
                                                  'DRIVER_REGISTER_2_servicetype_ON_FORM_WI');
                                              if (_model.fitsttime) {
                                                if (_model.servicetypeValue ==
                                                    'ride') {
                                                  logFirebaseEvent(
                                                      'servicetype_update_page_state');
                                                  _model.typeOfService = 'ride';
                                                  safeSetState(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'rideOrcargo',
                                                          functions
                                                              .stringToJasonEncode(
                                                                  'name',
                                                                  _model
                                                                      .typeOfService),
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'vehicleSearch',
                                                          _model.emptyJson,
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'Year',
                                                          _model.emptyJson,
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'Color',
                                                          _model.emptyJson,
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                } else {
                                                  logFirebaseEvent(
                                                      'servicetype_update_page_state');
                                                  _model.typeOfService =
                                                      'cargo';
                                                  safeSetState(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'rideOrcargo',
                                                          functions
                                                              .stringToJasonEncode(
                                                                  'name',
                                                                  _model
                                                                      .typeOfService),
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'vehicleSearch',
                                                          _model.emptyJson,
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'Year',
                                                          _model.emptyJson,
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                  logFirebaseEvent(
                                                      'servicetype_update_app_state');
                                                  FFAppState().registerStep2 =
                                                      functions.registerForm2Json(
                                                          'Color',
                                                          _model.emptyJson,
                                                          FFAppState()
                                                              .registerStep2)!;
                                                  FFAppState().update(() {});
                                                }

                                                logFirebaseEvent(
                                                    'servicetype_update_page_state');
                                                _model.serviceSelected = 'yes';
                                                safeSetState(() {});
                                              }
                                            },
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                1.0,
                                            height: 56.0,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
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
                                            hintText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'quudg7kc' /* Select Service Type */,
                                            ),
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            elevation: 2.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .alternate,
                                            borderWidth: 2.0,
                                            borderRadius: 8.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 4.0, 16.0, 4.0),
                                            hidesUnderline: true,
                                            isOverButton: true,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                          ),
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 10.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 18.0, 0.0, 0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'chi1rn6g' /* Vehicle Type */,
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
                                                                    .inputTitleColor,
                                                                fontSize: 16.0,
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
                                                    InkWell(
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
                                                            'DRIVER_REGISTER_2_Container_6v3xxreo_ON_');
                                                        if (_model
                                                                .typeOfService ==
                                                            'ride') {
                                                          logFirebaseEvent(
                                                              'Container_bottom_sheet');
                                                          await showModalBottomSheet(
                                                            isScrollControlled:
                                                                true,
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            enableDrag: false,
                                                            useSafeArea: true,
                                                            context: context,
                                                            builder: (context) {
                                                              return WebViewAware(
                                                                child:
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    FocusScope.of(
                                                                            context)
                                                                        .unfocus();
                                                                    FocusManager
                                                                        .instance
                                                                        .primaryFocus
                                                                        ?.unfocus();
                                                                  },
                                                                  child:
                                                                      Padding(
                                                                    padding: MediaQuery
                                                                        .viewInsetsOf(
                                                                            context),
                                                                    child:
                                                                        VehicleSearchRideWidget(
                                                                      isOutstation:
                                                                          _model
                                                                              .isoutstation,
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
                                                              'Container_bottom_sheet');
                                                          await showModalBottomSheet(
                                                            isScrollControlled:
                                                                true,
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            enableDrag: false,
                                                            useSafeArea: true,
                                                            context: context,
                                                            builder: (context) {
                                                              return WebViewAware(
                                                                child:
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    FocusScope.of(
                                                                            context)
                                                                        .unfocus();
                                                                    FocusManager
                                                                        .instance
                                                                        .primaryFocus
                                                                        ?.unfocus();
                                                                  },
                                                                  child:
                                                                      Padding(
                                                                    padding: MediaQuery
                                                                        .viewInsetsOf(
                                                                            context),
                                                                    child:
                                                                        VehicleSearchCargoWidget(),
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          ).then((value) =>
                                                              safeSetState(
                                                                  () {}));
                                                        }
                                                      },
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .inputBorderColor,
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      10.0,
                                                                      0.0,
                                                                      10.0,
                                                                      0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Builder(
                                                                builder:
                                                                    (context) {
                                                                  if (getJsonField(
                                                                        FFAppState()
                                                                            .registerStep2,
                                                                        r'''$.vehicleSearch.id''',
                                                                      ) !=
                                                                      null) {
                                                                    return Builder(
                                                                      builder:
                                                                          (context) {
                                                                        if (_model.typeOfService ==
                                                                            'ride') {
                                                                          return Text(
                                                                            getJsonField(
                                                                              FFAppState().registerStep2,
                                                                              r'''$.vehicleCategory.category_name''',
                                                                            ).toString(),
                                                                            textAlign:
                                                                                TextAlign.start,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.poppins(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 14.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          );
                                                                        } else {
                                                                          return Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            children: [
                                                                              Text(
                                                                                functions.jsonToString(getJsonField(
                                                                                          FFAppState().registerStep2,
                                                                                          r'''$.vehicleSearch.name''',
                                                                                        )) ==
                                                                                        '2 Wheeler'
                                                                                    ? 'Bike'
                                                                                    : getJsonField(
                                                                                        FFAppState().registerStep2,
                                                                                        r'''$.vehicleSearch.name''',
                                                                                      ).toString(),
                                                                                textAlign: TextAlign.start,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.poppins(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      fontSize: 14.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              if (functions.jsonToInteger(getJsonField(
                                                                                    FFAppState().registerStep2,
                                                                                    r'''$.vehicleBodyType.value''',
                                                                                  )) !=
                                                                                  0)
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(6.0, 0.0, 0.0, 0.0),
                                                                                  child: Row(
                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                    children: [
                                                                                      if (functions.jsonToInteger(getJsonField(
                                                                                            FFAppState().registerStep2,
                                                                                            r'''$.vehicleBodyType.value''',
                                                                                          )) !=
                                                                                          0)
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 2.0, 0.0),
                                                                                          child: Text(
                                                                                            FFLocalizations.of(context).getText(
                                                                                              'v5hj5la5' /* ( */,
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
                                                                                          ),
                                                                                        ),
                                                                                      Builder(
                                                                                        builder: (context) {
                                                                                          if (functions.jsonToInteger(getJsonField(
                                                                                                FFAppState().registerStep2,
                                                                                                r'''$.vehicleBodyType.value''',
                                                                                              )) ==
                                                                                              2) {
                                                                                            return Text(
                                                                                              FFLocalizations.of(context).getText(
                                                                                                '3d0kmqax' /* Open */,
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
                                                                                              FFLocalizations.of(context).getText(
                                                                                                '3yl580mt' /* Close */,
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
                                                                                      if (functions.jsonToInteger(getJsonField(
                                                                                            FFAppState().registerStep2,
                                                                                            r'''$.vehicleBodyType.value''',
                                                                                          )) !=
                                                                                          0)
                                                                                        Padding(
                                                                                          padding: EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 0.0, 0.0),
                                                                                          child: Text(
                                                                                            FFLocalizations.of(context).getText(
                                                                                              '6aakrgut' /* ) */,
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
                                                                                          ),
                                                                                        ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                            ],
                                                                          );
                                                                        }
                                                                      },
                                                                    );
                                                                  } else {
                                                                    return Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '6ta93twc' /* Select Vehicle */,
                                                                      ),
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
                                                                                FlutterFlowTheme.of(context).inputHintColor,
                                                                            fontSize:
                                                                                13.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    );
                                                                  }
                                                                },
                                                              ),
                                                              Icon(
                                                                Icons
                                                                    .arrow_drop_down_sharp,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .inputBorderColor,
                                                                size: 35.0,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 7.0)),
                                                ),
                                              ),
                                              if ((_model.typeOfService ==
                                                      'ride') &&
                                                  (functions.jsonToString(
                                                          getJsonField(
                                                        FFAppState()
                                                            .registerStep2,
                                                        r'''$.vehicleBookType.booking_type''',
                                                      )) ==
                                                      'Ride'))
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 18.0, 0.0, 0.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'xlfhdk27' /* Are you willing to take an out... */,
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
                                                                        .inputTitleColor,
                                                                    fontSize:
                                                                        16.0,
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
                                                      Switch.adaptive(
                                                        value: _model
                                                            .outSwitchValue!,
                                                        onChanged:
                                                            (newValue) async {
                                                          safeSetState(() =>
                                                              _model.outSwitchValue =
                                                                  newValue);
                                                          if (newValue) {
                                                            logFirebaseEvent(
                                                                'DRIVER_REGISTER_2_OutSwitch_ON_TOGGLE_ON');
                                                            logFirebaseEvent(
                                                                'OutSwitch_update_app_state');
                                                            FFAppState()
                                                                    .OutstationUpdate =
                                                                _model
                                                                    .outSwitchValue!;
                                                            safeSetState(() {});
                                                            logFirebaseEvent(
                                                                'OutSwitch_update_page_state');
                                                            _model.isoutstation =
                                                                'yes';
                                                            safeSetState(() {});
                                                          } else {
                                                            logFirebaseEvent(
                                                                'DRIVER_REGISTER_2_OutSwitch_ON_TOGGLE_OF');
                                                            logFirebaseEvent(
                                                                'OutSwitch_update_app_state');
                                                            FFAppState()
                                                                    .OutstationUpdate =
                                                                _model
                                                                    .outSwitchValue!;
                                                            safeSetState(() {});
                                                            logFirebaseEvent(
                                                                'OutSwitch_update_page_state');
                                                            _model.isoutstation =
                                                                'no';
                                                            safeSetState(() {});
                                                          }
                                                        },
                                                        activeColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        activeTrackColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .buttonGreen,
                                                        inactiveTrackColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
                                                        inactiveThumbColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 15.0)),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 18.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'gv3jle0l' /* Year */,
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
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .inputTitleColor,
                                                          fontSize: 16.0,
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
                                                  InkWell(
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
                                                          'DRIVER_REGISTER_2_Container_vxzrxu20_ON_');
                                                      logFirebaseEvent(
                                                          'Container_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        useSafeArea: true,
                                                        context: context,
                                                        builder: (context) {
                                                          return WebViewAware(
                                                            child:
                                                                GestureDetector(
                                                              onTap: () {
                                                                FocusScope.of(
                                                                        context)
                                                                    .unfocus();
                                                                FocusManager
                                                                    .instance
                                                                    .primaryFocus
                                                                    ?.unfocus();
                                                              },
                                                              child: Padding(
                                                                padding: MediaQuery
                                                                    .viewInsetsOf(
                                                                        context),
                                                                child:
                                                                    YearSearchWidget(),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() =>
                                                              _model.year =
                                                                  value));

                                                      safeSetState(() {});
                                                    },
                                                    child: Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 50.0,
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
                                                              .inputBorderColor,
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    10.0,
                                                                    0.0,
                                                                    10.0,
                                                                    0.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Builder(
                                                              builder:
                                                                  (context) {
                                                                if (getJsonField(
                                                                      FFAppState()
                                                                          .registerStep2,
                                                                      r'''$.Year.name''',
                                                                    ) !=
                                                                    null) {
                                                                  return Text(
                                                                    getJsonField(
                                                                      FFAppState()
                                                                          .registerStep2,
                                                                      r'''$.Year.name''',
                                                                    ).toString(),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.poppins(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  );
                                                                } else {
                                                                  return Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'indtnvkc' /* Select Year */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.poppins(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).inputHintColor,
                                                                          fontSize:
                                                                              13.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  );
                                                                }
                                                              },
                                                            ),
                                                            Icon(
                                                              Icons
                                                                  .arrow_drop_down_sharp,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .inputBorderColor,
                                                              size: 35.0,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 7.0)),
                                              ),
                                            ),
                                            if (functions
                                                    .jsontoBool(getJsonField(
                                                  FFAppState().registerStep2,
                                                  r'''$.vehicleBookType.color_need''',
                                                ).toString()) ==
                                                true)
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'lagadmh0' /* Color */,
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
                                                                    .inputTitleColor,
                                                                fontSize: 16.0,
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
                                                    InkWell(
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
                                                            'DRIVER_REGISTER_2_Container_4rtvjsaz_ON_');
                                                        logFirebaseEvent(
                                                            'Container_bottom_sheet');
                                                        await showModalBottomSheet(
                                                          isScrollControlled:
                                                              true,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          enableDrag: false,
                                                          useSafeArea: true,
                                                          context: context,
                                                          builder: (context) {
                                                            return WebViewAware(
                                                              child:
                                                                  GestureDetector(
                                                                onTap: () {
                                                                  FocusScope.of(
                                                                          context)
                                                                      .unfocus();
                                                                  FocusManager
                                                                      .instance
                                                                      .primaryFocus
                                                                      ?.unfocus();
                                                                },
                                                                child: Padding(
                                                                  padding: MediaQuery
                                                                      .viewInsetsOf(
                                                                          context),
                                                                  child:
                                                                      VehicleColorSearchWidget(),
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ).then((value) =>
                                                            safeSetState(() =>
                                                                _model.color =
                                                                    value));

                                                        safeSetState(() {});
                                                      },
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .inputBorderColor,
                                                            width: 1.0,
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      10.0,
                                                                      0.0,
                                                                      10.0,
                                                                      0.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Builder(
                                                                builder:
                                                                    (context) {
                                                                  if (getJsonField(
                                                                        FFAppState()
                                                                            .registerStep2,
                                                                        r'''$.Color.name''',
                                                                      ) !=
                                                                      null) {
                                                                    return Text(
                                                                      getJsonField(
                                                                        FFAppState()
                                                                            .registerStep2,
                                                                        r'''$.Color.name''',
                                                                      ).toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.poppins(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                14.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    );
                                                                  } else {
                                                                    return Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'v5uv2s6x' /* Select Color */,
                                                                      ),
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
                                                                                FlutterFlowTheme.of(context).inputHintColor,
                                                                            fontSize:
                                                                                13.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    );
                                                                  }
                                                                },
                                                              ),
                                                              Icon(
                                                                Icons
                                                                    .arrow_drop_down_sharp,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .inputBorderColor,
                                                                size: 35.0,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 7.0)),
                                                ),
                                              ),
                                          ].divide(SizedBox(width: 15.0)),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 18.0, 0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 7.0),
                                              child: Text(
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  'tntr3ov2' /* Vehicle Registration Number */,
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .inputTitleColor,
                                                      fontSize: 16.0,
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
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                logFirebaseEvent(
                                                    'DRIVER_REGISTER_2_Container_uxc7qt0w_ON_');
                                                logFirebaseEvent(
                                                    'Container_bottom_sheet');
                                                await showModalBottomSheet(
                                                  isScrollControlled: true,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  enableDrag: false,
                                                  useSafeArea: true,
                                                  context: context,
                                                  builder: (context) {
                                                    return WebViewAware(
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(context)
                                                              .unfocus();
                                                          FocusManager.instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child: Padding(
                                                          padding: MediaQuery
                                                              .viewInsetsOf(
                                                                  context),
                                                          child:
                                                              VehicleNumberWidget(
                                                            vehicleNumber: _model
                                                                .vehicleNumber,
                                                            refreshAction:
                                                                () async {
                                                              logFirebaseEvent(
                                                                  '_update_page_state');
                                                              _model.vehicleNumber =
                                                                  FFAppState()
                                                                      .dummyTextExecallback;
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  '_update_app_state');
                                                              FFAppState()
                                                                      .registerStep2 =
                                                                  functions.registerForm2Json(
                                                                      'number',
                                                                      functions.stringToJasonEncode(
                                                                          'name',
                                                                          _model
                                                                              .vehicleNumber),
                                                                      FFAppState()
                                                                          .registerStep2)!;
                                                              FFAppState()
                                                                  .update(
                                                                      () {});
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ).then((value) =>
                                                    safeSetState(() {}));
                                              },
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 51.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .containerBorder,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(10.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Builder(
                                                        builder: (context) {
                                                          if ((_model.vehicleNumber !=
                                                                      '') &&
                                                              (_model.vehicleNumber !=
                                                                  'null')) {
                                                            return Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                functions
                                                                    .stringCaptalization(
                                                                        _model
                                                                            .vehicleNumber),
                                                                '-',
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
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
                                                                    fontSize:
                                                                        14.0,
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
                                                            );
                                                          } else {
                                                            return Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'uouasu9d' /* Enter Vehicle Registration Num... */,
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
                                                                        .inputHintColor,
                                                                    fontSize:
                                                                        13.0,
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
                                                            );
                                                          }
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            if (_model.vehicleNumberValidation)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        4.0, 3.0, 0.0, 0.0),
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    '73buo4ms' /* Vehicle Registration Number Re... */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font:
                                                            GoogleFonts.poppins(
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
                                                                .error,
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
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 1.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 20.0, 0.0, 0.0),
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  logFirebaseEvent(
                                                      'DRIVER_REGISTER_2_SubmitButton_ON_TAP');
                                                  var _shouldSetState = false;
                                                  logFirebaseEvent(
                                                      'SubmitButton_validate_form');
                                                  if (_model.formKey
                                                              .currentState ==
                                                          null ||
                                                      !_model
                                                          .formKey.currentState!
                                                          .validate()) {
                                                    return;
                                                  }
                                                  if (_model.typeOfService ==
                                                      'ride') {
                                                    logFirebaseEvent(
                                                        'SubmitButton_action_block');
                                                    _model.rideValidation =
                                                        await action_blocks
                                                            .rideValidation(
                                                      context,
                                                      vehicleSearch:
                                                          getJsonField(
                                                        FFAppState()
                                                            .registerStep2,
                                                        r'''$.vehicleSearch''',
                                                      ),
                                                    );
                                                    _shouldSetState = true;
                                                    if (!_model
                                                        .rideValidation!) {
                                                      if (_shouldSetState)
                                                        safeSetState(() {});
                                                      return;
                                                    }
                                                  } else {
                                                    logFirebaseEvent(
                                                        'SubmitButton_action_block');
                                                    _model.cargoValidation =
                                                        await action_blocks
                                                            .cargoValidation(
                                                      context,
                                                      cargoSearch: getJsonField(
                                                        FFAppState()
                                                            .registerStep2,
                                                        r'''$.vehicleSearch''',
                                                      ),
                                                    );
                                                    _shouldSetState = true;
                                                    if (!_model
                                                        .cargoValidation!) {
                                                      if (_shouldSetState)
                                                        safeSetState(() {});
                                                      return;
                                                    }
                                                  }

                                                  if (((getJsonField(
                                                                FFAppState()
                                                                    .registerStep2,
                                                                r'''$.Color.name''',
                                                              ) !=
                                                              null) &&
                                                          (functions.jsontoBool(
                                                                  getJsonField(
                                                                FFAppState()
                                                                    .registerStep2,
                                                                r'''$.vehicleBookType.color_need''',
                                                              ).toString()) ==
                                                              true)) ||
                                                      (functions.jsontoBool(
                                                              getJsonField(
                                                            FFAppState()
                                                                .registerStep2,
                                                            r'''$.vehicleBookType.color_need''',
                                                          ).toString()) !=
                                                          true)) {
                                                    if (getJsonField(
                                                          FFAppState()
                                                              .registerStep2,
                                                          r'''$.vehicleSearch.name''',
                                                        ) !=
                                                        null) {
                                                      if (getJsonField(
                                                            FFAppState()
                                                                .registerStep2,
                                                            r'''$.Year.name''',
                                                          ) !=
                                                          null) {
                                                        if (getJsonField(
                                                              FFAppState()
                                                                  .registerStep2,
                                                              r'''$.number.name''',
                                                            ) !=
                                                            null) {
                                                          logFirebaseEvent(
                                                              'SubmitButton_backend_call');
                                                          _model.checkvehiclenumber =
                                                              await NewCargoBookingGroup
                                                                  .checkVehicleExistWithDriverCall
                                                                  .call(
                                                            authToken:
                                                                FFAppState()
                                                                    .authtoken,
                                                            graphurl:
                                                                FFAppConstants
                                                                    .graphqlurl,
                                                            vehicleNumber: _model
                                                                .vehicleNumber,
                                                            driverId:
                                                                FFAppState()
                                                                    .DriverId,
                                                          );

                                                          _shouldSetState =
                                                              true;
                                                          if (NewCargoBookingGroup
                                                                  .checkVehicleExistWithDriverCall
                                                                  .count(
                                                                (_model.checkvehiclenumber
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ) ==
                                                              0) {
                                                            logFirebaseEvent(
                                                                'SubmitButton_backend_call');
                                                            _model.checkVehicleNumberExistRes =
                                                                await DriverDetailApisGroup
                                                                    .checkVehicleNumberExistCall
                                                                    .call(
                                                              authToken:
                                                                  FFAppState()
                                                                      .authtoken,
                                                              number: functions
                                                                  .jsonToString(
                                                                      getJsonField(
                                                                FFAppState()
                                                                    .registerStep2,
                                                                r'''$.number''',
                                                              )),
                                                              cargoBoolean:
                                                                  functions.jsonToString(
                                                                              getJsonField(
                                                                            FFAppState().registerStep2,
                                                                            r'''$.rideOrcargo''',
                                                                          )) ==
                                                                          'Cargo'
                                                                      ? true
                                                                      : false,
                                                              rideBoolean:
                                                                  functions.jsonToString(
                                                                              getJsonField(
                                                                            FFAppState().registerStep2,
                                                                            r'''$.rideOrcargo''',
                                                                          )) ==
                                                                          'Ride'
                                                                      ? true
                                                                      : false,
                                                              graphurl:
                                                                  FFAppConstants
                                                                      .graphqlurl,
                                                            );

                                                            _shouldSetState =
                                                                true;
                                                            if (DriverDetailApisGroup
                                                                    .checkVehicleNumberExistCall
                                                                    .vehicleList(
                                                                      (_model.checkVehicleNumberExistRes
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                    )
                                                                    ?.length ==
                                                                0) {
                                                              logFirebaseEvent(
                                                                  'SubmitButton_backend_call');
                                                              _model.outstationupdate =
                                                                  await DriverAPIGroup
                                                                      .driverUpdateOutstationAndHelperCall
                                                                      .call(
                                                                authToken:
                                                                    FFAppState()
                                                                        .authtoken,
                                                                driverId:
                                                                    FFAppState()
                                                                        .DriverId,
                                                                isDriverHelper:
                                                                    false,
                                                                isOutstation: _model
                                                                    .outSwitchValue,
                                                                graphurl:
                                                                    FFAppConstants
                                                                        .graphqlurl,
                                                              );

                                                              _shouldSetState =
                                                                  true;
                                                              logFirebaseEvent(
                                                                  'SubmitButton_backend_call');
                                                              _model.vehicleUpdateRes =
                                                                  await DriverAPIGroup
                                                                      .vehiclePostCall
                                                                      .call(
                                                                authToken:
                                                                    FFAppState()
                                                                        .authtoken,
                                                                vehicleType:
                                                                    getJsonField(
                                                                  FFAppState()
                                                                      .registerStep2,
                                                                  r'''$.vehicleSearch.id''',
                                                                ),
                                                                year: functions
                                                                    .changeStringToInt(
                                                                        getJsonField(
                                                                  FFAppState()
                                                                      .registerStep2,
                                                                  r'''$.Year.name''',
                                                                ).toString()),
                                                                number: functions
                                                                    .stringCaptalization(
                                                                        getJsonField(
                                                                  FFAppState()
                                                                      .registerStep2,
                                                                  r'''$.number.name''',
                                                                ).toString()),
                                                                rideBoolean:
                                                                    _model.typeOfService !=
                                                                            'ride'
                                                                        ? true
                                                                        : false,
                                                                cargoBoolean:
                                                                    _model.typeOfService ==
                                                                            'cargo'
                                                                        ? true
                                                                        : false,
                                                                bookingType:
                                                                    getJsonField(
                                                                  FFAppState()
                                                                      .registerStep2,
                                                                  r'''$.vehicleBookType.id''',
                                                                ),
                                                                owner:
                                                                    FFAppState()
                                                                        .DriverId,
                                                                color: functions.jsontoBool(
                                                                            getJsonField(
                                                                          FFAppState()
                                                                              .registerStep2,
                                                                          r'''$.vehicleBookType.color_need''',
                                                                        )
                                                                                .toString()) ==
                                                                        true
                                                                    ? functions
                                                                        .jsonToString(
                                                                            getJsonField(
                                                                        FFAppState()
                                                                            .registerStep2,
                                                                        r'''$.Color.name''',
                                                                      ))
                                                                    : '',
                                                                bodyTypeId: (getJsonField(
                                                                              FFAppState().registerStep2,
                                                                              r'''$.vehicleBodyType.value''',
                                                                            ) ==
                                                                            null) ||
                                                                        (functions.jsonToInteger(getJsonField(
                                                                              FFAppState().registerStep2,
                                                                              r'''$.vehicleBodyType.value''',
                                                                            )) ==
                                                                            0)
                                                                    ? 1
                                                                    : getJsonField(
                                                                        FFAppState()
                                                                            .registerStep2,
                                                                        r'''$.vehicleBodyType.value''',
                                                                      ),
                                                                graphurl:
                                                                    FFAppConstants
                                                                        .graphqlurl,
                                                              );

                                                              _shouldSetState =
                                                                  true;
                                                              if ((_model
                                                                      .vehicleUpdateRes
                                                                      ?.succeeded ??
                                                                  true)) {
                                                                if (_model
                                                                        .typeOfService ==
                                                                    'ride') {
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_backend_call');
                                                                  _model.driverVehicleIdUpdateRes =
                                                                      await DriverDetailApisGroup
                                                                          .vehicleIdUpdateCall
                                                                          .call(
                                                                    authToken:
                                                                        FFAppState()
                                                                            .authtoken,
                                                                    vehicleId: DriverAPIGroup
                                                                        .vehiclePostCall
                                                                        .vehicleId(
                                                                      (_model.vehicleUpdateRes
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                    ),
                                                                    id: FFAppState()
                                                                        .DriverId,
                                                                    rideBoolean:
                                                                        true,
                                                                    cargoBoolean:
                                                                        false,
                                                                    graphurl:
                                                                        FFAppConstants
                                                                            .graphqlurl,
                                                                  );

                                                                  _shouldSetState =
                                                                      true;
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_backend_call');
                                                                  _model.ridebooleanupdate =
                                                                      await DriverDetailApisGroup
                                                                          .rideBooleanUpdateCall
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

                                                                  _shouldSetState =
                                                                      true;
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_update_app_state');
                                                                  FFAppState()
                                                                          .isRide =
                                                                      true;
                                                                  FFAppState()
                                                                      .update(
                                                                          () {});
                                                                } else {
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_backend_call');
                                                                  _model.drivercargoVehicleIdUpdateRes =
                                                                      await DriverAPIGroup
                                                                          .cargoVehicleIdUpdateCall
                                                                          .call(
                                                                    id: FFAppState()
                                                                        .DriverId,
                                                                    cargoVehicleId:
                                                                        DriverAPIGroup
                                                                            .vehiclePostCall
                                                                            .vehicleId(
                                                                      (_model.vehicleUpdateRes
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                    ),
                                                                    authToken:
                                                                        FFAppState()
                                                                            .authtoken,
                                                                    graphurl:
                                                                        FFAppConstants
                                                                            .graphqlurl,
                                                                  );

                                                                  _shouldSetState =
                                                                      true;
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_backend_call');
                                                                  _model.cargobooleanupdate =
                                                                      await DriverDetailApisGroup
                                                                          .cargoBooleanUpdateCall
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

                                                                  _shouldSetState =
                                                                      true;
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_update_app_state');
                                                                  FFAppState()
                                                                          .isCargo =
                                                                      true;
                                                                  FFAppState()
                                                                      .update(
                                                                          () {});
                                                                }

                                                                if (isWeb) {
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_update_page_state');
                                                                  _model.step =
                                                                      'step3';
                                                                  safeSetState(
                                                                      () {});
                                                                } else {
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_request_permissions');
                                                                  await requestPermission(
                                                                      cameraPermission);
                                                                  logFirebaseEvent(
                                                                      'SubmitButton_update_page_state');
                                                                  _model.step =
                                                                      'step3';
                                                                  safeSetState(
                                                                      () {});
                                                                }

                                                                logFirebaseEvent(
                                                                    'SubmitButton_update_app_state');
                                                                FFAppState()
                                                                        .progressPage =
                                                                    'register3';
                                                                FFAppState()
                                                                    .update(
                                                                        () {});
                                                                logFirebaseEvent(
                                                                    'SubmitButton_action_block');
                                                                await action_blocks
                                                                    .updatedriverregistrationstatus(
                                                                  context,
                                                                  status:
                                                                      'register3',
                                                                );
                                                                if (_shouldSetState)
                                                                  safeSetState(
                                                                      () {});
                                                                return;
                                                              } else {
                                                                logFirebaseEvent(
                                                                    'SubmitButton_custom_action');
                                                                await actions
                                                                    .showToastMessage(
                                                                  context,
                                                                  'Unable to submit the form...',
                                                                  'success',
                                                                  3,
                                                                );
                                                                if (_shouldSetState)
                                                                  safeSetState(
                                                                      () {});
                                                                return;
                                                              }
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'SubmitButton_custom_action');
                                                              await actions
                                                                  .showToastMessage(
                                                                context,
                                                                'This Vehicle Number is already exist',
                                                                'success',
                                                                5,
                                                              );
                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                          } else {
                                                            logFirebaseEvent(
                                                                'SubmitButton_backend_call');
                                                            _model.updateVehicleNumberAO =
                                                                await NewCargoBookingGroup
                                                                    .updateVehicleNumberCall
                                                                    .call(
                                                              vehicleId:
                                                                  NewCargoBookingGroup
                                                                      .checkVehicleExistWithDriverCall
                                                                      .vehicleId(
                                                                (_model.checkvehiclenumber
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ),
                                                              vehicletypeId:
                                                                  getJsonField(
                                                                FFAppState()
                                                                    .registerStep2,
                                                                r'''$.vehicleSearch.id''',
                                                              ),
                                                              year: functions
                                                                  .changeStringToInt(
                                                                      getJsonField(
                                                                FFAppState()
                                                                    .registerStep2,
                                                                r'''$.Year.name''',
                                                              ).toString()),
                                                              number: functions
                                                                  .stringCaptalization(
                                                                      getJsonField(
                                                                FFAppState()
                                                                    .registerStep2,
                                                                r'''$.number.name''',
                                                              ).toString()),
                                                              cargoBoolean:
                                                                  _model.typeOfService ==
                                                                          'cargo'
                                                                      ? true
                                                                      : false,
                                                              rideBoolean:
                                                                  _model.typeOfService !=
                                                                          'ride'
                                                                      ? true
                                                                      : false,
                                                              color: functions.jsontoBool(
                                                                          getJsonField(
                                                                        FFAppState()
                                                                            .registerStep2,
                                                                        r'''$.vehicleBookType.color_need''',
                                                                      )
                                                                              .toString()) ==
                                                                      true
                                                                  ? functions
                                                                      .jsonToString(
                                                                          getJsonField(
                                                                      FFAppState()
                                                                          .registerStep2,
                                                                      r'''$.Color.name''',
                                                                    ))
                                                                  : '',
                                                              bodyTypeId: (getJsonField(
                                                                            FFAppState().registerStep2,
                                                                            r'''$.vehicleBodyType.value''',
                                                                          ) ==
                                                                          null) ||
                                                                      (functions.jsonToInteger(getJsonField(
                                                                            FFAppState().registerStep2,
                                                                            r'''$.vehicleBodyType.value''',
                                                                          )) ==
                                                                          0)
                                                                  ? 1
                                                                  : getJsonField(
                                                                      FFAppState()
                                                                          .registerStep2,
                                                                      r'''$.vehicleBodyType.value''',
                                                                    ),
                                                              bookingType:
                                                                  getJsonField(
                                                                FFAppState()
                                                                    .registerStep2,
                                                                r'''$.vehicleBookType.id''',
                                                              ),
                                                              authToken:
                                                                  FFAppState()
                                                                      .authtoken,
                                                              graphurl:
                                                                  FFAppConstants
                                                                      .graphqlurl,
                                                            );

                                                            _shouldSetState =
                                                                true;
                                                            if ((_model
                                                                    .updateVehicleNumberAO
                                                                    ?.succeeded ??
                                                                true)) {
                                                              logFirebaseEvent(
                                                                  'SubmitButton_update_page_state');
                                                              _model.step =
                                                                  'step3';
                                                              safeSetState(
                                                                  () {});
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'SubmitButton_request_permissions');
                                                              await requestPermission(
                                                                  cameraPermission);
                                                              logFirebaseEvent(
                                                                  'SubmitButton_update_page_state');
                                                              _model.step =
                                                                  'step3';
                                                              safeSetState(
                                                                  () {});
                                                            }
                                                          }
                                                        } else {
                                                          logFirebaseEvent(
                                                              'SubmitButton_custom_action');
                                                          await actions
                                                              .showToastMessage(
                                                            context,
                                                            'Vehicle Number is Required...',
                                                            'success',
                                                            5,
                                                          );
                                                          if (_shouldSetState)
                                                            safeSetState(() {});
                                                          return;
                                                        }
                                                      } else {
                                                        logFirebaseEvent(
                                                            'SubmitButton_custom_action');
                                                        await actions
                                                            .showToastMessage(
                                                          context,
                                                          'Vehicle Year is Required...',
                                                          'success',
                                                          5,
                                                        );
                                                        if (_shouldSetState)
                                                          safeSetState(() {});
                                                        return;
                                                      }
                                                    } else {
                                                      logFirebaseEvent(
                                                          'SubmitButton_custom_action');
                                                      await actions
                                                          .showToastMessage(
                                                        context,
                                                        'Vehicle Type is Required...',
                                                        'success',
                                                        5,
                                                      );
                                                    }
                                                  } else {
                                                    logFirebaseEvent(
                                                        'SubmitButton_custom_action');
                                                    await actions
                                                        .showToastMessage(
                                                      context,
                                                      'Vehicle Color is Required...',
                                                      'success',
                                                      5,
                                                    );
                                                    if (_shouldSetState)
                                                      safeSetState(() {});
                                                    return;
                                                  }

                                                  if (_shouldSetState)
                                                    safeSetState(() {});
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'kdrgyfqs' /* CONTINUE */,
                                                ),
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 50.0,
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
                                                  borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ),
                                          ].addToEnd(SizedBox(height: 15.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ]
                                    .divide(SizedBox(height: 1.0))
                                    .addToEnd(SizedBox(height: 15.0)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return FutureBuilder<ApiCallResponse>(
                  future: _model
                      .driverPersonalDocument(
                    requestFn: () =>
                        DriverDocumentGroup.driverPersonalDocumentCall.call(
                      driverId: FFAppState().DriverId,
                      authToken: FFAppState().authtoken,
                      graphurl: FFAppConstants.graphqlurl,
                    ),
                  )
                      .then((result) {
                    _model.apiRequestCompleted1 = true;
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
                    final columnDriverPersonalDocumentResponse = snapshot.data!;

                    return SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FutureBuilder<ApiCallResponse>(
                            future: _model
                                .driverDocumentView(
                              requestFn: () =>
                                  DriverAPIGroup.driverDocumentsViewsCall.call(
                                id: FFAppState().DriverId,
                                authToken: FFAppState().authtoken,
                                vehicleType: _model.typeOfService == 'ride'
                                    ? 'ride'
                                    : 'cargo',
                                graphurl: FFAppConstants.graphqlurl,
                              ),
                            )
                                .then((result) {
                              _model.apiRequestCompleted2 = true;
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
                                        FlutterFlowTheme.of(context)
                                            .buttonGreen,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              final doceumentStatusDriverDocumentsViewsResponse =
                                  snapshot.data!;

                              return SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'j1s4vq5f' /* Step 3 of 3 */,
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
                                                .swipeColor,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(15.0),
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 8.0,
                                              color: Color(0x1B000000),
                                              offset: Offset(
                                                0.0,
                                                0.0,
                                              ),
                                              spreadRadius: 2.0,
                                            )
                                          ],
                                          borderRadius:
                                              BorderRadius.circular(11.0),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 12.0, 0.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'DRIVER_REGISTER_2_Column_lq0e0x7t_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Column_bottom_sheet');
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    enableDrag: false,
                                                    useSafeArea: true,
                                                    context: context,
                                                    builder: (context) {
                                                      return WebViewAware(
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            FocusScope.of(
                                                                    context)
                                                                .unfocus();
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child: Padding(
                                                            padding: MediaQuery
                                                                .viewInsetsOf(
                                                                    context),
                                                            child:
                                                                DriverLicenceWidget(
                                                              rideorcargo:
                                                                  _model.typeOfService ==
                                                                          'ride'
                                                                      ? 'ride'
                                                                      : 'cargo',
                                                              refreshAction:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    '_refresh_database_request');
                                                                safeSetState(
                                                                    () {
                                                                  _model
                                                                      .clearDriverDocumentViewCache();
                                                                  _model.apiRequestCompleted2 =
                                                                      false;
                                                                });
                                                                await _model
                                                                    .waitForApiRequestCompleted2();
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() =>
                                                          _model.licenceStatus =
                                                              value));

                                                  safeSetState(() {});
                                                },
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  12.0,
                                                                  10.0,
                                                                  12.0,
                                                                  10.0),
                                                      child: Row(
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
                                                              'opon6iay' /* Driver Licence */,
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
                                                                      19.0,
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
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              if ((DriverAPIGroup
                                                                          .driverDocumentsViewsCall
                                                                          .driverLicenseisupload(
                                                                        doceumentStatusDriverDocumentsViewsResponse
                                                                            .jsonBody,
                                                                      ) ==
                                                                      'yes') &&
                                                                  (DriverAPIGroup
                                                                          .driverDocumentsViewsCall
                                                                          .driverLicenseBackisupload(
                                                                        doceumentStatusDriverDocumentsViewsResponse
                                                                            .jsonBody,
                                                                      ) ==
                                                                      'yes'))
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .chatRightBorder,
                                                                  size: 20.0,
                                                                ),
                                                              Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .chatRightBorder,
                                                                size: 22.0,
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 10.0)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Divider(
                                                          thickness: 1.0,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .containerBorder,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                logFirebaseEvent(
                                                    'DRIVER_REGISTER_2_Column_hsrbfr47_ON_TAP');
                                                logFirebaseEvent(
                                                    'Column_bottom_sheet');
                                                await showModalBottomSheet(
                                                  isScrollControlled: true,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  enableDrag: false,
                                                  useSafeArea: true,
                                                  context: context,
                                                  builder: (context) {
                                                    return WebViewAware(
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(context)
                                                              .unfocus();
                                                          FocusManager.instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child: Padding(
                                                          padding: MediaQuery
                                                              .viewInsetsOf(
                                                                  context),
                                                          child: RcBookWidget(
                                                            rideorcargo:
                                                                _model.typeOfService ==
                                                                        'ride'
                                                                    ? 'ride'
                                                                    : 'cargo',
                                                            refreshAction:
                                                                () async {
                                                              logFirebaseEvent(
                                                                  '_refresh_database_request');
                                                              safeSetState(() {
                                                                _model
                                                                    .clearDriverDocumentViewCache();
                                                                _model.apiRequestCompleted2 =
                                                                    false;
                                                              });
                                                              await _model
                                                                  .waitForApiRequestCompleted2();
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ).then((value) => safeSetState(
                                                    () => _model.rcBookStatus =
                                                        value));

                                                safeSetState(() {});
                                              },
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                12.0,
                                                                10.0,
                                                                12.0,
                                                                10.0),
                                                    child: Row(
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
                                                            'v0ehrvav' /* RC Book */,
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
                                                                fontSize: 19.0,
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
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            if (DriverAPIGroup
                                                                    .driverDocumentsViewsCall
                                                                    .rcBookFrontisupload(
                                                                  doceumentStatusDriverDocumentsViewsResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                'yes')
                                                              Icon(
                                                                Icons
                                                                    .check_circle_outline,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .chatRightBorder,
                                                                size: 20.0,
                                                              ),
                                                            Icon(
                                                              Icons
                                                                  .arrow_forward_ios,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .chatRightBorder,
                                                              size: 22.0,
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 10.0)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Divider(
                                                        thickness: 1.0,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .containerBorder,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                logFirebaseEvent(
                                                    'DRIVER_REGISTER_2_Column_m2mk9d08_ON_TAP');
                                                logFirebaseEvent(
                                                    'Column_bottom_sheet');
                                                await showModalBottomSheet(
                                                  isScrollControlled: true,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  enableDrag: false,
                                                  useSafeArea: true,
                                                  context: context,
                                                  builder: (context) {
                                                    return WebViewAware(
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(context)
                                                              .unfocus();
                                                          FocusManager.instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child: Padding(
                                                          padding: MediaQuery
                                                              .viewInsetsOf(
                                                                  context),
                                                          child:
                                                              AadarDriverWidget(
                                                            refreshAction:
                                                                () async {
                                                              logFirebaseEvent(
                                                                  '_refresh_database_request');
                                                              safeSetState(() {
                                                                _model
                                                                    .clearDriverPersonalDocumentCache();
                                                                _model.apiRequestCompleted1 =
                                                                    false;
                                                              });
                                                              await _model
                                                                  .waitForApiRequestCompleted1();
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ).then((value) =>
                                                    safeSetState(() {}));
                                              },
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                12.0,
                                                                10.0,
                                                                12.0,
                                                                10.0),
                                                    child: Row(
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
                                                            'fg7rouvz' /* Aadhar Card */,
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
                                                                fontSize: 19.0,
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
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            if (DriverDocumentGroup
                                                                    .driverPersonalDocumentCall
                                                                    .isUploadDriverAadhar(
                                                                  columnDriverPersonalDocumentResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                'yes')
                                                              Icon(
                                                                Icons
                                                                    .check_circle_outline,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .chatRightBorder,
                                                                size: 20.0,
                                                              ),
                                                            Icon(
                                                              Icons
                                                                  .arrow_forward_ios,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .chatRightBorder,
                                                              size: 22.0,
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 10.0)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Divider(
                                                        thickness: 1.0,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .containerBorder,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            if (DriverDocumentGroup
                                                    .driverPersonalDocumentCall
                                                    .registrationType(
                                                  columnDriverPersonalDocumentResponse
                                                      .jsonBody,
                                                ) ==
                                                'company')
                                              InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'DRIVER_REGISTER_2_Column_dkqawxmc_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Column_bottom_sheet');
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    enableDrag: false,
                                                    useSafeArea: true,
                                                    context: context,
                                                    builder: (context) {
                                                      return WebViewAware(
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            FocusScope.of(
                                                                    context)
                                                                .unfocus();
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child: Padding(
                                                            padding: MediaQuery
                                                                .viewInsetsOf(
                                                                    context),
                                                            child:
                                                                AadarOwnerWidget(
                                                              refreshAction:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    '_refresh_database_request');
                                                                safeSetState(
                                                                    () {
                                                                  _model
                                                                      .clearDriverPersonalDocumentCache();
                                                                  _model.apiRequestCompleted1 =
                                                                      false;
                                                                });
                                                                await _model
                                                                    .waitForApiRequestCompleted1();
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() {}));
                                                },
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  12.0,
                                                                  10.0,
                                                                  12.0,
                                                                  10.0),
                                                      child: Row(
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
                                                              '21tdz5sp' /* Owner Aadhar Card */,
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
                                                                      19.0,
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
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              if (DriverDocumentGroup
                                                                      .driverPersonalDocumentCall
                                                                      .isUploadOwnerAadhar(
                                                                    columnDriverPersonalDocumentResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'yes')
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .chatRightBorder,
                                                                  size: 20.0,
                                                                ),
                                                              Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .chatRightBorder,
                                                                size: 22.0,
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 10.0)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Divider(
                                                          thickness: 1.0,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .containerBorder,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                logFirebaseEvent(
                                                    'DRIVER_REGISTER_2_Column_4xf6dn45_ON_TAP');
                                                logFirebaseEvent(
                                                    'Column_bottom_sheet');
                                                await showModalBottomSheet(
                                                  isScrollControlled: true,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  enableDrag: false,
                                                  useSafeArea: true,
                                                  context: context,
                                                  builder: (context) {
                                                    return WebViewAware(
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(context)
                                                              .unfocus();
                                                          FocusManager.instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child: Padding(
                                                          padding: MediaQuery
                                                              .viewInsetsOf(
                                                                  context),
                                                          child:
                                                              DriverImageWidget(
                                                            rideorcargo:
                                                                _model.typeOfService ==
                                                                        'ride'
                                                                    ? 'ride'
                                                                    : 'cargo',
                                                            refreshAction:
                                                                () async {
                                                              logFirebaseEvent(
                                                                  '_refresh_database_request');
                                                              safeSetState(() {
                                                                _model
                                                                    .clearDriverDocumentViewCache();
                                                                _model.apiRequestCompleted2 =
                                                                    false;
                                                              });
                                                              await _model
                                                                  .waitForApiRequestCompleted2();
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ).then((value) => safeSetState(
                                                    () => _model
                                                            .driverImageStatus =
                                                        value));

                                                safeSetState(() {});
                                              },
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                12.0,
                                                                10.0,
                                                                12.0,
                                                                10.0),
                                                    child: Row(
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
                                                            'oqy6zf6g' /* Profile Photo */,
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
                                                                fontSize: 19.0,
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
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            if (DriverAPIGroup
                                                                    .driverDocumentsViewsCall
                                                                    .driverProfileisupload(
                                                                  doceumentStatusDriverDocumentsViewsResponse
                                                                      .jsonBody,
                                                                ) ==
                                                                'yes')
                                                              Icon(
                                                                Icons
                                                                    .check_circle_outline,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .chatRightBorder,
                                                                size: 20.0,
                                                              ),
                                                            Icon(
                                                              Icons
                                                                  .arrow_forward_ios,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .chatRightBorder,
                                                              size: 22.0,
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 10.0)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Divider(
                                                        thickness: 1.0,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .containerBorder,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 12.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'DRIVER_REGISTER_2_Column_d7fxtt64_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Column_bottom_sheet');
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    enableDrag: false,
                                                    useSafeArea: true,
                                                    context: context,
                                                    builder: (context) {
                                                      return WebViewAware(
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            FocusScope.of(
                                                                    context)
                                                                .unfocus();
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child: Padding(
                                                            padding: MediaQuery
                                                                .viewInsetsOf(
                                                                    context),
                                                            child:
                                                                InsuranceWidget(
                                                              rideorcargo:
                                                                  _model.typeOfService ==
                                                                          'ride'
                                                                      ? 'ride'
                                                                      : 'cargo',
                                                              refreshAction:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    '_refresh_database_request');
                                                                safeSetState(
                                                                    () {
                                                                  _model
                                                                      .clearDriverDocumentViewCache();
                                                                  _model.apiRequestCompleted2 =
                                                                      false;
                                                                });
                                                                await _model
                                                                    .waitForApiRequestCompleted2();
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() => _model
                                                              .insuranceStatus =
                                                          value));

                                                  safeSetState(() {});
                                                },
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  12.0,
                                                                  10.0,
                                                                  12.0,
                                                                  10.0),
                                                      child: Row(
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
                                                              'abo76eys' /* Insurance */,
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
                                                                      19.0,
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
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              if (DriverAPIGroup
                                                                      .driverDocumentsViewsCall
                                                                      .insuranceisuploadfront(
                                                                    doceumentStatusDriverDocumentsViewsResponse
                                                                        .jsonBody,
                                                                  ) ==
                                                                  'yes')
                                                                Icon(
                                                                  Icons
                                                                      .check_circle_outline,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .chatRightBorder,
                                                                  size: 20.0,
                                                                ),
                                                              Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .chatRightBorder,
                                                                size: 22.0,
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 10.0)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          15.0, 25.0, 15.0, 0.0),
                                      child: FFButtonWidget(
                                        onPressed: () async {
                                          logFirebaseEvent(
                                              'DRIVER_REGISTER_2_PAGE_SUBMIT_BTN_ON_TAP');
                                          var _shouldSetState = false;
                                          logFirebaseEvent(
                                              'Button_backend_call');
                                          _model.driverAttachmentStatusResponse =
                                              await DriverAPIGroup
                                                  .driverAttachmentCheckListCall
                                                  .call(
                                            authToken: FFAppState().authtoken,
                                            driverId: FFAppState().DriverId,
                                            rideType: _model.typeOfService,
                                            graphurl: FFAppConstants.graphqlurl,
                                          );

                                          _shouldSetState = true;
                                          if ((_model
                                                  .driverAttachmentStatusResponse
                                                  ?.succeeded ??
                                              true)) {
                                            if (DriverAPIGroup
                                                    .driverAttachmentCheckListCall
                                                    .sts(
                                                  (_model.driverAttachmentStatusResponse
                                                          ?.jsonBody ??
                                                      ''),
                                                ) ==
                                                'Success') {
                                              logFirebaseEvent(
                                                  'Button_update_app_state');
                                              FFAppState().rideOrCargo =
                                                  _model.typeOfService == 'ride'
                                                      ? 'ride'
                                                      : 'cargo';
                                              FFAppState().registerStep2 = null;
                                              FFAppState().progressPage =
                                                  'completed';
                                              FFAppState().update(() {});
                                              logFirebaseEvent(
                                                  'Button_action_block');
                                              await action_blocks
                                                  .updatedriverregistrationstatus(
                                                context,
                                                status: 'completed',
                                              );
                                              logFirebaseEvent(
                                                  'Button_action_block');
                                              _model.locationResult =
                                                  await action_blocks
                                                      .checkAppLocation(
                                                context,
                                                pageType: 'register',
                                              );
                                              _shouldSetState = true;
                                              logFirebaseEvent(
                                                  'Button_action_block');
                                              await action_blocks
                                                  .updateLicenseDate(context);
                                              if (_model.locationResult!) {
                                                if (FFAppState().isLive) {
                                                  logFirebaseEvent(
                                                      'Button_navigate_to');

                                                  context.goNamed(
                                                      NoBookingWidget
                                                          .routeName);
                                                } else {
                                                  if (_model.typeOfService ==
                                                      'ride') {
                                                    logFirebaseEvent(
                                                        'Button_action_block');
                                                    await action_blocks
                                                        .rideTypeUpdate(
                                                            context);
                                                    logFirebaseEvent(
                                                        'Button_action_block');
                                                    await action_blocks
                                                        .driverStatusUpdate(
                                                            context);
                                                    logFirebaseEvent(
                                                        'Button_navigate_to');

                                                    context.goNamed(
                                                        DashboardWidget
                                                            .routeName);
                                                  } else {
                                                    logFirebaseEvent(
                                                        'Button_action_block');
                                                    await action_blocks
                                                        .driverStatusUpdate(
                                                            context);
                                                    logFirebaseEvent(
                                                        'Button_navigate_to');

                                                    context.goNamed(
                                                        DashboardWidget
                                                            .routeName);
                                                  }
                                                }
                                              }
                                            } else {
                                              logFirebaseEvent(
                                                  'Button_custom_action');
                                              await actions.showToastMessage(
                                                context,
                                                DriverAPIGroup
                                                    .driverAttachmentCheckListCall
                                                    .message(
                                                  (_model.driverAttachmentStatusResponse
                                                          ?.jsonBody ??
                                                      ''),
                                                ),
                                                'success',
                                                3,
                                              );
                                              if (_shouldSetState)
                                                safeSetState(() {});
                                              return;
                                            }
                                          } else {
                                            logFirebaseEvent(
                                                'Button_custom_action');
                                            await actions.showToastMessage(
                                              context,
                                              'Error while get data',
                                              'success',
                                              3,
                                            );
                                            if (_shouldSetState)
                                              safeSetState(() {});
                                            return;
                                          }

                                          if (_shouldSetState)
                                            safeSetState(() {});
                                        },
                                        text:
                                            FFLocalizations.of(context).getText(
                                          'g3g08ulh' /* Submit */,
                                        ),
                                        options: FFButtonOptions(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 51.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  24.0, 0.0, 24.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: FlutterFlowTheme.of(context)
                                              .buttonGreen,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w600,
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
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                          elevation: 0.0,
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(11.0),
                                        ),
                                      ),
                                    ),
                                  ].addToEnd(SizedBox(height: 15.0)),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
