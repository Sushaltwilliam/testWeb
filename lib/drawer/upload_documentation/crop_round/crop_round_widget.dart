import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'crop_round_model.dart';
export 'crop_round_model.dart';

class CropRoundWidget extends StatefulWidget {
  const CropRoundWidget({
    super.key,
    required this.uploadfile,
    required this.refreshaction,
  });

  final FFUploadedFile? uploadfile;
  final Future Function(String? base64)? refreshaction;

  @override
  State<CropRoundWidget> createState() => _CropRoundWidgetState();
}

class _CropRoundWidgetState extends State<CropRoundWidget> {
  late CropRoundModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CropRoundModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: MediaQuery.sizeOf(context).height * 1.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsets.all(15.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('CROP_ROUND_COMP_Icon_jm4bzkty_ON_TAP');
                    logFirebaseEvent('Icon_navigate_back');
                    context.safePop();
                  },
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                    color: FlutterFlowTheme.of(context).backArrowColor,
                    size: 24.0,
                  ),
                ),
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        FFLocalizations.of(context).getText(
                          'l0p7jizn' /* Crop Your Image */,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                    ],
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: MediaQuery.sizeOf(context).height * 0.9,
                  child: custom_widgets.ImageCropNewRound(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height * 0.9,
                    uploadImage: widget.uploadfile,
                    refreshAction: (croppedString) async {
                      logFirebaseEvent(
                          'CROP_ROUND_Container_d9bsf32g_CALLBACK');
                      logFirebaseEvent(
                          'ImageCropNewRound_update_component_state');
                      _model.croppedString = croppedString;
                      _model.isCrop = false;
                      safeSetState(() {});
                      logFirebaseEvent('ImageCropNewRound_bottom_sheet');
                      Navigator.pop(context);
                      logFirebaseEvent('ImageCropNewRound_execute_callback');
                      await widget.refreshaction?.call(
                        croppedString,
                      );
                    },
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
