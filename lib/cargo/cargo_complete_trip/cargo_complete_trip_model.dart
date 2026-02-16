import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cargo_complete_trip_widget.dart' show CargoCompleteTripWidget;
import 'package:flutter/material.dart';

class CargoCompleteTripModel extends FlutterFlowModel<CargoCompleteTripWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Cargo Complete Change)] action in Button widget.
  ApiCallResponse? bookingCompleteResult;
  // Stores action output result for [Backend Call - API (Cargo Waiting Charge Calculation)] action in Button widget.
  ApiCallResponse? waiginTimeCharge;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
