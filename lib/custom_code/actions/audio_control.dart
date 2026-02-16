// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:semja_partner/custom_code/widgets/audio_initialize.dart';

import 'index.dart'; // Imports other custom actions
// audio_control.dart

import 'package:get_it/get_it.dart';

Future audioControl(String type) async {
  print(' playing audio: ');
  try {
    final AudioService _audioService = GetIt.instance<AudioService>();
    if (type == 'play') {
      await _audioService.play();
    } else if (type == 'booking') {
      await _audioService.playbooking();
    } else {
      await _audioService.stop();
    }
  } catch (e) {
    print('Error playing audio in audioControl: $e');
  }
}
