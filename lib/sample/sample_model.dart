import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'sample_widget.dart' show SampleWidget;
import 'package:flutter/material.dart';

class SampleModel extends FlutterFlowModel<SampleWidget> {
  ///  Local state fields for this page.

  dynamic json;

  String? sample;

  List<dynamic> test = [];
  void addToTest(dynamic item) => test.add(item);
  void removeFromTest(dynamic item) => test.remove(item);
  void removeAtIndexFromTest(int index) => test.removeAt(index);
  void insertAtIndexInTest(int index, dynamic item) => test.insert(index, item);
  void updateTestAtIndex(int index, Function(dynamic) updateFn) =>
      test[index] = updateFn(test[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Year widget.
  String? yearValue;
  FormFieldController<String>? yearValueController;
  // State field(s) for Date widget.
  String? dateValue;
  FormFieldController<String>? dateValueController;
  // Stores action output result for [Backend Call - API (Get Cargo Booking With Id)] action in Text widget.
  ApiCallResponse? getCargoResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
