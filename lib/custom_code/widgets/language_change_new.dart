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

import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
}

class LanguageChangeNew extends StatefulWidget {
  const LanguageChangeNew({
    super.key,
    this.width,
    this.height,
    this.input,
    this.language,
    this.refreshAction,
  });

  final double? width;
  final double? height;
  final String? input;
  final String? language;
  final Future Function(String? language)? refreshAction;

  @override
  State<LanguageChangeNew> createState() => _LanguageChangeNewState();
}

class _LanguageChangeNewState extends State<LanguageChangeNew> {
  String title = "";

  @override
  void initState() {
    setState(() {
      title = widget.input!;
    });

    if (widget.language == "tamil") {
      _translateText(title);
    }
    print(widget.input);

    print(title);
    super.initState();
  }

  Future<void> _translateText(String text) async {
    final response = await http.get(
      Uri.parse(
        'https://translation.googleapis.com/language/translate/v2?q=$text&source=en&target=ta&key=AIzaSyDyN6xCNA_t1eFVCrCHHSA5wlFcaPWqTzw',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      widget.refreshAction!(data['data']['translations'][0]['translatedText']);
      setState(() {
        title = data['data']['translations'][0]['translatedText'];
      });
    } else {
      throw Exception('Failed to translate text');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          textAlign: TextAlign.start,
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Readex Pro',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
        ),
      ],
    );
  }
}
