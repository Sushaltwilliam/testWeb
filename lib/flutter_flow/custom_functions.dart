import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';

double? jsonToDouble(dynamic value) {
  if (value is int) {
    return value.toDouble();
  } else if (value is double) {
    return value;
  } else if (value is String) {
    return double.tryParse(value);
  } else {
    return 0.0;
  }
}

String? imageConverterFAQNew(
  int? id,
  String? model,
  String? url,
  String? field,
) {
  if (id == null) {
    return null;
  }

  if (model == null) {
    return null;
  }

  if (field == null) {
    return null;
  }

  String? imageurl =
      'https://${url}/web/image?model=${model}&id=${id}&field=${field}';
  return imageurl;
}

int? jsonToInteger(dynamic value) {
  if (value is int) {
    return value;
  } else if (value is String) {
    return int.tryParse(value);
  } else {
    return 0;
  }
}

String? jsonToString(dynamic value) {
  if (value == null) {
    return "";
  } else if (value is String) {
    return value;
  } else if (value is num) {
    return value.toString();
  } else if (value is bool) {
    return value.toString();
  } else if (value is List) {
    return json.encode(value);
  } else if (value is Map) {
    return json.encode(value);
  } else if (value is DateTime) {
    return DateFormat('yyyy-MM-ddTHH:mm:ss').format(value);
  } else if (value is DateTimeRange) {
    final start = DateFormat('yyyy-MM-ddTHH:mm:ss').format(value.start);
    final end = DateFormat('yyyy-MM-ddTHH:mm:ss').format(value.end);
    return '$start/$end';
  } else if (value is FFPlace) {
    final latLng = '${value.latLng.latitude},${value.latLng.longitude}';
    final name = value.name;
    final address = value.address;
    final city = value.city;
    final state = value.state;
    final country = value.country;
    final zipCode = value.zipCode;
    return '$latLng/$name/$address/$city/$state/$country/$zipCode';
  } else if (value is Duration) {
    return value.inMilliseconds.toString();
  } else if (value is double) {
    return value.toString();
  } else {
    return "";
  }
}

int? changeStringToInt(String? qrvalue) {
  print('qrvalue');
  print(qrvalue);
  if (qrvalue == null || qrvalue == "null" || qrvalue == '') {
    return 0;
  }
// convert  string to integer
  int? qrvalue1 = int.parse(qrvalue!);
  return qrvalue1;
}

String? checkInputisEmpty(String? answer) {
  if (answer == null || answer == 'null') {
    return '-';
  } else {
    return answer;
  }
}

String? checkisEmptyreturnString(String? data) {
  if (data == null || data == 'null') {
    return "";
  } else {
    return data;
  }
}

String? fileNetworkView(int id) {
  final url =
      "https://erp.semja.in/web/image?model=ir.attachment&id=$id&field=datas";

  return url;
}

String isNull(String? value) {
  print('time');
  print(value);
  if (value == null || value == 'null' || value == "") {
    return '';
  } else {
    return value;
  }
}

String? removeAllHtmlTags(String? stringhtmlText) {
  if (stringhtmlText == null) {
    return null;
  }
  return stringhtmlText.replaceAll(RegExp(r'<[^>]*>'), '');
}

String? imageConverterFAQ(
  int? id,
  String? model,
  String? url,
  String? field,
) {
  if (id == null) {
    return null;
  }

  if (model == null) {
    return null;
  }

  if (field == null) {
    return null;
  }

  String? imageurl =
      'https://${url}/web/image?model=${model}&id=${id}&field=${field}';
  return imageurl;
}

dynamic getLatLngByLocation(LatLng? currentLocation) {
  if (currentLocation == null) {
    return null;
  } else {
    final data = {
      "lat": currentLocation.latitude,
      "lng": currentLocation.longitude,
    };
    return data;
  }
}

bool? documentValidation(List<dynamic>? documentList) {
  if (documentList == null || documentList == 'null') {
    return false;
  }
  print(documentList);
  for (var i = 0; i < documentList.length; i++) {
    if (documentList[i]['name'] == 'Driver License' ||
        documentList[i]['name'] == 'Vehicle Number Plate' ||
        documentList[i]['name'] == 'Insurance' ||
        documentList[i]['name'] == 'RC Book Front') {
      if (documentList[i]['attachment_success'] != true) {
        print('false');
        print(i);
        return false;
      }
    }
  }
  return true;
}

String? documentImage(
  int? id,
  String? url,
) {
  if (id == null) {
    return null;
  }

  if (url == null) {
    return null;
  }

  String? imageurl = 'https://${url}/web/image/${id}';
  return imageurl;
}

bool? equalValueCheckString(
  String? value1,
  String? value2,
) {
  if (value1 == value2) {
    return true;
  }
  return false;
}

String? listDateFormate(String? listDate) {
  if (listDate == null || listDate == 'null' || listDate == 'DD/MM/YYYY') {
    return '';
  }
  var date = DateTime.parse(listDate);
  var formatter = new DateFormat('dd MMM,yyyy');
  String formatted = formatter.format(date);
  return formatted;
}

String? changeUppercasetoLower(String? upper) {
  // change uppdercase to lowercase
  if (upper == null) {
    return null;
  }
  return upper.toLowerCase();
}

DateTime? convertStringToDateTime(String? date) {
  if (date == null || date == 'null') {
    return DateTime.now();
  }
  return DateTime.parse(date);
}

dynamic statusNameChange(String? status) {
  switch (status) {
    case 'draft':
      return {'status': 'Draft', 'color': '#FFA500'};
    case 'confirm':
      return {'status': 'Confirm', 'color': '#D1E3F4'};
    case 'transit':
      return {'status': 'In Transit', 'color': '#EAD183'};
    case 'done':
      return {'status': 'Done', 'color': '#7ECC6f'};
    case 'cancel':
      return {'status': 'Cancelled', 'color': '#ff0000'};
    default:
      return {'status': 'Draft', 'color': '#FFA500'};
  }
}

String? dateTimeFormat(String? datetime) {
  if (datetime == null || datetime == 'null') {
    return '-';
  }
  DateTime dateTime = DateTime.parse(datetime!);
  return DateFormat('MMM d, yyyy HH:mm').format(dateTime);
}

String? amountSymbol(
  String? amount,
  String? symbol,
) {
  if (symbol == 'null' || symbol == null) {
    symbol = "₹";
  }

  if (amount == 'null' || amount == null) {
    return symbol + " 0";
  }
  String rupeeSymbol = symbol + " ";
  double amountnew = double.parse(amount);
  String amountString =
      amountnew.toStringAsFixed(2); // Convert to string with 2 decimal places

  List<String> parts =
      amountString.split('.'); // Split integer and decimal parts
  String integerPart = parts[0];
  String decimalPart = parts[1];

  double decimalvalue = double.parse(decimalPart);

  // Directly use the integer part without formatting
  String formattedAmount = "";
  if (decimalvalue > 0) {
    formattedAmount = '$rupeeSymbol$integerPart.$decimalPart';
  } else {
    formattedAmount = '$rupeeSymbol$integerPart';
  }
  return formattedAmount;
}

String? displayTimeFormat(String? datetime) {
  // display time format 5.30 Am for from datetime
  if (datetime == null) {
    return null;
  }
  final parsedDate = DateTime.parse(datetime);
  final formattedTime = DateFormat.jm().format(parsedDate);
  return formattedTime;
}

bool? jsontoBoolCheck(dynamic jsonbool) {
  if (jsonbool == null || jsonbool == 'null') {
    return false;
  }
  return jsonbool;
}

String? timeOnly(String? datetime) {
  // date and time to filter time 8:29 pm
  if (datetime == null || datetime == "null") return '';
  final DateFormat format = DateFormat('h:mm a');
  final DateTime parsedDateTime = DateTime.parse(datetime);
  final Duration subtractedDuration = Duration(hours: 5, minutes: 30);
  final DateTime updatedDateTime = parsedDateTime.add(subtractedDuration);
  final String formattedTime = format.format(updatedDateTime);

  return formattedTime;
}

LatLng? conCatLatLng(
  String? lat,
  String? lng,
) {
  // concadinate lat and lng to LATLNG
  if (lat == null || lat == 'null') {
    lat = "0.0";
  }
  if (lng == null || lng == 'null') {
    lng = "0.0";
  }
  final latitude = double.tryParse(lat);
  final longitude = double.tryParse(lng);
  if (latitude == null || longitude == null) {
    return null;
  }
  return LatLng(latitude, longitude);
}

String? getDrivingModeGoogleURL(
  String? lat,
  String? lng,
) {
  // get driving mode google url
  if (lat == null || lng == null) {
    return null;
  }
  final url =
      'https://www.google.com/maps/dir/?api=1&travelmode=driving&destination=$lat,$lng';
  return url;
}

String? convertToDateMonYearTimeFormat(String? datetime) {
  if (datetime == null || datetime == 'null') {
    return '';
  }
  DateTime dateTime = DateTime.parse(datetime!);
  return DateFormat('d MMM yyyy, HH:mm a').format(dateTime).toString();
}

dynamic registerForm2Json(
  String? key,
  dynamic value,
  dynamic appstate,
) {
  if (key == null) {
    return appstate;
  }
  if (appstate == null) {
    appstate = {};
  }
  if (value == null) {
    value = {};
  }
  // check key already exist in appstate
  if (appstate.containsKey(key)) {
    appstate[key] = value;
  } else {
    appstate.addAll({key: value});
  }
  print("Register App state");
  print(appstate);
  return appstate;
}

dynamic stringToJson(String? text) {
  if (text == null) {
    return {};
  }

  var textJson = {text};
  return textJson;
}

dynamic stringToJasonEncode(
  String? key,
  String? value,
) {
  if (key == null || value == null) {
    return {};
  }
  var textJson = {key: value};
  return textJson;
}

String? addFiveHours(String? timeAdd) {
  // Time addition five hours
  if (timeAdd == null || timeAdd == 'null') {
    return null;
  }
  final DateFormat format = DateFormat('dd-MM-yyyy hh:mm');
  final DateTime parsedDateTime = DateTime.parse(timeAdd);
  final Duration subtractedDuration = Duration(hours: 5, minutes: 30);
  final DateTime updatedDateTime = parsedDateTime.add(subtractedDuration);
  final String formattedTime = format.format(updatedDateTime);

  return formattedTime;
}

String? currencySymple(String? amount) {
  if (amount == null || amount == "null") {
    return "₹";
  }
  return "₹ $amount";
}

String replaceTextWithInputString(
  String? inputString,
  String? replaceString,
  String? newString,
) {
  if (inputString == null || replaceString == null || newString == null) {
    return '';
  }
  return inputString.replaceAll(replaceString, newString);
}

String? dateDayHours(String? dateandtime) {
  // calculate munites hours days and month in given dateandtime
  if (dateandtime == null) return null;

  final dateTime = DateTime.parse(dateandtime);
  final now = DateTime.now();

  final difference = now.difference(dateTime);

  if (difference.inMinutes < 1) {
    return 'just now';
  } else if (difference.inHours < 1) {
    final minutes = difference.inMinutes;
    return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
  } else if (difference.inDays < 1) {
    final hours = difference.inHours;
    return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
  } else if (difference.inDays < 30) {
    final days = difference.inDays;
    return '$days ${days == 1 ? 'day' : 'days'} ago';
  } else {
    final formatter = DateFormat('MMM d, yyyy');
    return formatter.format(dateTime);
  }
}

String? subtractdatetime(String? dateandtime) {
  if (dateandtime == null || dateandtime == "null") {
    return "";
  }
  final currentDateTime = DateTime.parse(dateandtime);
  final Duration subtractedDuration = Duration(hours: 5, minutes: 30);
  final DateTime updatedDateTime = currentDateTime.add(subtractedDuration);

// You can format the updatedDateTime if desired
  final DateFormat formatter = DateFormat('dd-MM-yyyy HH:mm:ss a');
  final String formattedDateTime = formatter.format(updatedDateTime);

  return formattedDateTime;
}

String? stringCaptalization(String? text) {
  if (text == null || text == "null") {
    return "";
  }

  return text.toUpperCase();
}

bool? checkLengthofString(
  String? text,
  int? lengthnum,
  String? type,
) {
  if (text == null || text == "null") {
    return false;
  }
  if (lengthnum == null || lengthnum == "null") {
    return false;
  }

  int textLength = text.length;
  switch (type) {
    case 'max':
      if (textLength <= lengthnum) {
        return true;
      }
      break;
    case 'min':
      if (textLength >= lengthnum) {
        return true;
      }
      break;
    case 'equal':
      if (textLength == lengthnum) {
        return true;
      }
      break;
    default:
      return false;
      break;
  }
  return false;
}

String? goToMapRide(
  String fromLat,
  String fromLng,
  String toLat,
  String toLng,
) {
  return "https://www.google.com/maps/dir/?api=1&origin=${fromLat!},%20${fromLng!}&destination=${toLat!},%20${toLng!}&travelmode=driving&dir_action=navigate";
}

double? convertstringtoDouble(String? value) {
  if (value == null || value == 'null') {
    return 0.0;
  }
  try {
    return double.parse(value);
  } catch (e) {
    return 0.0;
  }
}

String? base64Concat(
  String? type,
  String? base,
) {
  // data:image/type;base64,base  get value concat funtion
  if (type == null || base == null) {
    return null;
  }
  return 'data:image/$type;base64,$base';
}

String? driverPositionOrdinalNumbers(String? driverPosition) {
  // generates ordinal numbers (1st, 2nd, 3rd, etc.)
  if (driverPosition == null) {
    return null;
  }
  final int position = int.tryParse(driverPosition) ?? 0;
  final int mod100 = position % 100;
  if (mod100 >= 11 && mod100 <= 13) {
    return '${position}th';
  }
  switch (position % 10) {
    case 1:
      return '${position}st';
    case 2:
      return '${position}nd';
    case 3:
      return '${position}rd';
    default:
      return '${position}th';
  }
}

String? storeLicence(String? licence) {
  // change input format AA1111111111111 to AA11 11111111111
  if (licence == null || licence.length != 15) {
    return 'invalid';
  }
  final formattedLicence = licence.toUpperCase().replaceAllMapped(
      RegExp(r'^([A-Z]{2})(\d{2})(\d{11})$'),
      (match) => '${match.group(1)}${match.group(2)} ${match.group(3)}');
  return formattedLicence;
}

dynamic fromTo(DateTime date) {
  // Subtract 5 hours and 30 minutes from the datetime
  DateTime startDate = DateTime(date.year, date.month, date.day, 0, 0, 0);
  DateTime endDate = DateTime(date.year, date.month, date.day, 23, 59, 59);

  // Subtract 5 hours and 30 minutes from both start and end dates
  DateTime adjustedStartDate =
      startDate.subtract(Duration(hours: 5, minutes: 30));
  DateTime adjustedEndDate = endDate.subtract(Duration(hours: 5, minutes: 30));

  // Format the dates
  String startFormattedDate =
      DateFormat('yyyy-MM-ddTHH:mm:ss').format(adjustedStartDate);
  String endFormattedDate =
      DateFormat('yyyy-MM-ddTHH:mm:ss').format(adjustedEndDate);

  // Construct the JSON object
  return {
    "start": startFormattedDate,
    "end": endFormattedDate,
  };
}

int findMinFarePrice(
  List<int>? fareList,
  int? currFare,
) {
  // find the min fare in the list and calculate the difference with the CurrFare
  if (fareList == null || fareList.isEmpty || currFare == null) {
    return 0;
  }
  int minFare = fareList.reduce(math.min);
  return currFare - minFare;
}

int findBidingPosition(
  List<int>? amountList,
  List<int>? driverIdList,
  int? driverId,
) {
  // asc the amount list with driver list find the position with driver id
  if (amountList == null || driverIdList == null || driverId == null) {
    return 0;
  }

  final driverIndex = driverIdList.indexOf(driverId);
  if (driverIndex == -1) {
    return 0;
  }

  final driverAmount = amountList[driverIndex];
  final sortedAmountList = List<int>.from(amountList)..sort();
  final driverPosition = sortedAmountList.indexOf(driverAmount);

  return driverPosition + 1;
}

dynamic historyStatusNameChange(String? status) {
  var returnvalue = {"value": "-", "color": ""};
  switch (status) {
    case 'schedule':
      returnvalue = {"value": "Schedule", "color": "#188c8c"};
      break;
    case 'done':
      returnvalue = {"value": "Completed", "color": "#07703C"};
      break;
    case 'cancel':
      returnvalue = {"value": "Cancelled", "color": "#F44336"};
      break;
    default:
      returnvalue = {"value": "Progress", "color": "#808080"};
  }

  return returnvalue;
}

int? findListCount(dynamic listvalue) {
  if (listvalue == null || listvalue == '' || listvalue == '') {
    return 0;
  }
  if (listvalue is List) {
    return listvalue.length;
  } else {
    return 0;
  }
}

String? onchangeConvertToUppercase(String? value) {
  // TextFeild Onchange Convert To Uppercase
  // ignore: unnecessary_null_comparison
  return (value != null) ? value.toUpperCase() : null;
}

String? findTimeDifference(
  String? startDateTime,
  String? endDateTime,
) {
  // find difference between end and start and return as  HH hr MM min format
  if (startDateTime == null || endDateTime == null) {
    return null;
  }

  final start = DateTime.parse(startDateTime);
  final end = DateTime.parse(endDateTime);

  final duration = end.difference(start);

  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);

  return '${hours.toString().padLeft(2, '0')} hr ${minutes.toString().padLeft(2, '0')} min';
}

bool checkNoNegotions(List<dynamic> listvalue) {
  var totalCount = listvalue.length;
  var incCount = 0;
  print(listvalue);
  for (var i = 0; i < totalCount; i++) {
    if (listvalue[i]["request_status"] == "no") {
      incCount++;
    }
  }
  print(incCount);

  print(totalCount);

  if (totalCount == incCount) {
    return true;
  } else {
    return false;
  }
}

String? convertMinutesToDayHoursMin(int? minutes) {
  // convert minutes to day hours (if no day don't show day)
  if (minutes == null) return null;

  final Duration duration = Duration(minutes: minutes);
  final int days = duration.inDays;
  final int hours = duration.inHours.remainder(24);
  final int minutesLeft = duration.inMinutes.remainder(60);

  if (days > 0) {
    return '$days day${days > 1 ? 's' : ''} $hours hour${hours > 1 ? 's' : ''}';
  } else {
    return '$hours hour${hours > 1 ? 's' : ''} $minutesLeft minute${minutesLeft > 1 ? 's' : ''}';
  }
}

String? convertToDateMonthYearTime(String? datetime) {
  if (datetime == null || datetime == 'null') {
    return '';
  }
  DateTime dateTime = DateTime.parse(datetime!);
  return DateFormat('dd-MM-yyyy, HH:mm a').format(dateTime).toString();
}

String? checkLicenseStatus(String? expiredDate) {
  var licenseDate = DateTime.parse(expiredDate!);

  DateTime now = DateTime.now();
  int difference = now.difference(licenseDate).inDays;
  var status = "valid";
  if (difference > 0) {
    status = "expired";
  } else if (difference > -10) {
    status = "expiring";
  } else {
    status = "valid";
  }
  return status;
}

bool? jsontoBool(String? json) {
  // json to boolean funtion
  if (json == null) {
    return null;
  } else {
    return json.toLowerCase() == 'true';
  }
}

dynamic getGivenDateStartEnd(DateTime value) {
  var formatter = new DateFormat('yyyy-MM-dd');
  String formatted = formatter.format(value);
  return {
    'startDate': formatted + ' 00:00:00',
    'endDate': formatted + ' 23:29:59'
  };
}

String? changeLowerCaseToFirstLetterUpperCase(String? lower) {
  // lower case to first letter upper case
  if (lower == null || lower.isEmpty) {
    return null;
  }
  return lower[0].toUpperCase() + lower.substring(1);
}

String? imageconvertorGlobel(
  int? id,
  String? model,
  String? field,
  String? url,
) {
  if (id == null) {
    return null;
  }

  if (model == null) {
    return null;
  }

  if (field == null) {
    return null;
  }

  String? imageurl =
      'https://${url}/web/image?model=${model}&id=${id}&field=${field}';
  return imageurl;
}

int? strToLng(String? text) {
  // text string to length
  if (text == null) {
    return null;
  }
  return text.length;
}

bool? isEmailValid(String? checkEmail) {
  if (checkEmail == null || checkEmail.isEmpty) {
    return true; // Return true if email is empty
  }
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  return emailRegex.hasMatch(checkEmail!);
}

String? showTwoDecimalNumber(double? amount) {
  // To display a floating-point number with only two digits after the decimal point
  if (amount == null) {
    return null;
  } else {
    return amount.toStringAsFixed(2);
  }
}

dynamic irAttachmentId(List<int>? id) {
  print(id);
  var attachment = {'data': []};
  if (id == 'null' || id == null || id == []) {
    return attachment;
  }
  for (var i = 0; i < id.length; i++) {
    attachment["data"]?.add({"ir_attachment_id": id[i]});
  }
  return attachment;
}

List<String>? yearList(int? upto) {
  // list year name from now with input value
  if (upto == null || upto <= 0) {
    return null;
  }
  final currentYear = DateTime.now().year;
  final yearList = List.generate(upto, (index) => currentYear + index);
  return yearList.map((year) => year.toString()).toList();
}

List<String>? monthList(String? year) {
  final now = DateTime.now();
  final currentYear = now.year;
  final months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];

  // Use current year if year is empty
  final targetYear = year?.isEmpty ?? true ? currentYear : int.parse(year!);

  if (targetYear == currentYear) {
    // If the target year is the current year, return months from the current month onward
    return months.sublist(now.month - 1);
  } else {
    // Otherwise, return all months
    return months;
  }
}

List<String>? dateList(
  String? month,
  String? year,
) {
  final now = DateTime.now();
  final currentYear = now.year;
  final currentMonth = now.month;
  final today = DateTime(
      now.year, now.month, now.day); // Get today's date without time component

  // Use current year if year is empty
  final targetYear = year?.isEmpty ?? true ? currentYear : int.parse(year!);

  // Map of month abbreviations to their respective month numbers
  final monthMap = {
    'Jan': 1,
    'Feb': 2,
    'Mar': 3,
    'Apr': 4,
    'May': 5,
    'Jun': 6,
    'Jul': 7,
    'Aug': 8,
    'Sep': 9,
    'Oct': 10,
    'Nov': 11,
    'Dec': 12
  };

  // Use current month if month is empty
  final targetMonth = month?.isEmpty ?? true
      ? currentMonth
      : monthMap[month] ?? (throw ArgumentError('Invalid month abbreviation'));

  // Get the number of days in the specified month and year
  final firstDayOfMonth = DateTime(targetYear, targetMonth, 1);
  final lastDayOfMonth =
      DateTime(targetYear, targetMonth + 1, 1).subtract(Duration(days: 1));
  final daysInMonth = lastDayOfMonth.day;

  // Generate the list of dates
  List<String> dateList = [];
  for (int day = 1; day <= daysInMonth; day++) {
    final date = DateTime(targetYear, targetMonth, day);
    if (date.isAfter(today) || date.isAtSameMomentAs(today)) {
      dateList.add(DateFormat('dd').format(date));
    }
  }

  return dateList;
}

String? changeDateLicenceFormat(
  int year,
  String? month,
  int day,
) {
  // Map of month abbreviations to their respective month numbers
  final monthMap = {
    'Jan': 1,
    'Feb': 2,
    'Mar': 3,
    'Apr': 4,
    'May': 5,
    'Jun': 6,
    'Jul': 7,
    'Aug': 8,
    'Sep': 9,
    'Oct': 10,
    'Nov': 11,
    'Dec': 12
  };

  // Get the month number from the abbreviation
  final monthNumber = monthMap[month];

  if (monthNumber == null) {
    throw ArgumentError('Invalid month abbreviation');
  }

  // Create a DateTime object from the given parameters
  final date = DateTime(year, monthNumber, day);

  // Format the date to 'yyyy-MM-dd'
  final formattedDate = DateFormat('yyyy-MM-dd').format(date);

  return formattedDate;
}

dynamic setLicenceDate(String? date) {
  if (date == null || date == "nulll") {
    return {};
  }

  DateTime parsedDate = DateFormat('yyyy-MM-dd').parse(date);

  String year = DateFormat('yyyy').format(parsedDate);
  String month = DateFormat('MMM').format(parsedDate);
  String day = DateFormat('dd').format(parsedDate);

  return {
    'year': year,
    'month': month,
    'day': day,
  };
}

List<int>? getCargoVehicleType(int input) {
  if (input == 149) {
    return [input];
  } else if (input == 141 || input == 117) {
    return [141, 117];
  } else {
    return [120, 148, 150];
  }
}

String? hoursMin(int? minutes) {
  // given minutes  to convert hours minutes
  if (minutes == null) return null;
  final hours = minutes ~/ 60;
  final remainingMinutes = minutes % 60;
  return '$hours hours $remainingMinutes minutes';
}

int? subractValues(
  int? value1,
  int? value2,
) {
  // subract two values
  if (value1 == null || value1 == "null") {
    value1 = 0;
  }
  if (value2 == null || value2 == "null") {
    value2 = 0;
  }
  print("value1 ${value1}");
  print("value2 ${value2}");
  return value1 - value2;
}

int? cargoTripFateCalculate(
  int? base,
  int? waiting,
  int? donation,
  int? surge,
  int? night,
  int? coupon,
  int? dryrun,
) {
  // add all values if null value comes chage the value to zero no return
  int total = 0;
  total += base ?? 0;
  total += waiting ?? 0;
  total += donation ?? 0;
  total += surge ?? 0;
  total += night ?? 0;
  total += coupon ?? 0;
  total += dryrun ?? 0;
  return total;
}

int? twoDateTimeInterval(
  String? date1,
  String? date2,
) {
  // given tow dates in string (ex:"2024-07-23T06:12:30.226022") please give differnce hours munites seconds
  if (date1 == null || date2 == null) {
    return null;
  }

  DateTime dateTime1 = DateTime.parse(date1);
  DateTime dateTime2 = DateTime.parse(date2);

  // final Duration subtractedDuration = Duration(hours: 5, minutes: 30);
  // final DateTime updatedDateTime = dateTime1.add(subtractedDuration);
  print("dateTime2 ${dateTime2}");
  Duration duration = dateTime2.difference(dateTime1);

  int hours = duration.inHours;
  int minutes = duration.inMinutes.remainder(60);
  int seconds = duration.inSeconds.remainder(60);

  print("twodate ${(hours * 3600 + minutes * 60 + seconds)}");
  return (hours * 3600 + minutes * 60 + seconds);
}

int? difference(
  int? int1,
  int? int2,
) {
  // given two integer difference please
  if (int1 == null || int2 == null) {
    return null;
  }
  return (int1 - (int2 * 1000));
}

String? addFiveyearsReverceTimer(String? timeAdd) {
  // Time addition five hours
  if (timeAdd == null || timeAdd == 'null') {
    return null;
  }
  final DateFormat format = DateFormat('yyyy-MM-dd HH:mm');
  final DateTime parsedDateTime = DateTime.parse(timeAdd);
  final Duration subtractedDuration = Duration(hours: 5, minutes: 30);
  final DateTime updatedDateTime = parsedDateTime.add(subtractedDuration);
  final String formattedTime = format.format(updatedDateTime);
  print("five ${formattedTime}");
  return formattedTime;
}

int? addition(
  int? int1,
  int? int2,
) {
  // two input addition funtion
  if (int1 == null || int2 == null) {
    return null;
  }
  return int1 + int2;
}

int? minToMilli(int? munites) {
  // given munites to millisecond
  if (munites == null) {
    return null;
  }
  return munites * 60 * 1000;
}

String? millisecondsToMin(int? min) {
  // milli seconds convert to minute and seconds
  if (min == null) return null;
  final Duration duration = Duration(milliseconds: min);
  final int seconds = duration.inSeconds % 60;
  final int minutes = duration.inMinutes;
  return '$minutes:$seconds';
}

int? minusToPlus(int? value) {
  // given minus value to plus value
  if (value == null) {
    return null;
  } else if (value < 0) {
    return value.abs();
  } else {
    return value;
  }
}

double? integerTodouble(int? value) {
  // integer to double
  if (value == null) {
    return null;
  } else {
    return value.toDouble();
  }
}

double? walletsubtraction(double? value) {
  // i give one value Subtraction 100 give result
  return value != null ? value - 100 : null;
}

int? stringcount(String? value) {
// get string count
  if (value == null) {
    return null;
  }
  return value.length;
}

String? datetimeformattrip(String? datetime) {
  if (datetime == null) {
    return null; // Return null if input is null
  }

  // Parse the input string into a DateTime object
  DateTime? parsedDateTime = DateTime.tryParse(datetime);

  if (parsedDateTime == null) {
    return null; // Return null if parsing fails
  }

  // Format the date and time as 'DD-MM-YYYY HH:mm'
  String formattedDateTime =
      DateFormat('dd-MM-yyyy HH:mm a').format(parsedDateTime);

  return formattedDateTime;
}
