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

// audio_initialize.dart

import 'package:get_it/get_it.dart';
import 'package:alarmplayer/alarmplayer.dart';

class AudioService {
  final Alarmplayer alarmplayer = Alarmplayer();

  Future<void> initialize() async {
    try {
      print('Audio source initialized successfully.');
    } catch (e) {
      print('Error initializing audio source: $e');
    }
  }

  Future<void> play() async {
    try {
      print('Audio playing successfully.');
      if (await alarmplayer.IsPlaying()) {
        alarmplayer.StopAlarm();
        alarmplayer.Alarm(
            url: "assets/audios/ringtone.mp3",
            volume: 1.0, // optional, set the volume, default 1.
            looping: false // optional, if you want to loop you're alarm or not
            // is done playing. Note if you're alarm is on loop you're callback won't be executed
            );
      } else {
        alarmplayer.Alarm(
            url: "assets/audios/ringtone.mp3",
            volume: 1.0, // optional, set the volume, default 1.
            looping: false, // optional, if you want to loop you're alarm or not
            callback: () {
              print("Alarm is done playing");
            }
            // is done playing. Note if you're alarm is on loop you're callback won't be executed
            );
      }
    } catch (e) {
      print('Error playing audio: $e');
    }
  }

  Future<void> playbooking() async {
    try {
      print('Audio playing successfully.');
      if (await alarmplayer.IsPlaying()) {
        alarmplayer.StopAlarm();
        alarmplayer.Alarm(
            url: "assets/audios/confirmbooking.mp3",
            volume: 1.0, // optional, set the volume, default 1.
            looping: false // optional, if you want to loop you're alarm or not
            // is done playing. Note if you're alarm is on loop you're callback won't be executed
            );
      } else {
        alarmplayer.Alarm(
            url: "assets/audios/confirmbooking.mp3",
            volume: 1.0, // optional, set the volume, default 1.
            looping: false, // optional, if you want to loop you're alarm or not
            callback: () {
              print("Alarm is done playing");
            }
            // is done playing. Note if you're alarm is on loop you're callback won't be executed
            );
      }
    } catch (e) {
      print('Error playing audio: $e');
    }
  }

  Future<void> pause() async {
    // await _audioPlayer.pause();
  }

  Future<void> stop() async {
    if (await alarmplayer.IsPlaying()) {
      alarmplayer.StopAlarm();
    }
  }
}

class AudioInitialize extends StatefulWidget {
  const AudioInitialize({super.key, this.width, this.height});

  final double? width;
  final double? height;

  @override
  State<AudioInitialize> createState() => _AudioInitializeState();
}

class _AudioInitializeState extends State<AudioInitialize> {
  @override
  void initState() {
    super.initState();
    // Register the AudioService singleton if it hasn't been registered yet
    if (!GetIt.instance.isRegistered<AudioService>()) {
      GetIt.instance.registerSingleton<AudioService>(AudioService());
      print('AudioService registered successfully.');
    }

    _initializeAudio();
  }

  Future<void> _initializeAudio() async {
    final audioService = GetIt.instance<AudioService>();
    await audioService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      child: Center(
        child: Text('Audio Initialized'),
      ),
    );
  }
}
