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

class ImageCropNewRound extends StatefulWidget {
  const ImageCropNewRound({
    Key? key,
    this.width,
    this.height,
    this.uploadImage,
    this.refreshAction,
  });

  final double? width;
  final double? height;
  final FFUploadedFile? uploadImage;
  final Future Function(String? croppedString)? refreshAction;

  @override
  _ImageCropNewRoundState createState() => _ImageCropNewRoundState();
}

class _ImageCropNewRoundState extends State<ImageCropNewRound> {
  // final _cropController = CropController();

  // Uint8List? _imageData;
  // @override
  // void initState() {
  //   super.initState();
  //   // load image
  //   _loadImage();
  // }

  // bool _isLoading = false;

  // Future<void> _loadImage() async {
  //   if (widget.uploadImage!.bytes != null) {
  //     setState(() {
  //       _imageData = widget.uploadImage!.bytes;
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
  //   return Container(
  //     width: MediaQuery.sizeOf(context).width,
  //     height: 800,
  //     decoration: BoxDecoration(
  //       color: FlutterFlowTheme.of(context).secondaryBackground,
  //     ),
  //     child: Column(
  //       mainAxisSize: MainAxisSize.max,
  //       children: [
  //         Flexible(
  //           child: Column(
  //             mainAxisSize: MainAxisSize.max,
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Column(
  //                 mainAxisSize: MainAxisSize.max,
  //                 children: [
  //                   Container(
  //                     width: MediaQuery.sizeOf(context).width,
  //                     height: 300,
  //                     decoration: BoxDecoration(
  //                       color: FlutterFlowTheme.of(context).secondaryBackground,
  //                       border: Border.all(
  //                         width: 0,
  //                       ),
  //                     ),
  //                     child: Crop(
  //                       progressIndicator: const CircularProgressIndicator(),
  //                       controller: _cropController,
  //                       image: _imageData!,
  //                       onCropped: (cropped) {
  //                         print('Cropped Image' + cropped.toString());

  //                         // Uint8List to base64
  //                         String base64Image = base64Encode(cropped);
  //                         widget.refreshAction!(base64Image);
  //                         print(
  //                             'Cropped Image Base64' + base64Image.toString());
  //                         // _refreshACtion();
  //                       },
  //                       aspectRatio: 4 / 3,
  //                       maskColor: Colors.white.withOpacity(0.3),
  //                       initialRectBuilder: (viewportRect, imageRect) {
  //                         return Rect.fromLTRB(
  //                           viewportRect.left + imageRect.left + 20,
  //                           viewportRect.top + imageRect.top + 20,
  //                           viewportRect.right - imageRect.left - 20,
  //                           viewportRect.bottom - imageRect.top - 20,
  //                         );
  //                       },

  //                       // initialSize: 0.5,
  //                       // initialArea: Rect.fromLTWH(240, 212, 800, 600),

  //                       // withCircleUi: true,

  //                       onStatusChanged: (status) => setState(() {}),
  //                       initialSize: 0.5,
  //                       withCircleUi: true,
  //                       cornerDotBuilder: (size, edgeAlignment) =>
  //                           const DotControl(
  //                               // color: Colors.blue
  //                               color: Color.fromARGB(255, 0, 150, 0)),
  //                       interactive: false,
  //                       radius: 20,
  //                       onMoved: (newRect) {
  //                         // do something with current cropping area.
  //                       },
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //               Padding(
  //                 padding: EdgeInsets.all(20),
  //                 child: Row(
  //                   mainAxisSize: MainAxisSize.max,
  //                   mainAxisAlignment: MainAxisAlignment.end,
  //                   children: [
  //                     Flexible(
  //                       child: _isLoading == true
  //                           ? FFButtonWidget(
  //                               onPressed: () {
  //                                 // _toggleLoading();
  //                               },
  //                               text: 'Loading...',
  //                               options: FFButtonOptions(
  //                                 height: 50,
  //                                 width: MediaQuery.sizeOf(context).width * 1.0,
  //                                 padding: EdgeInsetsDirectional.fromSTEB(
  //                                     24, 0, 24, 0),
  //                                 iconPadding: EdgeInsetsDirectional.fromSTEB(
  //                                     5, 0, 0, 0),
  //                                 color:
  //                                     FlutterFlowTheme.of(context).buttonGreen,
  //                                 textStyle: FlutterFlowTheme.of(context)
  //                                     .titleSmall
  //                                     .override(
  //                                       fontFamily: 'Poppins',
  //                                       color: Colors.white,
  //                                     ),
  //                                 elevation: 3,
  //                                 borderSide: BorderSide(
  //                                   color: Colors.transparent,
  //                                   width: 1,
  //                                 ),
  //                                 borderRadius: BorderRadius.circular(8),
  //                               ),
  //                             )
  //                           : FFButtonWidget(
  //                               onPressed: () {
  //                                 // _toggleLoading();
  //                                 setState(() {
  //                                   _isLoading = true;
  //                                 });
  //                                 // delay for 1 second
  //                                 Future.delayed(Duration(seconds: 1), () {
  //                                   _cropController.crop();
  //                                 });
  //                               },
  //                               text: 'Crop',
  //                               options: FFButtonOptions(
  //                                 height: 50,
  //                                 width: MediaQuery.sizeOf(context).width * 1.0,
  //                                 padding: EdgeInsetsDirectional.fromSTEB(
  //                                     24, 0, 24, 0),
  //                                 iconPadding: EdgeInsetsDirectional.fromSTEB(
  //                                     5, 0, 0, 0),
  //                                 color:
  //                                     FlutterFlowTheme.of(context).buttonGreen,
  //                                 textStyle: FlutterFlowTheme.of(context)
  //                                     .titleSmall
  //                                     .override(
  //                                       fontFamily: 'Poppins',
  //                                       color: Colors.white,
  //                                     ),
  //                                 elevation: 3,
  //                                 borderSide: BorderSide(
  //                                   color: Colors.transparent,
  //                                   width: 1,
  //                                 ),
  //                                 borderRadius: BorderRadius.circular(8),
  //                               ),
  //                             ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ].divide(SizedBox(height: 50)),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
