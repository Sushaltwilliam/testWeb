import '/backend/api_requests/api_calls.dart';
import '/components/scratch_view_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'scratch_card_model.dart';
export 'scratch_card_model.dart';

class ScratchCardWidget extends StatefulWidget {
  const ScratchCardWidget({
    super.key,
    required this.id,
  });

  final int? id;

  @override
  State<ScratchCardWidget> createState() => _ScratchCardWidgetState();
}

class _ScratchCardWidgetState extends State<ScratchCardWidget> {
  late ScratchCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ScratchCardModel());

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

    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: MediaQuery.sizeOf(context).height * 1.0,
      decoration: BoxDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsets.all(15.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('SCRATCH_CARD_Container_5pwvtni3_ON_TAP');
                    logFirebaseEvent('Container_close_dialog_drawer_etc');
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Icon(
                        Icons.close_outlined,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 30.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    width: 200.0,
                    height: 200.0,
                    child: custom_widgets.ScratcherImage(
                      width: 200.0,
                      height: 200.0,
                      id: valueOrDefault<String>(
                        functions.imageConverterFAQNew(
                            widget.id,
                            'scratch.card.lines',
                            FFAppConstants.weburl,
                            'image'),
                        '-',
                      ),
                      refresh: () async {
                        logFirebaseEvent(
                            'SCRATCH_CARD_Container_pmdcbyc8_CALLBACK');
                        logFirebaseEvent('ScratcherImage_backend_call');
                        _model.apiResultbdf =
                            await OutstationGroup.driverScratchUpdateCall.call(
                          authToken: FFAppState().authtoken,
                          id: FFAppState().DriverId,
                          scratchType: widget.id,
                          graphurl: FFAppConstants.graphqlurl,
                        );

                        logFirebaseEvent('ScratcherImage_bottom_sheet');
                        Navigator.pop(context);
                        logFirebaseEvent('ScratcherImage_bottom_sheet');
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          enableDrag: false,
                          useSafeArea: true,
                          context: context,
                          builder: (context) {
                            return WebViewAware(
                              child: Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: ScratchViewWidget(
                                  id: widget.id!,
                                ),
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));

                        safeSetState(() {});
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
