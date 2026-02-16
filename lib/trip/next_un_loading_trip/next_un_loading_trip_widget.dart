import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/trip/un_loading_trip_location/un_loading_trip_location_widget.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import 'dart:async';
import 'package:styled_divider/styled_divider.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'next_un_loading_trip_model.dart';
export 'next_un_loading_trip_model.dart';

class NextUnLoadingTripWidget extends StatefulWidget {
  const NextUnLoadingTripWidget({
    super.key,
    required this.refresh,
  });

  final Future Function()? refresh;

  @override
  State<NextUnLoadingTripWidget> createState() =>
      _NextUnLoadingTripWidgetState();
}

class _NextUnLoadingTripWidgetState extends State<NextUnLoadingTripWidget> {
  late NextUnLoadingTripModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NextUnLoadingTripModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('NEXT_UN_LOADING_TRIP_Next_Un_LoadingTrip');
      logFirebaseEvent('Next_Un_LoadingTrip_action_block');
      await action_blocks.locationEnableCheck(
        context,
        ifCheck: true,
      );
      safeSetState(() {});
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    _model.currenlocationTextController ??= TextEditingController(
        text: FFAppState().PickUnloadingAddress != ''
            ? FFAppState().PickUnloadingAddress
            : '');
    _model.currenlocationFocusNode ??= FocusNode();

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
              Align(
                alignment: AlignmentDirectional(1.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 15.0, 0.0),
                  child: InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent(
                          'NEXT_UN_LOADING_TRIP_Icon_ku3fqdwh_ON_TA');
                      logFirebaseEvent('Icon_close_dialog_drawer_etc');
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.close,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      size: 20.0,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 10.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      width: 17.0,
                      height: 17.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).menuIcon,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFC6D0FF),
                          width: 3.0,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: _model.currenlocationTextController,
                        focusNode: _model.currenlocationFocusNode,
                        onChanged: (_) => EasyDebounce.debounce(
                          '_model.currenlocationTextController',
                          Duration(milliseconds: 1000),
                          () async {
                            logFirebaseEvent(
                                'NEXT_UN_LOADING_TRIP_currenlocation_ON_T');
                            if (functions.stringcount(_model
                                    .currenlocationTextController.text)! >=
                                3) {
                              logFirebaseEvent(
                                  'currenlocation_refresh_database_request');
                              safeSetState(() {
                                _model.clearLoadingInitialCache();
                                _model.apiRequestCompleted = false;
                              });
                              await _model.waitForApiRequestCompleted();
                            }
                          },
                        ),
                        autofocus: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          hintText: FFLocalizations.of(context).getText(
                            'c0eqbofq' /* Where i from? */,
                          ),
                          hintStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .inputTitleColor,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 0.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 0.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 0.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 0.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          filled: true,
                          fillColor: Color(0xFFF0F4F8),
                          suffixIcon: _model
                                  .currenlocationTextController!.text.isNotEmpty
                              ? InkWell(
                                  onTap: () async {
                                    _model.currenlocationTextController
                                        ?.clear();
                                    logFirebaseEvent(
                                        'NEXT_UN_LOADING_TRIP_currenlocation_ON_T');
                                    if (functions.stringcount(_model
                                            .currenlocationTextController
                                            .text)! >=
                                        3) {
                                      logFirebaseEvent(
                                          'currenlocation_refresh_database_request');
                                      safeSetState(() {
                                        _model.clearLoadingInitialCache();
                                        _model.apiRequestCompleted = false;
                                      });
                                      await _model.waitForApiRequestCompleted();
                                    }
                                    safeSetState(() {});
                                  },
                                  child: Icon(
                                    Icons.clear,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 20.0,
                                  ),
                                )
                              : null,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).primaryText,
                              fontSize: 13.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                        validator: _model.currenlocationTextControllerValidator
                            .asValidator(context),
                      ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
              ),
            ],
          ),
        ),
        Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 110.0, 0.0, 0.0),
            child: Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
              child: ListView(
                padding: EdgeInsets.zero,
                scrollDirection: Axis.vertical,
                children: [
                  if (_model.currenlocationTextController.text != '')
                    FutureBuilder<ApiCallResponse>(
                      future: _model
                          .loadingInitial(
                        requestFn: () => AutoCompleteFormCall.call(
                          input: _model.currenlocationTextController.text,
                          latitude: getJsonField(
                            functions
                                .getLatLngByLocation(currentUserLocationValue),
                            r'''$.lat''',
                          ),
                          longitude: getJsonField(
                            functions
                                .getLatLngByLocation(currentUserLocationValue),
                            r'''$.lng''',
                          ),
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
                        final listViewAutoCompleteFormResponse = snapshot.data!;

                        return Builder(
                          builder: (context) {
                            final locationSearch = (AutoCompleteFormCall.data(
                                      listViewAutoCompleteFormResponse.jsonBody,
                                    )?.toList() ??
                                    [])
                                .take(4)
                                .toList();

                            return ListView.separated(
                              padding: EdgeInsets.fromLTRB(
                                0,
                                0,
                                0,
                                180.0,
                              ),
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: locationSearch.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 10.0),
                              itemBuilder: (context, locationSearchIndex) {
                                final locationSearchItem =
                                    locationSearch[locationSearchIndex];
                                return Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      15.0, 0.0, 15.0, 0.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          logFirebaseEvent(
                                              'NEXT_UN_LOADING_TRIP_Row_2v6uynra_ON_TAP');
                                          logFirebaseEvent('Row_backend_call');
                                          _model.placedetails = await PlaceGroup
                                              .placeDetailsCall
                                              .call(
                                            placeId: getJsonField(
                                              locationSearchItem,
                                              r'''$.place_id''',
                                            ).toString(),
                                          );

                                          logFirebaseEvent(
                                              'Row_update_app_state');
                                          FFAppState().PickUnloadingAddress =
                                              getJsonField(
                                            locationSearchItem,
                                            r'''$.Full_address''',
                                          ).toString();
                                          FFAppState().PickUnloadingLocation =
                                              functions.conCatLatLng(
                                                  PlaceGroup.placeDetailsCall
                                                      .lat(
                                                        (_model.placedetails
                                                                ?.jsonBody ??
                                                            ''),
                                                      )
                                                      ?.toString(),
                                                  PlaceGroup.placeDetailsCall
                                                      .lon(
                                                        (_model.placedetails
                                                                ?.jsonBody ??
                                                            ''),
                                                      )
                                                      ?.toString());
                                          FFAppState().update(() {});
                                          logFirebaseEvent('Row_bottom_sheet');
                                          Navigator.pop(context);
                                          logFirebaseEvent(
                                              'Row_execute_callback');
                                          await widget.refresh?.call();

                                          safeSetState(() {});
                                        },
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Icon(
                                              Icons.location_on_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .buttonGreen,
                                              size: 20.0,
                                            ),
                                            Expanded(
                                              child: Container(
                                                width: 100.0,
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
                                                      getJsonField(
                                                        locationSearchItem,
                                                        r'''$.Name''',
                                                      )
                                                          .toString()
                                                          .maybeHandleOverflow(
                                                            maxChars: 45,
                                                            replacement: '…',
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
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                fontSize: 16.0,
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
                                                      getJsonField(
                                                        locationSearchItem,
                                                        r'''$.Full_address''',
                                                      )
                                                          .toString()
                                                          .maybeHandleOverflow(
                                                            maxChars: 75,
                                                            replacement: '…',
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
                                                                          .w300,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lightColor30Percent,
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w300,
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
                                            Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.16,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 10.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  if (_model.currenlocationTextController.text == '')
                    FutureBuilder<ApiCallResponse>(
                      future: _model.lOADINGEND(
                        requestFn: () =>
                            CargoGroup.cargoDriverRideHistoryCall.call(
                          driverId: FFAppState().DriverId,
                          authToken: FFAppState().authtoken,
                          graphurl: FFAppConstants.graphqlurl,
                        ),
                      ),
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
                        final listViewCargoDriverRideHistoryResponse =
                            snapshot.data!;

                        return Builder(
                          builder: (context) {
                            final cargofromHistory =
                                (CargoGroup.cargoDriverRideHistoryCall
                                            .rOChistory(
                                              listViewCargoDriverRideHistoryResponse
                                                  .jsonBody,
                                            )
                                            ?.toList() ??
                                        [])
                                    .take(4)
                                    .toList();

                            return ListView.separated(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: cargofromHistory.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 25.0),
                              itemBuilder: (context, cargofromHistoryIndex) {
                                final cargofromHistoryItem =
                                    cargofromHistory[cargofromHistoryIndex];
                                return Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      15.0, 0.0, 15.0, 0.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          logFirebaseEvent(
                                              'NEXT_UN_LOADING_TRIP_Row_k5302c4e_ON_TAP');
                                          logFirebaseEvent(
                                              'Row_update_app_state');
                                          FFAppState().PickUnloadingAddress =
                                              getJsonField(
                                            cargofromHistoryItem,
                                            r'''$.pickup_location''',
                                          ).toString();
                                          FFAppState().PickUnloadingLocation =
                                              functions.conCatLatLng(
                                                  getJsonField(
                                                    cargofromHistoryItem,
                                                    r'''$.pick_latitude''',
                                                  ).toString(),
                                                  getJsonField(
                                                    cargofromHistoryItem,
                                                    r'''$.pick_longitude''',
                                                  ).toString());
                                          FFAppState().update(() {});
                                          logFirebaseEvent('Row_bottom_sheet');
                                          Navigator.pop(context);
                                          logFirebaseEvent(
                                              'Row_execute_callback');
                                          await widget.refresh?.call();
                                        },
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Icon(
                                              Icons.access_time,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .locationRed,
                                              size: 20.0,
                                            ),
                                            Expanded(
                                              child: Container(
                                                width: 100.0,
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
                                                        functions.isNull(
                                                            getJsonField(
                                                          cargofromHistoryItem,
                                                          r'''$.pickup_location''',
                                                        ).toString()),
                                                        '-',
                                                      ).maybeHandleOverflow(
                                                        maxChars: 45,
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
                                                                    .lightColor45Percent,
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
                                          ].divide(SizedBox(width: 10.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional(0.0, 1.0),
          child: Container(
            width: MediaQuery.sizeOf(context).width * 1.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StyledDivider(
                      height: 10.0,
                      thickness: 1.0,
                      color: FlutterFlowTheme.of(context).containerBorder,
                      lineStyle: DividerLineStyle.dashed,
                    ),
                  ],
                ),
                if (_model.currenlocationTextController.text == '')
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                    child: FutureBuilder<ApiCallResponse>(
                      future: _model.nextLoadingTrip(
                        requestFn: () => UserApiGroup.listAddressCall.call(
                          authToken: FFAppState().authtoken,
                          userMasterId: FFAppState().userid,
                          graphurl: FFAppConstants.graphqlurl,
                        ),
                      ),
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
                        final columnListAddressResponse = snapshot.data!;

                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              FFLocalizations.of(context).getText(
                                'lyf51ppv' /* Favourites */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            Builder(
                              builder: (context) {
                                final favList = (UserApiGroup.listAddressCall
                                            .addressList(
                                              columnListAddressResponse
                                                  .jsonBody,
                                            )
                                            ?.toList() ??
                                        [])
                                    .take(4)
                                    .toList();

                                return Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: List.generate(favList.length,
                                      (favListIndex) {
                                    final favListItem = favList[favListIndex];
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 0.0),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          logFirebaseEvent(
                                              'NEXT_UN_LOADING_TRIP_Row_xbzd9rqp_ON_TAP');
                                          logFirebaseEvent(
                                              'Row_update_app_state');
                                          FFAppState().PickUnloadingAddress =
                                              getJsonField(
                                            favListItem,
                                            r'''$.user_street''',
                                          ).toString();
                                          FFAppState().PickUnloadingLocation =
                                              functions.conCatLatLng(
                                                  getJsonField(
                                                    favListItem,
                                                    r'''$.lattitude''',
                                                  ).toString(),
                                                  getJsonField(
                                                    favListItem,
                                                    r'''$.longitude''',
                                                  ).toString());
                                          FFAppState().update(() {});
                                          logFirebaseEvent('Row_bottom_sheet');
                                          Navigator.pop(context);
                                          logFirebaseEvent(
                                              'Row_execute_callback');
                                          await widget.refresh?.call();
                                        },
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Icon(
                                              Icons.home_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    valueOrDefault<String>(
                                                      functions
                                                          .isNull(getJsonField(
                                                        favListItem,
                                                        r'''$.other_address_type''',
                                                      ).toString()),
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
                                                  Text(
                                                    valueOrDefault<String>(
                                                      functions
                                                          .isNull(getJsonField(
                                                        favListItem,
                                                        r'''$.user_street''',
                                                      ).toString()),
                                                      '-',
                                                    ).maybeHandleOverflow(
                                                      maxChars: 53,
                                                      replacement: '…',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .poppins(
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
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .lightColor45Percent,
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
                                                ],
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 10.0)),
                                        ),
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent(
                                    'NEXT_UN_LOADING_TRIP_LOCATE_ON_MAP_BTN_O');
                                logFirebaseEvent('Button_bottom_sheet');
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
                                        child: UnLoadingTripLocationWidget(
                                          pickAddressLocation: () async {
                                            logFirebaseEvent('_bottom_sheet');
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              },
                              text: FFLocalizations.of(context).getText(
                                'ylz9qa39' /* locate On Map */,
                              ),
                              icon: Icon(
                                Icons.location_on,
                                size: 16.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 0.0, 24.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color:
                                    FlutterFlowTheme.of(context).locationGreen,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).white,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 0.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                          Expanded(
                            child: FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent(
                                    'NEXT_UN_LOADING_TRIP_CURRENT_LOCATION_BT');
                                currentUserLocationValue =
                                    await getCurrentUserLocation(
                                        defaultLocation: LatLng(0.0, 0.0));
                                logFirebaseEvent('Button_backend_call');
                                _model.fromCurrentAddress1 =
                                    await FastAPIGroup.latLagToAddressCall.call(
                                  lat: getJsonField(
                                    functions.getLatLngByLocation(
                                        currentUserLocationValue),
                                    r'''$.lat''',
                                  ),
                                  lag: getJsonField(
                                    functions.getLatLngByLocation(
                                        currentUserLocationValue),
                                    r'''$.lng''',
                                  ),
                                );

                                if ((_model.fromCurrentAddress1?.succeeded ??
                                    true)) {
                                  logFirebaseEvent('Button_update_app_state');
                                  FFAppState().PickCurrentAddress = FastAPIGroup
                                      .latLagToAddressCall
                                      .address(
                                        (_model.fromCurrentAddress1?.jsonBody ??
                                            ''),
                                      )
                                      .toString();
                                  FFAppState().PickCurrentLocation =
                                      currentUserLocationValue;
                                  FFAppState().update(() {});
                                  logFirebaseEvent('Button_bottom_sheet');
                                  Navigator.pop(context);
                                  logFirebaseEvent('Button_execute_callback');
                                  await widget.refresh?.call();
                                }

                                safeSetState(() {});
                              },
                              text: FFLocalizations.of(context).getText(
                                'b2jl2a92' /* Current Location */,
                              ),
                              icon: Icon(
                                Icons.location_on,
                                size: 16.0,
                              ),
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 10.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).locationRed,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).white,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 0.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 10.0)),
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
}
