import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/terms_and_help_support_and_policy/terms_and_condition_view/terms_and_condition_view_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'terms_categories_list_model.dart';
export 'terms_categories_list_model.dart';

class TermsCategoriesListWidget extends StatefulWidget {
  const TermsCategoriesListWidget({super.key});

  static String routeName = 'TermsCategoriesList';
  static String routePath = '/termsCategoriesList';

  @override
  State<TermsCategoriesListWidget> createState() =>
      _TermsCategoriesListWidgetState();
}

class _TermsCategoriesListWidgetState extends State<TermsCategoriesListWidget> {
  late TermsCategoriesListModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermsCategoriesListModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'TermsCategoriesList'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  logFirebaseEvent('TERMS_CATEGORIES_LIST_Icon_2107woj3_ON_T');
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
                child: AutoSizeText(
                  FFLocalizations.of(context).getText(
                    '692mqtkk' /* Terms And Conditions */,
                  ),
                  textAlign: TextAlign.center,
                  minFontSize: 18.0,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        fontSize: 20.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
            ].divide(SizedBox(width: 10.0)),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: FutureBuilder<ApiCallResponse>(
            future: _model
                .termsCategoryList(
              requestFn: () =>
                  DriverAPIGroup.termsCondtionsCategoriesListCall.call(
                isDriver: true,
                isUser: false,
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
              final listViewTermsCondtionsCategoriesListResponse =
                  snapshot.data!;

              return Builder(
                builder: (context) {
                  final termsCategories =
                      DriverAPIGroup.termsCondtionsCategoriesListCall
                              .driverCat(
                                listViewTermsCondtionsCategoriesListResponse
                                    .jsonBody,
                              )
                              ?.toList() ??
                          [];
                  if (termsCategories.isEmpty) {
                    return Center(
                      child: Image.asset(
                        'assets/images/hIe8Ns0ZnU.png',
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: FlutterFlowTheme.of(context).buttonGreen,
                    onRefresh: () async {
                      logFirebaseEvent(
                          'TERMS_CATEGORIES_LIST_ListView_ds91miam_');
                      logFirebaseEvent('ListView_refresh_database_request');
                      safeSetState(() {
                        _model.clearTermsCategoryListCache();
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
                      scrollDirection: Axis.vertical,
                      itemCount: termsCategories.length,
                      separatorBuilder: (_, __) => SizedBox(height: 15.0),
                      itemBuilder: (context, termsCategoriesIndex) {
                        final termsCategoriesItem =
                            termsCategories[termsCategoriesIndex];
                        return Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 0.0, 15.0, 0.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              logFirebaseEvent(
                                  'TERMS_CATEGORIES_LIST_Container_z55a8kdm');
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
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: TermsAndConditionViewWidget(
                                          id: getJsonField(
                                            termsCategoriesItem,
                                            r'''$.id''',
                                          ),
                                          title: getJsonField(
                                            termsCategoriesItem,
                                            r'''$.name''',
                                          ).toString(),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ).then((value) => safeSetState(() {}));
                            },
                            child: Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).lightBlueBg,
                                borderRadius: BorderRadius.circular(5.0),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(10.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      valueOrDefault<String>(
                                        functions.isNull(getJsonField(
                                          termsCategoriesItem,
                                          r'''$.name''',
                                        ).toString()),
                                        '-',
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
                                                .textHead,
                                            fontSize: 15.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios_sharp,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 20.0,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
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
    );
  }
}
