import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:styled_divider/styled_divider.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'vehicle_search_cargo_model.dart';
export 'vehicle_search_cargo_model.dart';

class VehicleSearchCargoWidget extends StatefulWidget {
  const VehicleSearchCargoWidget({super.key});

  @override
  State<VehicleSearchCargoWidget> createState() =>
      _VehicleSearchCargoWidgetState();
}

class _VehicleSearchCargoWidgetState extends State<VehicleSearchCargoWidget> {
  late VehicleSearchCargoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VehicleSearchCargoModel());

    _model.textController ??= TextEditingController();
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

    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(10.0, 10.0, 10.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 4.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'VEHICLE_SEARCH_CARGO_Icon_jqkum7ec_ON_TA');
                            logFirebaseEvent('Icon_bottom_sheet');
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.close_sharp,
                            color: FlutterFlowTheme.of(context).backArrowColor,
                            size: 22.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(15.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _model.textController,
                        focusNode: _model.textFieldFocusNode,
                        onChanged: (_) => EasyDebounce.debounce(
                          '_model.textController',
                          Duration(milliseconds: 50),
                          () async {
                            logFirebaseEvent(
                                'VEHICLE_SEARCH_CARGO_TextField_ps3j1kwb_');
                            logFirebaseEvent(
                                'TextField_refresh_database_request');
                            safeSetState(() {
                              _model.clearVehiclesearchCache();
                              _model.apiRequestCompleted = false;
                            });
                            await _model.waitForApiRequestCompleted();
                          },
                        ),
                        obscureText: false,
                        decoration: InputDecoration(
                          hintText: FFLocalizations.of(context).getText(
                            'z5vefsqv' /* Search for vehicles... */,
                          ),
                          hintStyle:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .textColor60Percent,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color:
                                  FlutterFlowTheme.of(context).containerBorder,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color:
                                  FlutterFlowTheme.of(context).containerBorder,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color:
                                FlutterFlowTheme.of(context).textColor60Percent,
                          ),
                          suffixIcon: _model.textController!.text.isNotEmpty
                              ? InkWell(
                                  onTap: () async {
                                    _model.textController?.clear();
                                    logFirebaseEvent(
                                        'VEHICLE_SEARCH_CARGO_TextField_ps3j1kwb_');
                                    logFirebaseEvent(
                                        'TextField_refresh_database_request');
                                    safeSetState(() {
                                      _model.clearVehiclesearchCache();
                                      _model.apiRequestCompleted = false;
                                    });
                                    await _model.waitForApiRequestCompleted();
                                    safeSetState(() {});
                                  },
                                  child: Icon(
                                    Icons.clear,
                                    size: 22,
                                  ),
                                )
                              : null,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.normal,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).textHead,
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                        validator:
                            _model.textControllerValidator.asValidator(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            width: MediaQuery.sizeOf(context).width * 1.0,
            height: MediaQuery.sizeOf(context).height * 1.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: FutureBuilder<ApiCallResponse>(
              future: _model
                  .vehiclesearch(
                requestFn: () => DriverAPIGroup.listCargoVehiclesCall.call(
                  authToken: FFAppState().authtoken,
                  search: _model.textController.text,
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
                final columnListCargoVehiclesResponse = snapshot.data!;

                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Builder(
                        builder: (context) {
                          final vehicleBookingType =
                              DriverAPIGroup.listCargoVehiclesCall
                                      .listVehicles(
                                        columnListCargoVehiclesResponse
                                            .jsonBody,
                                      )
                                      ?.toList() ??
                                  [];

                          return ListView.separated(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              15.0,
                              0,
                              65.0,
                            ),
                            primary: false,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: vehicleBookingType.length,
                            separatorBuilder: (_, __) => SizedBox(height: 10.0),
                            itemBuilder: (context, vehicleBookingTypeIndex) {
                              final vehicleBookingTypeItem =
                                  vehicleBookingType[vehicleBookingTypeIndex];
                              return Visibility(
                                visible: functions.findListCount(getJsonField(
                                      vehicleBookingTypeItem,
                                      r'''$.vehicle_categories''',
                                    ))! >
                                    0,
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      15.0, 0.0, 15.0, 0.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        getJsonField(
                                          vehicleBookingTypeItem,
                                          r'''$.booking_type''',
                                        ).toString(),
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
                                                      .colortext424242,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            10.0, 0.0, 0.0, 0.0),
                                        child: Builder(
                                          builder: (context) {
                                            final vehicleCategory =
                                                getJsonField(
                                              vehicleBookingTypeItem,
                                              r'''$.vehicle_categories''',
                                            ).toList();

                                            return ListView.separated(
                                              padding: EdgeInsets.fromLTRB(
                                                0,
                                                7.0,
                                                0,
                                                0,
                                              ),
                                              primary: false,
                                              shrinkWrap: true,
                                              scrollDirection: Axis.vertical,
                                              itemCount: vehicleCategory.length,
                                              separatorBuilder: (_, __) =>
                                                  SizedBox(height: 15.0),
                                              itemBuilder: (context,
                                                  vehicleCategoryIndex) {
                                                final vehicleCategoryItem =
                                                    vehicleCategory[
                                                        vehicleCategoryIndex];
                                                return Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Builder(
                                                        builder: (context) {
                                                          final vehicleTypes =
                                                              getJsonField(
                                                            vehicleCategoryItem,
                                                            r'''$.vehicle_types''',
                                                          ).toList();

                                                          return ListView
                                                              .separated(
                                                            padding: EdgeInsets
                                                                .fromLTRB(
                                                              0,
                                                              7.0,
                                                              0,
                                                              0,
                                                            ),
                                                            primary: false,
                                                            shrinkWrap: true,
                                                            scrollDirection:
                                                                Axis.vertical,
                                                            itemCount:
                                                                vehicleTypes
                                                                    .length,
                                                            separatorBuilder: (_,
                                                                    __) =>
                                                                SizedBox(
                                                                    height:
                                                                        12.0),
                                                            itemBuilder: (context,
                                                                vehicleTypesIndex) {
                                                              final vehicleTypesItem =
                                                                  vehicleTypes[
                                                                      vehicleTypesIndex];
                                                              return Builder(
                                                                builder:
                                                                    (context) {
                                                                  if (getJsonField(
                                                                    vehicleTypesItem,
                                                                    r'''$.want_body_type''',
                                                                  )) {
                                                                    return Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children:
                                                                          [
                                                                        Text(
                                                                          functions.jsonToString(getJsonField(
                                                                                    vehicleTypesItem,
                                                                                    r'''$.name''',
                                                                                  )) ==
                                                                                  '2 Wheeler'
                                                                              ? 'Bike'
                                                                              : getJsonField(
                                                                                  vehicleTypesItem,
                                                                                  r'''$.name''',
                                                                                ).toString(),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.poppins(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                fontSize: 13.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            InkWell(
                                                                              splashColor: Colors.transparent,
                                                                              focusColor: Colors.transparent,
                                                                              hoverColor: Colors.transparent,
                                                                              highlightColor: Colors.transparent,
                                                                              onTap: () async {
                                                                                logFirebaseEvent('VEHICLE_SEARCH_CARGO_Container_co80nrb6_');
                                                                                logFirebaseEvent('Container_update_app_state');
                                                                                FFAppState().registerStep2 = functions.registerForm2Json('vehicleSearch', vehicleTypesItem, FFAppState().registerStep2)!;
                                                                                FFAppState().update(() {});
                                                                                logFirebaseEvent('Container_update_app_state');
                                                                                FFAppState().registerStep2 = functions.registerForm2Json('vehicleBookType', vehicleBookingTypeItem, FFAppState().registerStep2)!;
                                                                                FFAppState().update(() {});
                                                                                logFirebaseEvent('Container_update_app_state');
                                                                                FFAppState().registerStep2 = functions.registerForm2Json('vehicleCategory', vehicleCategoryItem, FFAppState().registerStep2)!;
                                                                                FFAppState().update(() {});
                                                                                logFirebaseEvent('Container_update_app_state');
                                                                                FFAppState().registerStep2 = functions.registerForm2Json(
                                                                                    'vehicleBodyType',
                                                                                    <String, int?>{
                                                                                      'value': 2,
                                                                                    },
                                                                                    FFAppState().registerStep2)!;
                                                                                FFAppState().update(() {});
                                                                                logFirebaseEvent('Container_bottom_sheet');
                                                                                Navigator.pop(context);
                                                                              },
                                                                              child: Container(
                                                                                decoration: BoxDecoration(
                                                                                  color: FlutterFlowTheme.of(context).alternate,
                                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                                ),
                                                                                child: Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(10.0, 5.0, 10.0, 5.0),
                                                                                  child: Text(
                                                                                    FFLocalizations.of(context).getText(
                                                                                      'z41czvwe' /* Open */,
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
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                                                                              child: InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  logFirebaseEvent('VEHICLE_SEARCH_CARGO_Container_un585ebp_');
                                                                                  logFirebaseEvent('Container_update_app_state');
                                                                                  FFAppState().registerStep2 = functions.registerForm2Json('vehicleSearch', vehicleTypesItem, FFAppState().registerStep2)!;
                                                                                  FFAppState().update(() {});
                                                                                  logFirebaseEvent('Container_update_app_state');
                                                                                  FFAppState().registerStep2 = functions.registerForm2Json('vehicleBookType', vehicleBookingTypeItem, FFAppState().registerStep2)!;
                                                                                  FFAppState().update(() {});
                                                                                  logFirebaseEvent('Container_update_app_state');
                                                                                  FFAppState().registerStep2 = functions.registerForm2Json('vehicleCategory', vehicleCategoryItem, FFAppState().registerStep2)!;
                                                                                  FFAppState().update(() {});
                                                                                  logFirebaseEvent('Container_update_app_state');
                                                                                  FFAppState().registerStep2 = functions.registerForm2Json(
                                                                                      'vehicleBodyType',
                                                                                      <String, int?>{
                                                                                        'value': 1,
                                                                                      },
                                                                                      FFAppState().registerStep2)!;
                                                                                  FFAppState().update(() {});
                                                                                  logFirebaseEvent('Container_bottom_sheet');
                                                                                  Navigator.pop(context);
                                                                                },
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                    color: FlutterFlowTheme.of(context).alternate,
                                                                                    borderRadius: BorderRadius.circular(8.0),
                                                                                  ),
                                                                                  child: Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(10.0, 5.0, 10.0, 5.0),
                                                                                    child: Text(
                                                                                      FFLocalizations.of(context).getText(
                                                                                        'mlnsu7sp' /* Close */,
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
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              height: 7.0)),
                                                                    );
                                                                  } else {
                                                                    return InkWell(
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
                                                                            'VEHICLE_SEARCH_CARGO_Column_qpi3o1n8_ON_');
                                                                        logFirebaseEvent(
                                                                            'Column_update_app_state');
                                                                        FFAppState().registerStep2 = functions.registerForm2Json(
                                                                            'vehicleSearch',
                                                                            vehicleTypesItem,
                                                                            FFAppState().registerStep2)!;
                                                                        FFAppState()
                                                                            .update(() {});
                                                                        logFirebaseEvent(
                                                                            'Column_update_app_state');
                                                                        FFAppState().registerStep2 = functions.registerForm2Json(
                                                                            'vehicleBookType',
                                                                            vehicleBookingTypeItem,
                                                                            FFAppState().registerStep2)!;
                                                                        FFAppState()
                                                                            .update(() {});
                                                                        logFirebaseEvent(
                                                                            'Column_update_app_state');
                                                                        FFAppState().registerStep2 = functions.registerForm2Json(
                                                                            'vehicleCategory',
                                                                            vehicleCategoryItem,
                                                                            FFAppState().registerStep2)!;
                                                                        FFAppState()
                                                                            .update(() {});
                                                                        logFirebaseEvent(
                                                                            'Column_update_app_state');
                                                                        FFAppState().registerStep2 = functions.registerForm2Json(
                                                                            'vehicleBodyType',
                                                                            <String, int?>{
                                                                              'value': 0,
                                                                            },
                                                                            FFAppState().registerStep2)!;
                                                                        FFAppState()
                                                                            .update(() {});
                                                                        logFirebaseEvent(
                                                                            'Column_bottom_sheet');
                                                                        Navigator.pop(
                                                                            context);
                                                                      },
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            functions.jsonToString(getJsonField(
                                                                                      vehicleTypesItem,
                                                                                      r'''$.name''',
                                                                                    )) ==
                                                                                    '2 Wheeler'
                                                                                ? 'Bike'
                                                                                : getJsonField(
                                                                                    vehicleTypesItem,
                                                                                    r'''$.name''',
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
                                                                        ],
                                                                      ),
                                                                    );
                                                                  }
                                                                },
                                                              );
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                      StyledDivider(
                                        thickness: 1.0,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        lineStyle: DividerLineStyle.dotted,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
