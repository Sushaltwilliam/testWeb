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

import 'package:fast_contacts/fast_contacts.dart';
import 'package:permission_handler/permission_handler.dart';

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
Future<List<dynamic>> getContacts(String? search) async {
  // Add your function code here!
  var status = await Permission.contacts.request();
  if (status.isGranted) {
    // Permission granted, proceed with fetching contacts
  } else if (status.isPermanentlyDenied) {
    // Permission permanently denied, show explanation to the user
  } else {
    // Permission denied, show explanation to the user and ask again
  }
  final contacts = await FastContacts.getAllContacts();

  // loop contacts
  var array = [];
  for (var contact in contacts) {
    final phones = contact.phones.map((e) => e.number).join(', ');

    // split numbers

    var arrayNumbers = phones.split(',');

    var contactMap = {
      'name': contact.displayName,
      'phone': arrayNumbers[0] ?? '',
    };
    if (contactMap['phone'] != '') {
      array.add(contactMap);
    }
  }

  if (search != null && search != '') {
    // search in array with name or phone
    var filteredArray = array
        .where((element) =>
            element['name']
                .toString()
                .toLowerCase()
                .contains(search.toLowerCase()) ||
            element['phone']
                .toString()
                .toLowerCase()
                .contains(search.toLowerCase()))
        .toList();
    return filteredArray;
  }

  return array;
}
