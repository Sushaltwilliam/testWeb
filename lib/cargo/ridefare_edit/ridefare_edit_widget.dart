import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ridefare_edit_model.dart';
export 'ridefare_edit_model.dart';

class RidefareEditWidget extends StatefulWidget {
  const RidefareEditWidget({
    super.key,
    required this.refreshAction,
    required this.price,
    required this.basePrice,
    required this.minPrice,
    required this.driverTransId,
    required this.bookingid,
    required this.maxPrice,
  });

  final Future Function()? refreshAction;
  final int? price;
  final int? basePrice;
  final int? minPrice;
  final int? driverTransId;
  final int? bookingid;
  final int? maxPrice;

  @override
  State<RidefareEditWidget> createState() => _RidefareEditWidgetState();
}

class _RidefareEditWidgetState extends State<RidefareEditWidget> {
  late RidefareEditModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RidefareEditModel());

    _model.textController ??=
        TextEditingController(text: widget.price?.toString());
    _model.textFieldFocusNode ??= FocusNode();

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

    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(0.0),
          bottomRight: Radius.circular(0.0),
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 53.0,
                  height: 3.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).containerBorder,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 10.0),
              child: Text(
                FFLocalizations.of(context).getText(
                  '3og2jjso' /* Enter Your Fare */,
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).textHead,
                      fontSize: 12.0,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            ),
            TextFormField(
              controller: _model.textController,
              focusNode: _model.textFieldFocusNode,
              autofocus: false,
              obscureText: false,
              decoration: InputDecoration(
                hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).labelMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelMedium.fontStyle,
                    ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).inputBorderColor,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).inputBorderColor,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).error,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).error,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.roboto(
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    fontSize: 16.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
              keyboardType: TextInputType.number,
              validator: _model.textControllerValidator.asValidator(context),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[0-9]'))
              ],
            ),
            if (_model.priceValidation)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 3.0, 0.0, 0.0),
                child: Text(
                  _model.validatationText,
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FontWeight.w300,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).error,
                        fontSize: 13.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w300,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
              child: FFButtonWidget(
                onPressed: () async {
                  logFirebaseEvent('RIDEFARE_EDIT_COMP_SUBMIT_BTN_ON_TAP');
                  if (functions
                          .changeStringToInt(_model.textController.text)! >=
                      widget.minPrice!) {
                    logFirebaseEvent('Button_update_component_state');
                    _model.priceValidation = false;
                    safeSetState(() {});
                    if (functions
                            .changeStringToInt(_model.textController.text)! <=
                        widget.maxPrice!) {
                      logFirebaseEvent('Button_backend_call');
                      _model.decreaseBidAmoun =
                          await DriverAPIGroup.bettingAmountUpdateCall.call(
                        id: widget.driverTransId,
                        amount: double.tryParse(_model.textController.text),
                        authToken: FFAppState().authtoken,
                        graphurl: FFAppConstants.graphqlurl,
                      );

                      logFirebaseEvent('Button_bottom_sheet');
                      Navigator.pop(context);
                      logFirebaseEvent('Button_execute_callback');
                      await widget.refreshAction?.call();
                    } else {
                      logFirebaseEvent('Button_update_component_state');
                      _model.priceValidation = true;
                      _model.validatationText =
                          'Bid Price must less than  ${functions.amountSymbol(widget.maxPrice?.toString(), FFAppState().amountsymbol)}';
                      safeSetState(() {});
                    }
                  } else {
                    logFirebaseEvent('Button_update_component_state');
                    _model.priceValidation = true;
                    _model.validatationText =
                        'Bid Price must greater than  ${functions.amountSymbol(widget.minPrice?.toString(), FFAppState().amountsymbol)}';
                    safeSetState(() {});
                  }

                  safeSetState(() {});
                },
                text: FFLocalizations.of(context).getText(
                  'v9f9g03h' /* Submit */,
                ),
                options: FFButtonOptions(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  height: 51.0,
                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: FlutterFlowTheme.of(context).buttonGreen,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                        color: Colors.white,
                        fontSize: 19.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleSmall.fontStyle,
                      ),
                  elevation: 0.0,
                  borderSide: BorderSide(
                    color: Colors.transparent,
                    width: 0.0,
                  ),
                  borderRadius: BorderRadius.circular(11.0),
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: 0.0,
                  height: 0.0,
                  child: custom_widgets.BookingConfirm(
                    width: 0.0,
                    height: 0.0,
                    refreshAction: () async {
                      logFirebaseEvent(
                          'RIDEFARE_EDIT_Container_uj7u9ubw_CALLBAC');
                      logFirebaseEvent('BookingConfirm_bottom_sheet');
                      Navigator.pop(context);
                    },
                  ),
                ),
                Container(
                  width: 0.0,
                  height: 0.0,
                  child: custom_widgets.BookingCancelUser(
                    width: 0.0,
                    height: 0.0,
                    bookingId: widget.bookingid,
                    refreshAction: () async {
                      logFirebaseEvent(
                          'RIDEFARE_EDIT_Container_q9ipqp8i_CALLBAC');
                      logFirebaseEvent('BookingCancelUser_bottom_sheet');
                      Navigator.pop(context);
                      logFirebaseEvent('BookingCancelUser_custom_action');
                      await actions.showToastMessage(
                        context,
                        'Ride has been cancelled by customer',
                        'success',
                        5,
                      );
                    },
                  ),
                ),
                Container(
                  width: 0.0,
                  height: 0.0,
                  child: custom_widgets.BookingConfirmOtherUser(
                    width: 0.0,
                    height: 0.0,
                    bookingId: widget.bookingid,
                    refreshAction: () async {
                      logFirebaseEvent(
                          'RIDEFARE_EDIT_Container_30ajmf88_CALLBAC');
                      logFirebaseEvent('BookingConfirmOtherUser_bottom_sheet');
                      Navigator.pop(context);
                      logFirebaseEvent('BookingConfirmOtherUser_custom_action');
                      await actions.showToastMessage(
                        context,
                        'Ride has been confirmed by other driver',
                        'success',
                        5,
                      );
                    },
                  ),
                ),
              ].divide(SizedBox(width: 10.0)),
            ),
          ],
        ),
      ),
    );
  }
}
