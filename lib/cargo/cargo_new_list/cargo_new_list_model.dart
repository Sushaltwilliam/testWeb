import '/backend/api_requests/api_calls.dart';
import '/components/language_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cargo_new_list_widget.dart' show CargoNewListWidget;
import 'package:flutter/material.dart';

class CargoNewListModel extends FlutterFlowModel<CargoNewListWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Check Wallet Status)] action in Container widget.
  ApiCallResponse? checkWalletStatusView;
  // Models for LanguageComponent dynamic component.
  late FlutterFlowDynamicModels<LanguageComponentModel>
      languageComponentModels1;
  // Models for LanguageComponent dynamic component.
  late FlutterFlowDynamicModels<LanguageComponentModel>
      languageComponentModels2;
  // Stores action output result for [Backend Call - API (Check Wallet Status)] action in Button widget.
  ApiCallResponse? checkWalletStatusReject;
  // Stores action output result for [Backend Call - API (Unlink Driver Cargo TransList)] action in Button widget.
  ApiCallResponse? unlinkCargoRequest;
  // Stores action output result for [Backend Call - API (Check Wallet Status)] action in Button widget.
  ApiCallResponse? checkWalletStatusAccept;

  @override
  void initState(BuildContext context) {
    languageComponentModels1 =
        FlutterFlowDynamicModels(() => LanguageComponentModel());
    languageComponentModels2 =
        FlutterFlowDynamicModels(() => LanguageComponentModel());
  }

  @override
  void dispose() {
    languageComponentModels1.dispose();
    languageComponentModels2.dispose();
  }
}
