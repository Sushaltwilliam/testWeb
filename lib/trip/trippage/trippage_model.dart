import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'trippage_widget.dart' show TrippageWidget;
import 'package:flutter/material.dart';

class TrippageModel extends FlutterFlowModel<TrippageWidget> {
  ///  Local state fields for this component.

  String? loadtype;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  DateTime? datePicked1;
  DateTime? datePicked2;
  // Stores action output result for [Backend Call - API (Partner Pick Post)] action in Button widget.
  ApiCallResponse? apiResultd28;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
