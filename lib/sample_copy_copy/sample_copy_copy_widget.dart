import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'sample_copy_copy_model.dart';
export 'sample_copy_copy_model.dart';

class SampleCopyCopyWidget extends StatefulWidget {
  const SampleCopyCopyWidget({super.key});

  static String routeName = 'SampleCopyCopy';
  static String routePath = '/sampleCopyCopy';

  @override
  State<SampleCopyCopyWidget> createState() => _SampleCopyCopyWidgetState();
}

class _SampleCopyCopyWidgetState extends State<SampleCopyCopyWidget> {
  late SampleCopyCopyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SampleCopyCopyModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'SampleCopyCopy'});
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
        body: SafeArea(
          top: true,
          child: Builder(
            builder: (context) {
              final test = FFAppState().cargoRequestList.toList();

              return Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(test.length, (testIndex) {
                  final testItem = test[testIndex];
                  return Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height * 0.8,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ),
    );
  }
}
