import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'help_tech_model.dart';
export 'help_tech_model.dart';

class HelpTechWidget extends StatefulWidget {
  const HelpTechWidget({
    super.key,
    required this.id,
    required this.name,
  });

  final int? id;
  final String? name;

  @override
  State<HelpTechWidget> createState() => _HelpTechWidgetState();
}

class _HelpTechWidgetState extends State<HelpTechWidget> {
  late HelpTechModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelpTechModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
        final containerQuickChatViewResponse = snapshot.data!;

        return Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'HELP_TECH_COMP_Icon_27a7ty3c_ON_TAP');
                                logFirebaseEvent('Icon_bottom_sheet');
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.arrow_back_ios_rounded,
                                color:
                                    FlutterFlowTheme.of(context).backArrowColor,
                                size: 24.0,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Text(
                            FFLocalizations.of(context).getText(
                              'nsxvu6up' /* Help */,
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
                                  color: FlutterFlowTheme.of(context).textHead,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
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
              Divider(
                height: 0.0,
                thickness: 0.0,
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
              SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                      child: Html(
                        data: valueOrDefault<String>(
                          functions.isNull(HelpAndSupportGroup.quickChatViewCall
                              .des(
                                containerQuickChatViewResponse.jsonBody,
                              )
                              .toString()),
                          '-',
                        ),
                        onLinkTap: (url, _, __) => launchURL(url!),
                      ),
                    ),
                  ]
                      .addToStart(SizedBox(height: 15.0))
                      .addToEnd(SizedBox(height: 50.0)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
