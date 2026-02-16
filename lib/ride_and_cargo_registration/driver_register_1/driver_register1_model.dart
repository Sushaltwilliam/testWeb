import '/flutter_flow/flutter_flow_util.dart';
import 'driver_register1_widget.dart' show DriverRegister1Widget;
import 'package:flutter/material.dart';

class DriverRegister1Model extends FlutterFlowModel<DriverRegister1Widget> {
  ///  Local state fields for this page.

  bool referalerror = false;

  bool companyNameerror = false;

  bool paninvaliderror = false;

  bool companyInvaliderror = false;

  String panNumber = '';

  String? gstNumber;

  bool address = false;

  bool gstError = false;

  String? travelAgent = 'yes';

  String? travelVEndor = 'no';

  String? gender = '';

  bool genderError = false;

  bool isEmailValid = false;

  String? base64one;

  bool isuploadone = false;

  String? base64two;

  bool isuploadtwo = false;

  String? base64three;

  bool isuploadthree = false;

  bool aadarvalid = false;

  bool panvalid = false;

  bool owneraadarvalid = false;

  bool ownername = false;

  bool ownerphone = false;

  bool? isname = false;

  bool? privacy = false;

  bool hide = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Custom Action - getEmailandPhone] action in Driver_register_1 widget.
  String? emailresult;
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'q1g6hd1p' /* Name is required */,
      );
    }

    if (!RegExp('^[A-Za-z ]+\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'uibzzxbt' /* Invalid name */,
      );
    }
    return null;
  }

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for mobileno widget.
  FocusNode? mobilenoFocusNode;
  TextEditingController? mobilenoTextController;
  String? Function(BuildContext, String?)? mobilenoTextControllerValidator;
  String? _mobilenoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '58d8f6mk' /* Mobile number is required */,
      );
    }

    return null;
  }

  // State field(s) for OwnerName widget.
  FocusNode? ownerNameFocusNode;
  TextEditingController? ownerNameTextController;
  String? Function(BuildContext, String?)? ownerNameTextControllerValidator;
  // State field(s) for Ownercontact widget.
  FocusNode? ownercontactFocusNode;
  TextEditingController? ownercontactTextController;
  String? Function(BuildContext, String?)? ownercontactTextControllerValidator;
  // State field(s) for SwitchListTile widget.
  bool? switchListTileValue;
  // Stores action output result for [Bottom Sheet - citySearch] action in Container widget.
  dynamic city;
  // State field(s) for referral widget.
  FocusNode? referralFocusNode;
  TextEditingController? referralTextController;
  String? Function(BuildContext, String?)? referralTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Action Block - Referelnumbercheck] action in SubmitButton widget.
  bool? referalnumbercheck;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    nameTextControllerValidator = _nameTextControllerValidator;
    mobilenoTextControllerValidator = _mobilenoTextControllerValidator;
  }

  @override
  void dispose() {
    columnController1?.dispose();
    columnController2?.dispose();
    columnController3?.dispose();
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    mobilenoFocusNode?.dispose();
    mobilenoTextController?.dispose();

    ownerNameFocusNode?.dispose();
    ownerNameTextController?.dispose();

    ownercontactFocusNode?.dispose();
    ownercontactTextController?.dispose();

    referralFocusNode?.dispose();
    referralTextController?.dispose();
  }
}
