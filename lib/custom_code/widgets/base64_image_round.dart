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

import 'dart:convert';

class Base64ImageRound extends StatefulWidget {
  const Base64ImageRound({
    super.key,
    this.width,
    this.height,
    this.base64String,
  });

  final double? width;
  final double? height;
  final String? base64String;

  @override
  State<Base64ImageRound> createState() => _Base64ImageRoundState();
}

class _Base64ImageRoundState extends State<Base64ImageRound> {
  @override
  Widget build(BuildContext context) {
    final bytes = base64Decode(widget.base64String!);

    return Container(
        width: 110,
        height: 110,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: Image.memory(bytes));
  }
}
