import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'splash_screen_widget.dart' show SplashScreenWidget;
import 'package:flutter/material.dart';

class SplashScreenModel extends FlutterFlowModel<SplashScreenWidget> {
  ///  Local state fields for this page.

  dynamic sample;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - checkInternetConnection] action in SplashScreen widget.
  String? checkInternet;
  // Stores action output result for [Action Block - InternetStatusCheck] action in SplashScreen widget.
  String? internetStatus;
  // Stores action output result for [Action Block - TokenList] action in SplashScreen widget.
  bool? token;
  // Stores action output result for [Action Block - CheckAppLocation] action in SplashScreen widget.
  bool? locationresult;
  // Stores action output result for [Backend Call - API (Get Track Duration)] action in SplashScreen widget.
  ApiCallResponse? getTrackDuration;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
