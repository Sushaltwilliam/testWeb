import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 's_m_s_code_widget.dart' show SMSCodeWidget;
import 'package:flutter/material.dart';

class SMSCodeModel extends FlutterFlowModel<SMSCodeWidget> {
  ///  Local state fields for this page.

  bool isResend = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  String? _pinCodeControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'w95gaa0s' /* Field is required */,
      );
    }
    if (val.length < 4) {
      return 'Requires 4 characters.';
    }
    return null;
  }

  // Stores action output result for [Backend Call - API (Confirm Otp)] action in SubmitButton widget.
  ApiCallResponse? otpConfirmationResponse;
  // Stores action output result for [Backend Call - API (Driver vehicle Type Check)] action in SubmitButton widget.
  ApiCallResponse? registrationtypeCheck;
  // Stores action output result for [Backend Call - API (One Signal Driver Post)] action in SubmitButton widget.
  ApiCallResponse? oneSignalPostResult;
  // State field(s) for Timer widget.
  final timerInitialTimeMs = 30000;
  int timerMilliseconds = 30000;
  String timerValue = StopWatchTimer.getDisplayTime(
    30000,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // Stores action output result for [Backend Call - API (Send Otp)] action in Button widget.
  ApiCallResponse? sentOtpResponse;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
    pinCodeControllerValidator = _pinCodeControllerValidator;
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();

    timerController.dispose();
  }
}
