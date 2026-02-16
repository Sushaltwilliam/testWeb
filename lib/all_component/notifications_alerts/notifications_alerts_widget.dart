import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'notifications_alerts_model.dart';
export 'notifications_alerts_model.dart';

class NotificationsAlertsWidget extends StatefulWidget {
  const NotificationsAlertsWidget({super.key});

  static String routeName = 'notificationsAlerts';
  static String routePath = '/notificationsAlerts';

  @override
  State<NotificationsAlertsWidget> createState() =>
      _NotificationsAlertsWidgetState();
}

class _NotificationsAlertsWidgetState extends State<NotificationsAlertsWidget> {
  late NotificationsAlertsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationsAlertsModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'notificationsAlerts'});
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('NOTIFICATIONS_ALERTS_Icon_gd25kr5u_ON_TA');
                  logFirebaseEvent('Icon_navigate_back');
                  context.safePop();
                },
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  color: FlutterFlowTheme.of(context).backArrowColor,
                  size: 24.0,
                ),
              ),
              Expanded(
                child: Text(
                  FFLocalizations.of(context).getText(
                    'bd13l8em' /* Alerts */,
                  ),
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).textHead,
                        fontSize: 20.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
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
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: FutureBuilder<ApiCallResponse>(
              future: _model
                  .driverNotificationAlert(
                requestFn: () =>
                    DriverAPIGroup.driverNotificationAlertCall.call(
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
                final listViewDriverNotificationAlertResponse = snapshot.data!;

                return Builder(
                  builder: (context) {
                    final listNotification =
                        DriverAPIGroup.driverNotificationAlertCall
                                .driverNotification(
                                  listViewDriverNotificationAlertResponse
                                      .jsonBody,
                                )
                                ?.toList() ??
                            [];

                    return RefreshIndicator(
                      color: FlutterFlowTheme.of(context).buttonGreen,
                      onRefresh: () async {
                        logFirebaseEvent(
                            'NOTIFICATIONS_ALERTS_ListView_oveur6ef_O');
                        logFirebaseEvent('ListView_refresh_database_request');
                        safeSetState(() {
                          _model.clearDriverNotificationAlertCache();
                          _model.apiRequestCompleted = false;
                        });
                        await _model.waitForApiRequestCompleted();
                      },
                      child: ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          0,
                          15.0,
                          0,
                          15.0,
                        ),
                        primary: false,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: listNotification.length,
                        separatorBuilder: (_, __) => SizedBox(height: 15.0),
                        itemBuilder: (context, listNotificationIndex) {
                          final listNotificationItem =
                              listNotification[listNotificationIndex];
                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'NOTIFICATIONS_ALERTS_Container_do4fjff5_');
                                  logFirebaseEvent('Container_backend_call');
                                  _model.notification = await UserApiGroup
                                      .notificationReadUpdateCall
                                      .call(
                                    authToken: FFAppState().authtoken,
                                    id: getJsonField(
                                      listNotificationItem,
                                      r'''$.id''',
                                    ),
                                    readStatus: 'read',
                                    graphurl: FFAppConstants.graphqlurl,
                                  );

                                  if ((_model.notification?.succeeded ??
                                      true)) {
                                    logFirebaseEvent(
                                        'Container_refresh_database_request');
                                    safeSetState(() {
                                      _model
                                          .clearDriverNotificationAlertCache();
                                      _model.apiRequestCompleted = false;
                                    });
                                    await _model.waitForApiRequestCompleted();
                                  }

                                  safeSetState(() {});
                                },
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  decoration: BoxDecoration(
                                    color: functions.equalValueCheckString(
                                            getJsonField(
                                              listNotificationItem,
                                              r'''$.read_status''',
                                            ).toString(),
                                            'un_read')!
                                        ? Color(0xFFCDE2EB)
                                        : Colors.transparent,
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 22.0,
                                        color: Color(0x0E000000),
                                        offset: Offset(
                                          0.0,
                                          0.0,
                                        ),
                                        spreadRadius: 0.0,
                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(0.0),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(15.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(1.0, 1.0),
                                          child: Text(
                                            valueOrDefault<String>(
                                              functions
                                                  .listDateFormate(getJsonField(
                                                listNotificationItem,
                                                r'''$.date''',
                                              ).toString()),
                                              '-',
                                            ),
                                            textAlign: TextAlign.end,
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textHead,
                                                  fontSize: 11.0,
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
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(50.0),
                                              child: Image.network(
                                                functions.imageConverterFAQ(
                                                    getJsonField(
                                                      listNotificationItem,
                                                      r'''$.id''',
                                                    ),
                                                    'notification.list',
                                                    FFAppConstants.weburl,
                                                    'background_image')!,
                                                width: 60.0,
                                                height: 60.0,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    valueOrDefault<String>(
                                                      functions
                                                          .isNull(getJsonField(
                                                        listNotificationItem,
                                                        r'''$.name''',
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
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textHead,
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
                                                  Text(
                                                    valueOrDefault<String>(
                                                      functions
                                                          .removeAllHtmlTags(
                                                              getJsonField(
                                                        listNotificationItem,
                                                        r'''$.description''',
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
                                                ],
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 10.0)),
                                        ),
                                        if (getJsonField(
                                              listNotificationItem,
                                              r'''$.background_image''',
                                            ) !=
                                            null)
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              child: Image.network(
                                                functions.imageConverterFAQ(
                                                    getJsonField(
                                                      listNotificationItem,
                                                      r'''$.id''',
                                                    ),
                                                    'notification.list',
                                                    FFAppConstants.weburl,
                                                    'image')!,
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 200.0,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                      ].divide(SizedBox(height: 10.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
