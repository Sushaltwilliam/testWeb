// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

import 'index.dart'; // Imports other custom actions
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '/backend/api_requests/api_calls.dart';
import 'dart:async';

Future<dynamic> initiateRazorPayPayment(
  BuildContext context,
  String? description,
  String price,
) async {
  // Add your function code here!
  Razorpay _razorpay = Razorpay();

  // create an instance of Razorpay

  // create a map for storing the response data from Razor
  String razorpayKey = FFAppConstants.razorPayKey;
  String name = FFAppState().username;
  String email = FFAppState().email;
  String phone = FFAppState().mobilenumber;
  print('name' + name);
  print('email' + email);
  print('phone' + phone);
  String paymentId = '';

  var options = {
    'key': razorpayKey,
    'amount': (double.parse(price) * 100)
        .toInt(), // Amount in the smallest currency unit (e.g., paise for INR)
    'name': name,
    'description': description,
    'prefill': {'name': name, 'email': email, 'contact': '+91' + phone},
    'external': {
      'wallets': ['paytm', 'phonepe', 'googlepay'],
    },
  };
  // _razorpay.open(options);

  try {
    _razorpay.open(options);
  } catch (e) {
    print(e);
    return false;
  }

  Completer<bool> completer = Completer();

  print('initiateRazorPayPayment');
  _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (response) {
    paymentId = response.paymentId;
    completer.complete(true); // Payment successful
  });

  _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (response) {
    completer.complete(false); // Payment failed
  });

  return {
    'status': await completer.future,
    'paymentId': paymentId,
  }; // Return true or false based on the event

  // return a Future value waiting for the payment response

  // create a function for handling payment success
}
