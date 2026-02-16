import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'help_and_support_tech_model.dart';
export 'help_and_support_tech_model.dart';

class HelpAndSupportTechWidget extends StatefulWidget {
  const HelpAndSupportTechWidget({
    super.key,
    required this.id,
    required this.name,
  });

  final int? id;
  final String? name;

  static String routeName = 'HelpAndSupportTech';
  static String routePath = '/helpAndSupportTech';

  @override
  State<HelpAndSupportTechWidget> createState() =>
      _HelpAndSupportTechWidgetState();
}

class _HelpAndSupportTechWidgetState extends State<HelpAndSupportTechWidget> {
  late HelpAndSupportTechModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelpAndSupportTechModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'HelpAndSupportTech'});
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

    return FutureBuilder<ApiCallResponse>(
      future: _model.quickChatView(
        requestFn: () => HelpAndSupportGroup.quickChatViewCall.call(
          id: widget.id,
          graphurl: FFAppConstants.graphqlurl,
        ),
      ),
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
        final helpAndSupportTechQuickChatViewResponse = snapshot.data!;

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
              title: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent(
                              'HELP_AND_SUPPORT_TECH_Column_tpjj1xd7_ON');
                          logFirebaseEvent('Column_navigate_back');
                          context.safePop();
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.arrow_back_ios_rounded,
                              color:
                                  FlutterFlowTheme.of(context).backArrowColor,
                              size: 24.0,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Text(
                          FFLocalizations.of(context).getText(
                            'mop910a4' /* Help */,
                          ),
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [],
              centerTitle: false,
              elevation: 0.0,
            ),
            body: SafeArea(
              top: true,
              child: Stack(
                children: [
                  Container(
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Html(
                            data: HelpAndSupportGroup.quickChatViewCall
                                .des(
                                  helpAndSupportTechQuickChatViewResponse
                                      .jsonBody,
                                )
                                .toString(),
                            onLinkTap: (url, _, __) => launchURL(url!),
                          ),
                        ].addToEnd(SizedBox(height: 50.0)),
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent(
                            'HELP_AND_SUPPORT_TECH_Container_1qfqap5f');
                        logFirebaseEvent('Container_backend_call');
                        _model.mail = await HelpAndSupportGroup
                            .mailChannelPartnerStatusCountCall
                            .call(
                          authToken: FFAppState().authtoken,
                          partnerId: FFAppState().partnerid,
                          graphurl: FFAppConstants.graphqlurl,
                        );

                        if (HelpAndSupportGroup
                                .mailChannelPartnerStatusCountCall
                                .count(
                              (_model.mail?.jsonBody ?? ''),
                            )! >
                            0) {
                          logFirebaseEvent('Container_navigate_to');

                          context.pushNamed(
                            HelpAndSupportChatWidget.routeName,
                            queryParameters: {
                              'ticketId': serializeParam(
                                HelpAndSupportGroup
                                    .mailChannelPartnerStatusCountCall
                                    .id(
                                  (_model.mail?.jsonBody ?? ''),
                                ),
                                ParamType.int,
                              ),
                            }.withoutNulls,
                          );
                        } else {
                          logFirebaseEvent('Container_backend_call');
                          _model.createHelpDriver = await HelpAndSupportGroup
                              .createHelpDriverCall
                              .call(
                            issue: widget.name,
                            driverId: FFAppState().DriverId,
                            personEmail: FFAppState().email,
                            userType: 'driver',
                            authToken: FFAppState().authtoken,
                            graphurl: FFAppConstants.graphqlurl,
                          );

                          logFirebaseEvent('Container_update_app_state');
                          FFAppState().helpandsupportsubscription = [];
                          safeSetState(() {});
                          logFirebaseEvent('Container_navigate_to');

                          context.pushNamed(
                            HelpAndSupportChatWidget.routeName,
                            queryParameters: {
                              'ticketId': serializeParam(
                                HelpAndSupportGroup.createHelpDriverCall.id(
                                  (_model.createHelpDriver?.jsonBody ?? ''),
                                ),
                                ParamType.int,
                              ),
                            }.withoutNulls,
                          );
                        }

                        safeSetState(() {});
                      },
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).buttonGreen,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.chat_bubble_outline_sharp,
                                color: FlutterFlowTheme.of(context).white,
                                size: 24.0,
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 5.0),
                                child: Text(
                                  FFLocalizations.of(context).getText(
                                    'zpsxyg4c' /* Technical Support Chat */,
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
                                        color:
                                            FlutterFlowTheme.of(context).white,
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(width: 10.0)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
