import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'add_money_new_model.dart';
export 'add_money_new_model.dart';

class AddMoneyNewWidget extends StatefulWidget {
  const AddMoneyNewWidget({
    super.key,
    required this.id,
    required this.refreshAction,
  });

  final int? id;
  final Future Function()? refreshAction;

  @override
  State<AddMoneyNewWidget> createState() => _AddMoneyNewWidgetState();
}

class _AddMoneyNewWidgetState extends State<AddMoneyNewWidget> {
  late AddMoneyNewModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddMoneyNewModel());

    _model.walletTextController ??= TextEditingController();
    _model.walletFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {
          _model.walletTextController?.text =
              FFLocalizations.of(context).getText(
            '9afec9wd' /* 100 */,
          );
        }));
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
        padding: EdgeInsets.all(15.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              FFLocalizations.of(context).getText(
                'nz4405dm' /* Add Money */,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).textHead,
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            TextFormField(
              controller: _model.walletTextController,
              focusNode: _model.walletFocusNode,
              autofocus: false,
              obscureText: false,
              decoration: InputDecoration(
                hintText: FFLocalizations.of(context).getText(
                  'sdedyp4j' /* ₹ 500 */,
                ),
                hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).lightColor45Percent,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).labelMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelMedium.fontStyle,
                    ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).containerBorder,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).containerBorder,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).error,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).error,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                prefixIcon: Icon(
                  Icons.currency_rupee_rounded,
                ),
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.roboto(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
              maxLength: 5,
              buildCounter: (context,
                      {required currentLength,
                      required isFocused,
                      maxLength}) =>
                  null,
              keyboardType: TextInputType.number,
              validator:
                  _model.walletTextControllerValidator.asValidator(context),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[0-9]'))
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('ADD_MONEY_NEW_Container_raphmua9_ON_TAP');
                    logFirebaseEvent('Container_update_component_state');
                    _model.selectedIndex = 1;
                    safeSetState(() {});
                    logFirebaseEvent('Container_set_form_field');
                    safeSetState(() {
                      _model.walletTextController?.text = '500';
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _model.selectedIndex == 1
                          ? FlutterFlowTheme.of(context).buttonGreen
                          : Color(0x00000000),
                      borderRadius: BorderRadius.circular(4.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).textColor5A5A5A,
                      ),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(13.0, 5.0, 13.0, 5.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'nj4aua2k' /* ₹ 500 */,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.roboto(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: _model.selectedIndex == 1
                                  ? FlutterFlowTheme.of(context).white
                                  : FlutterFlowTheme.of(context).textHead,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('ADD_MONEY_NEW_Container_sye5ope3_ON_TAP');
                    logFirebaseEvent('Container_update_component_state');
                    _model.selectedIndex = 2;
                    safeSetState(() {});
                    logFirebaseEvent('Container_set_form_field');
                    safeSetState(() {
                      _model.walletTextController?.text = '1000';
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _model.selectedIndex == 2
                          ? FlutterFlowTheme.of(context).buttonGreen
                          : Color(0x00000000),
                      borderRadius: BorderRadius.circular(4.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).textColor5A5A5A,
                      ),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(13.0, 5.0, 13.0, 5.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          'pil46njf' /* ₹ 1000 */,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.roboto(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: _model.selectedIndex == 2
                                  ? FlutterFlowTheme.of(context).white
                                  : FlutterFlowTheme.of(context).textHead,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('ADD_MONEY_NEW_Container_x0obvnmq_ON_TAP');
                    logFirebaseEvent('Container_update_component_state');
                    _model.selectedIndex = 3;
                    safeSetState(() {});
                    logFirebaseEvent('Container_set_form_field');
                    safeSetState(() {
                      _model.walletTextController?.text = '1500';
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _model.selectedIndex == 3
                          ? FlutterFlowTheme.of(context).buttonGreen
                          : Color(0x00000000),
                      borderRadius: BorderRadius.circular(4.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).textColor5A5A5A,
                      ),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(13.0, 5.0, 13.0, 5.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          '9j82klkh' /* ₹ 1500 */,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.roboto(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: _model.selectedIndex == 3
                                  ? FlutterFlowTheme.of(context).white
                                  : FlutterFlowTheme.of(context).textHead,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 15.0)),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'ADD_MONEY_NEW_COMP_CANCEL_BTN_ON_TAP');
                        logFirebaseEvent('Button_bottom_sheet');
                        Navigator.pop(context);
                      },
                      text: FFLocalizations.of(context).getText(
                        'fp7x0yil' /* Cancel */,
                      ),
                      options: FFButtonOptions(
                        width: MediaQuery.sizeOf(context).width * 0.5,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle: FlutterFlowTheme.of(context)
                            .titleSmall
                            .override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).locationRed,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).locationRed,
                          width: 0.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'ADD_MONEY_NEW_COMP_ADD_MONEY_BTN_ON_TAP');
                        if (!isWeb) {
                          logFirebaseEvent('Button_custom_action');
                          _model.paymentProcessResult =
                              await actions.initiateRazorPayPayment(
                            context,
                            'Recharge Wallet',
                            _model.walletTextController.text != ''
                                ? _model.walletTextController.text
                                : '100',
                          );
                          if (getJsonField(
                            _model.paymentProcessResult,
                            r'''$.status''',
                          )) {
                            logFirebaseEvent('Button_action_block');
                            _model.walletResult =
                                await action_blocks.walletAddMoney(
                              context,
                              amount: int.tryParse(
                                  _model.walletTextController.text),
                              walletId: widget.id,
                              transID: getJsonField(
                                _model.paymentProcessResult,
                                r'''$.paymentId''',
                              ).toString(),
                            );
                            if (_model.walletResult!) {
                              logFirebaseEvent('Button_execute_callback');
                              await widget.refreshAction?.call();
                              logFirebaseEvent('Button_bottom_sheet');
                              Navigator.pop(context);
                              logFirebaseEvent('Button_custom_action');
                              await actions.showToastMessage(
                                context,
                                'Amount added to wallet successfully',
                                'success',
                                5,
                              );
                            } else {
                              logFirebaseEvent('Button_bottom_sheet');
                              Navigator.pop(context);
                              logFirebaseEvent('Button_custom_action');
                              await actions.showToastMessage(
                                context,
                                'Payment Failed',
                                'error',
                                5,
                              );
                            }
                          } else {
                            logFirebaseEvent('Button_bottom_sheet');
                            Navigator.pop(context);
                            logFirebaseEvent('Button_custom_action');
                            await actions.showToastMessage(
                              context,
                              'Payment Failed',
                              'error',
                              5,
                            );
                          }
                        } else {
                          logFirebaseEvent('Button_action_block');
                          _model.walletResultweb =
                              await action_blocks.walletAddMoney(
                            context,
                            amount:
                                int.tryParse(_model.walletTextController.text),
                            walletId: widget.id,
                            transID: '',
                          );
                          if (_model.walletResultweb!) {
                            logFirebaseEvent('Button_execute_callback');
                            await widget.refreshAction?.call();
                            logFirebaseEvent('Button_bottom_sheet');
                            Navigator.pop(context);
                            logFirebaseEvent('Button_custom_action');
                            await actions.showToastMessage(
                              context,
                              'Amount added to wallet successfully',
                              'success',
                              5,
                            );
                          } else {
                            logFirebaseEvent('Button_bottom_sheet');
                            Navigator.pop(context);
                            logFirebaseEvent('Button_custom_action');
                            await actions.showToastMessage(
                              context,
                              'Payment Failed',
                              'error',
                              5,
                            );
                          }
                        }

                        safeSetState(() {});
                      },
                      text: FFLocalizations.of(context).getText(
                        'r0crt2hw' /* Add Money */,
                      ),
                      options: FFButtonOptions(
                        width: MediaQuery.sizeOf(context).width * 0.5,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).buttonGreen,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          width: 0.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 15.0)),
              ),
            ),
          ].divide(SizedBox(height: 15.0)),
        ),
      ),
    );
  }
}
