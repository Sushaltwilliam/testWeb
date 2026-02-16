// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'dart:typed_data';

Future<String> base64totype(String base64String) async {
  Uint8List bytes = base64Decode(base64String);
  return identifyFileType(bytes);
}

String identifyFileType(Uint8List bytes) {
  // Define common file signatures
  Map<String, List<int>> fileSignatures = {
    'jpg': [0xFF, 0xD8, 0xFF],
    'png': [0x89, 0x50, 0x4E, 0x47],
    'pdf': [0x25, 0x50, 0x44, 0x46],
    // Add more file types as needed
  };

  for (var entry in fileSignatures.entries) {
    var signature = entry.value;
    if (_startsWith(bytes, signature)) {
      print("Nav $entry.key");
      return entry.key;
    }
  }

  return 'unknown';
}

bool _startsWith(Uint8List bytes, List<int> signature) {
  if (bytes.length < signature.length) {
    return false;
  }
  for (int i = 0; i < signature.length; i++) {
    if (bytes[i] != signature[i]) {
      return false;
    }
  }
  return true;
}
