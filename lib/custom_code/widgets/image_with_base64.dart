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
import 'package:flutter_image/flutter_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class ImageWithBase64 extends StatefulWidget {
  const ImageWithBase64({
    Key? key,
    this.width,
    this.height,
    this.webUrl,
  }) : super(key: key);

  final double? width;
  final double? height;
  final String? webUrl;

  @override
  _ImageWithBase64State createState() => _ImageWithBase64State();
}

class _ImageWithBase64State extends State<ImageWithBase64> {
  var imageUrl = "";
  var driverId = FFAppState().DriverId;
  @override
  void initState() {
    // clear image cache
    imageCache!.clear();
    imageUrl =
        "https://${widget.webUrl}/web/image?model=vb.driver.master&id=${driverId}&field=image";
    super.initState();
    // imageUrlToBase64();
    print('image url: $imageUrl');
    // set state to image url in 5 seconds
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('Image');
    const int maxAttempt = 3;
    const Duration attemptTimeout = Duration(seconds: 2);
    return Container(
      width: 50,
      height: 50,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: Image(
        fit: BoxFit.cover,
        image: kIsWeb
            ? Image.network(imageUrl).image
            : NetworkImageWithRetry(
                imageUrl,
                scale: 0.8,
                fetchStrategy: (Uri uri, FetchFailure? failure) async {
                  final FetchInstructions fetchInstruction =
                      FetchInstructions.attempt(
                    uri: uri,
                    timeout: attemptTimeout,
                  );

                  if (failure != null && failure.attemptCount > maxAttempt) {
                    return FetchInstructions.giveUp(uri: uri);
                  }

                  return fetchInstruction;
                },
              ),
      ),
    );
  }
}
