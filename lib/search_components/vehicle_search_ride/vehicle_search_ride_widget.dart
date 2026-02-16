import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:styled_divider/styled_divider.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'vehicle_search_ride_model.dart';
export 'vehicle_search_ride_model.dart';

class VehicleSearchRideWidget extends StatefulWidget {
  const VehicleSearchRideWidget({
    super.key,
    required this.isOutstation,
  });

  final String? isOutstation;

  @override
  State<VehicleSearchRideWidget> createState() =>
      _VehicleSearchRideWidgetState();
}

class _VehicleSearchRideWidgetState extends State<VehicleSearchRideWidget> {
  late VehicleSearchRideModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VehicleSearchRideModel());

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
                                'VEHICLE_SEARCH_RIDE_Icon_h02e4mhn_ON_TAP');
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
                                'VEHICLE_SEARCH_RIDE_TextField_vz6hpmff_O');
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
                            'ewtmvpii' /* Search for vehicles... */,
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
                                        'VEHICLE_SEARCH_RIDE_TextField_vz6hpmff_O');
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
                requestFn: () => DriverAPIGroup.listRideVehiclesCall.call(
                  authToken: FFAppState().authtoken,
                  search: _model.textController.text,
                  listList: widget.isOutstation == 'yes'
                      ? _model.outstationLIst
                      : _model.rideList,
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
                final columnListRideVehiclesResponse = snapshot.data!;

                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Builder(
                        builder: (context) {
                          final vehicleBookingType =
                              DriverAPIGroup.listRideVehiclesCall
                                      .listVehicles(
                                        columnListRideVehiclesResponse.jsonBody,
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
                                visible: functions.jsonToInteger(getJsonField(
                                      vehicleBookingTypeItem,
                                      r'''$.vehicle_types_aggregate.aggregate.count''',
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

                                            return ListView.builder(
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
                                              itemBuilder: (context,
                                                  vehicleCategoryIndex) {
                                                final vehicleCategoryItem =
                                                    vehicleCategory[
                                                        vehicleCategoryIndex];
                                                return Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          10.0, 0.0, 0.0, 0.0),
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
                                                          'VEHICLE_SEARCH_RIDE_Column_ibil9xm3_ON_T');
                                                      logFirebaseEvent(
                                                          'Column_backend_call');
                                                      _model.typeGet =
                                                          await DriverAPIGroup
                                                              .vehicleTypeGetThroughVehicleCategoryCall
                                                              .call(
                                                        authToken: FFAppState()
                                                            .authtoken,
                                                        categoryId:
                                                            getJsonField(
                                                          vehicleCategoryItem,
                                                          r'''$.id''',
                                                        ),
                                                        graphurl: FFAppConstants
                                                            .graphqlurl,
                                                      );

                                                      logFirebaseEvent(
                                                          'Column_update_app_state');
                                                      FFAppState().registerStep2 = functions
                                                          .registerForm2Json(
                                                              'vehicleSearch',
                                                              DriverAPIGroup
                                                                  .vehicleTypeGetThroughVehicleCategoryCall
                                                                  .vehicleJson(
                                                                (_model.typeGet
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ),
                                                              FFAppState()
                                                                  .registerStep2)!;
                                                      FFAppState()
                                                          .update(() {});
                                                      logFirebaseEvent(
                                                          'Column_update_app_state');
                                                      FFAppState()
                                                              .registerStep2 =
                                                          functions.registerForm2Json(
                                                              'vehicleBookType',
                                                              vehicleBookingTypeItem,
                                                              FFAppState()
                                                                  .registerStep2)!;
                                                      FFAppState()
                                                          .update(() {});
                                                      logFirebaseEvent(
                                                          'Column_update_app_state');
                                                      FFAppState()
                                                              .registerStep2 =
                                                          functions.registerForm2Json(
                                                              'vehicleCategory',
                                                              vehicleCategoryItem,
                                                              FFAppState()
                                                                  .registerStep2)!;
                                                      FFAppState()
                                                          .update(() {});
                                                      logFirebaseEvent(
                                                          'Column_update_app_state');
                                                      FFAppState()
                                                              .registerStep2 =
                                                          functions
                                                              .registerForm2Json(
                                                                  'vehicleBodyType',
                                                                  <String,
                                                                      int?>{
                                                                    'value': 0,
                                                                  },
                                                                  FFAppState()
                                                                      .registerStep2)!;
                                                      FFAppState()
                                                          .update(() {});
                                                      logFirebaseEvent(
                                                          'Column_bottom_sheet');
                                                      Navigator.pop(context);

                                                      safeSetState(() {});
                                                    },
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          '${getJsonField(
                                                            vehicleCategoryItem,
                                                            r'''$.category_name''',
                                                          ).toString()}',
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
                                                                fontSize: 14.0,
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
                                                      ].addToStart(SizedBox(
                                                          height: 10.0)),
                                                    ),
                                                  ),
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
