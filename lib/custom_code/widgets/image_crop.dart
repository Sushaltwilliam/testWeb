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
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'dart:ui' as ui;
// import 'package:crop_your_image/crop_your_image.dart';

class ImageCrop extends StatefulWidget {
  const ImageCrop({
    Key? key,
    this.width,
    this.height,
    this.base64String,
    this.refreshAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final String? base64String;
  final Future<dynamic> Function()? refreshAction;

  @override
  _ImageCropState createState() => _ImageCropState();
}

class _ImageCropState extends State<ImageCrop> {
  // final _cropController = CropController();

  // Future<void> _refreshACtion() async {
  //   if (widget.refreshAction != null) {
  //     await widget.refreshAction!();
  //   }
  // }

  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     children: [
  //       Container(
  //         width: widget.width,
  //         height: 600,
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //           borderRadius: BorderRadius.circular(8),
  //         ),
  //         child: Crop(
  //           controller: _cropController,
  //           image: Uint8List.fromList(
  //             base64Decode(widget.base64String!),
  //           ),
  //           onCropped: (cropped) {
  //             print('Cropped Image' + cropped.toString());

  //             // Uint8List to base64
  //             String base64Image = base64Encode(cropped);

  //             FFAppState().update(() {
  //               FFAppState().cropedBase64 = base64Image;
  //             });
  //             print('Cropped Image Base64' + base64Image.toString());
  //             _refreshACtion();
  //           },
  //           aspectRatio: 4 / 3,
  //           // initialSize: 0.5,
  //           // initialArea: Rect.fromLTWH(240, 212, 800, 600),

  //           // withCircleUi: true,

  //           onStatusChanged: (status) => setState(() {}),
  //           initialSize: 0.5,
  //           cornerDotBuilder: (size, edgeAlignment) =>
  //               const DotControl(color: Colors.blue),
  //           interactive: false,
  //           radius: 20,
  //           onMoved: (newRect) {
  //             // do something with current cropping area.
  //           },
  //         ),
  //       ),
  //       Padding(
  //         padding: EdgeInsets.fromLTRB(0, 8, 0, 0),
  //         child: Row(
  //           mainAxisSize: MainAxisSize.max,
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Padding(
  //               padding: EdgeInsetsDirectional.fromSTEB(15, 0, 0, 0),
  //               child: InkWell(
  //                   splashColor: Colors.transparent,
  //                   focusColor: Colors.transparent,
  //                   hoverColor: Colors.transparent,
  //                   highlightColor: Colors.transparent,
  //                   onTap: () async {
  //                     // controller.rotateLeft();
  //                   },
  //                   child: Icon(
  //                     Icons.undo,
  //                     color: FlutterFlowTheme.of(context).secondaryText,
  //                     size: 35,
  //                   )),
  //             ),
  //             InkWell(
  //               splashColor: Colors.transparent,
  //               focusColor: Colors.transparent,
  //               hoverColor: Colors.transparent,
  //               highlightColor: Colors.transparent,
  //               onTap: () async {
  //                 // controller.rotateRight();
  //               },
  //               child: Icon(
  //                 Icons.redo,
  //                 color: FlutterFlowTheme.of(context).secondaryText,
  //                 size: 35,
  //               ),
  //             ),
  //             Padding(
  //               padding: EdgeInsetsDirectional.fromSTEB(0, 0, 15, 0),
  //               child: InkWell(
  //                 splashColor: Colors.transparent,
  //                 focusColor: Colors.transparent,
  //                 hoverColor: Colors.transparent,
  //                 highlightColor: Colors.transparent,
  //                 onTap: () async {
  //                   print('Crop Image');
  //                   final cropped = _cropController.crop();
  //                 },
  //                 child: Icon(
  //                   Icons.check,
  //                   color: FlutterFlowTheme.of(context).secondaryText,
  //                   size: 35,
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       )
  //     ],
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
