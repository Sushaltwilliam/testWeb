import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'dart:async';
import 'profile_document_widget.dart' show ProfileDocumentWidget;
import 'package:flutter/material.dart';

class ProfileDocumentModel extends FlutterFlowModel<ProfileDocumentWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Action Block - cameraPernissionCheck] action in Button widget.
  bool? camera1;
  bool isDataUploading_images = false;
  FFUploadedFile uploadedLocalFile_images =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // Stores action output result for [Backend Call - API (Aadhar Image Driver Update)] action in Button widget.
  ApiCallResponse? driveraadar;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Button widget.
  bool? camera2;
  bool isDataUploading_images1 = false;
  FFUploadedFile uploadedLocalFile_images1 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Backend Call - API (Aadhar Image Owner Update)] action in Button widget.
  ApiCallResponse? owneraadar;
  // Stores action output result for [Action Block - cameraPernissionCheck] action in Button widget.
  bool? camera3;
  bool isDataUploading_images2 = false;
  FFUploadedFile uploadedLocalFile_images2 =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Backend Call - API (Driver Pan Image Update)] action in Button widget.
  ApiCallResponse? driverpan;

  /// Query cache managers for this widget.

  final _driverPersonalDocumentManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> driverPersonalDocument({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _driverPersonalDocumentManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDriverPersonalDocumentCache() =>
      _driverPersonalDocumentManager.clear();
  void clearDriverPersonalDocumentCacheKey(String? uniqueKey) =>
      _driverPersonalDocumentManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDriverPersonalDocumentCache();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleted;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
