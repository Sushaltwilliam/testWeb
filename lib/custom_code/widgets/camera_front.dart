// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:semja_partner/flutter_flow/flutter_flow_icon_button.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:semja_partner/flutter_flow/flutter_flow_widgets.dart';

import 'index.dart'; // Imports other custom widgets
import 'package:camera/camera.dart';
import 'package:path/path.dart' show join;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:video_player/video_player.dart';

class CameraFront extends StatefulWidget {
  const CameraFront({
    super.key,
    this.width,
    this.height,
    this.refreshAction,
  });

  final double? width;
  final double? height;
  final Future Function(String? cambase64)? refreshAction;

  @override
  State<CameraFront> createState() => _CameraFrontState();
}

class _CameraFrontState extends State<CameraFront> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;

  // final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    // _controller = CameraController(
    //   CameraDescription(
    //     name: '0',
    //     lensDirection: CameraLensDirection.front,
    //     sensorOrientation: 0,
    //   ),
    //   ResolutionPreset.high,
    // );
    // _initializeControllerFuture = _controller.initialize();

    // logFirebaseEvent('screen_view', parameters: {'screen_name': 'SampleCopy'});
    // WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final frontCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _controller = CameraController(
      frontCamera,
      ResolutionPreset.high,
    );

    _initializeControllerFuture = _controller!.initialize();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // return Container();
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: AlignmentDirectional(1, 1),
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width,
              height: MediaQuery.sizeOf(context).height * 0.87,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(0),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: MediaQuery.sizeOf(context).width,
                    height: MediaQuery.sizeOf(context).height * 0.87,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    child: FutureBuilder<void>(
                      future: _initializeControllerFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          return CameraPreview(_controller!);
                        } else {
                          return Center(child: CircularProgressIndicator());
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15),
              child: FlutterFlowIconButton(
                borderColor: FlutterFlowTheme.of(context).primary,
                borderRadius: 50,
                borderWidth: 1,
                buttonSize: 75,
                fillColor: FlutterFlowTheme.of(context).buttonGreen,
                icon: Icon(
                  Icons.camera_alt,
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  size: 40,
                ),
                onPressed: () async {
                  print('capture');
                  try {
                    await _initializeControllerFuture;
                    final image = await _controller!.takePicture();

                    // String path =
                    //     await _controller.takePicture().then((XFile? file) {
                    // if (file != null) {
                    //   return file.path;
                    // } else {
                    //   return "";
                    // }
                    // });
                    final file = File(image.path);
                    final bytes = await file.readAsBytes();
                    final base64Image = base64Encode(bytes);
                    await widget.refreshAction!(base64Image!);
                  } catch (e) {
                    print(e);
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}