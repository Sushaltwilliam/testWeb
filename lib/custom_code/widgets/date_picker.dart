// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:scroll_date_picker/scroll_date_picker.dart';

class DatePicker extends StatefulWidget {
  const DatePicker({
    super.key,
    this.width,
    this.height,
    required this.dateTime,
    required this.refreshAction,
  });

  final double? width;
  final double? height;
  final String dateTime;
  final Future Function(String? dateselected)? refreshAction;

  @override
  State<DatePicker> createState() => _DatePickerState();
}

class _DatePickerState extends State<DatePicker> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.parse(widget.dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.sizeOf(context).height * 0.3,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height * 0.2,
            width: widget.width,
            child: ScrollDatePicker(
              viewType: [
                DatePickerViewType.day,
                DatePickerViewType.month,
                DatePickerViewType.year,
              ],
              selectedDate: _selectedDate,
              minimumDate: DateTime.now(),
              maximumDate: DateTime.now().add(Duration(days: 9125)),
              locale: Locale('en'),
              onDateTimeChanged: (DateTime value) {
                setState(() {
                  _selectedDate = value;
                });
              },
            ),
          ),
          Align(
            alignment: AlignmentDirectional(0, 1),
            child: FFButtonWidget(
              onPressed: () {
                widget.refreshAction!(_selectedDate.toString());
              },
              text: 'Submit',
              options: FFButtonOptions(
                width: MediaQuery.sizeOf(context).width,
                height: 51,
                padding: EdgeInsetsDirectional.fromSTEB(24, 0, 24, 0),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                color: FlutterFlowTheme.of(context).buttonGreen,
                textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                      fontFamily: 'Poppins',
                      color: Colors.white,
                      fontSize: 19,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                elevation: 0,
                borderSide: BorderSide(
                  color: Colors.transparent,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(11),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
