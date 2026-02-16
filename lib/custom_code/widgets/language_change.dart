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

import 'package:translator/translator.dart';

class LanguageChange extends StatefulWidget {
  const LanguageChange({
    super.key,
    this.width,
    this.height,
    this.content,
    this.lang,
  });

  final double? width;
  final double? height;
  final String? content;
  final String? lang;

  @override
  State<LanguageChange> createState() => _LanguageChangeState();
}

class _LanguageChangeState extends State<LanguageChange> {
  String translatedText = '';
  @override
  void initState() {
    super.initState();
    translate();
    // prints exemplo

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  void main() async {}
  translate() async {
    final translator = GoogleTranslator();

    // var translation =
    //     await translator.translate("Dart is very cool!", to: 'ta');
    // print(translation);

    var translations =
        await translator.translate(widget.content!, to: widget.lang!);
    setState(() {
      translatedText = translations.text;
      print(translatedText);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          translatedText,
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Readex Pro',
                fontSize: 11,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
        ),
      ],
    );
  }
}
