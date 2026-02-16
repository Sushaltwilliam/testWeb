import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'reward_model.dart';
export 'reward_model.dart';

class RewardWidget extends StatefulWidget {
  const RewardWidget({
    super.key,
    this.id,
  });

  final int? id;

  @override
  State<RewardWidget> createState() => _RewardWidgetState();
}

class _RewardWidgetState extends State<RewardWidget> {
  late RewardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RewardModel());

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

    return Padding(
      padding: EdgeInsets.all(15.0),
      child: FutureBuilder<ApiCallResponse>(
        future: _model.presentImageBool(
          requestFn: () => CargoGroup.presetImageBooleanCall.call(
            graphurl: FFAppConstants.graphqlurl,
            authToken: FFAppState().authtoken,
            driverId: FFAppState().DriverId,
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
          final stackPresetImageBooleanResponse = snapshot.data!;

          return Stack(
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent('REWARD_COMP_Icon_cx452em0_ON_TAP');
                      logFirebaseEvent('Icon_close_dialog_drawer_etc');
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.close,
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      size: 30.0,
                    ),
                  ),
                ],
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    FFAppState().language == 'tamil'
                        ? functions.imageConverterFAQ(
                            CargoGroup.presetImageBooleanCall.id(
                              stackPresetImageBooleanResponse.jsonBody,
                            ),
                            'pre.set.master',
                            'erp.semja.in',
                            'image_get_driver_tamil')!
                        : functions.imageConverterFAQ(
                            CargoGroup.presetImageBooleanCall.id(
                              stackPresetImageBooleanResponse.jsonBody,
                            ),
                            'pre.set.master',
                            'erp.semja.in',
                            'image_get_driver_english')!,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
