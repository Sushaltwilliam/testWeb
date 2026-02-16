// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart'
    as picker;
import 'package:bottom_picker/bottom_picker.dart';

Future dateandtimepick(BuildContext context) async {
  DateTime _maximumDate = DateTime.now().add(Duration(days: 9125));
  // Add your function code here!
  DateTime? olddate =
      (FFAppState().dateAndTimePickLicence ?? DateTime.now()) as DateTime?;

  DateTime currDate;
  if (olddate != null && olddate != "null") {
    currDate = olddate;
  } else {
    currDate = DateTime.now();
  }

  // picker.DatePicker.showDateTimePicker(context,
  //     showTitleActions: true,
  //     minTime: DateTime.now(),
  //     currentTime: currDate,
  //     maxTime: _maximumDate, onChanged: (date) {
  //   print(
  //       'change $date in time zone ' + date.timeZoneOffset.inHours.toString());
  // }, onConfirm: (date) {
  //   FFAppState().update(() {
  //     FFAppState().dateAndTimePickLicence = date;
  //   });
  //   print('$date');
  // }, locale: picker.LocaleType.en);

  // BottomPicker.date(
  //   pickerTitle: Text(
  //     '',
  //     style: TextStyle(
  //       fontWeight: FontWeight.bold,
  //       fontSize: 15,
  //       color: Colors.blue,
  //     ),
  //   ),
  //   dateOrder: DatePickerDateOrder.dmy,
  //   initialDateTime: currDate,
  //   maxDateTime: _maximumDate,
  //   minDateTime: DateTime.now(),
  //   pickerTextStyle: TextStyle(
  //     color: Colors.blue,
  //     fontWeight: FontWeight.bold,
  //     fontSize: 12,
  //   ),
  //   onChange: (index) {
  //     print(index);
  //   },
  //   onSubmit: (index) {
  //     print(index);
  //   },
  //   bottomPickerTheme: BottomPickerTheme.plumPlate,
  // ).show(context);
}
