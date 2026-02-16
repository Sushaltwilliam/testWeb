import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/flutter_flow/request_manager.dart';

import 'cargo_pickup_widget.dart' show CargoPickupWidget;
import 'dart:async';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class CargoPickupModel extends FlutterFlowModel<CargoPickupWidget> {
  ///  Local state fields for this page.

  String mapmode = 'route';

  List<FFUploadedFile> fileList = [];
  void addToFileList(FFUploadedFile item) => fileList.add(item);
  void removeFromFileList(FFUploadedFile item) => fileList.remove(item);
  void removeAtIndexFromFileList(int index) => fileList.removeAt(index);
  void insertAtIndexInFileList(int index, FFUploadedFile item) =>
      fileList.insert(index, item);
  void updateFileListAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      fileList[index] = updateFn(fileList[index]);

  List<int> idList = [];
  void addToIdList(int item) => idList.add(item);
  void removeFromIdList(int item) => idList.remove(item);
  void removeAtIndexFromIdList(int index) => idList.removeAt(index);
  void insertAtIndexInIdList(int index, int item) => idList.insert(index, item);
  void updateIdListAtIndex(int index, Function(int) updateFn) =>
      idList[index] = updateFn(idList[index]);

  String? pickuplanguagenew;

  String? droplanguagenew;

  String? dropContant = 'Drop Contact';

  int timertext = 0;

  bool timerbool = false;

  int timertextNew = 1800000;

  bool endtimer = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Cargo Booking View Confirm)] action in CargoPickup widget.
  ApiCallResponse? cargobook;
  // Stores action output result for [Backend Call - API (Cargo Booking View Confirm)] action in CargoPickup widget.
  ApiCallResponse? cargoBookViewnew1;
  // Stores action output result for [Backend Call - API (Find Vehicle Waiting Time)] action in CargoPickup widget.
  ApiCallResponse? waitingtime1;
  InstantTimer? LoadTimer;
  // Stores action output result for [Backend Call - API (Driver SOS)] action in Container widget.
  ApiCallResponse? callNumber;
  bool isDataUploading_uploadData = false;
  FFUploadedFile uploadedLocalFile_uploadData =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // Stores action output result for [Custom Action - uploadTobase64] action in Button widget.
  String? uploadedFilebase64;
  // Stores action output result for [Backend Call - API (Ir Attachment Post)] action in Button widget.
  ApiCallResponse? attachmentPost;
  bool apiRequestCompleted = false;
  String? apiRequestLastUniqueKey;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController;

  // Stores action output result for [Backend Call - API (Cargo Get Chat Channel)] action in Container widget.
  ApiCallResponse? getChannelIdResult1;
  // Stores action output result for [Backend Call - API (Phone Number Get)] action in Container widget.
  ApiCallResponse? phoneNumberGetCopy1;
  // Stores action output result for [Backend Call - API (Cargo Booking View Confirm)] action in Button widget.
  ApiCallResponse? cargoBookViewnew;
  // Stores action output result for [Backend Call - API (Find Vehicle Waiting Time)] action in Button widget.
  ApiCallResponse? waitingtime;
  InstantTimer? starttimernew;
  // Stores action output result for [Backend Call - API (Cargo Pick Up Reached Check)] action in Button widget.
  ApiCallResponse? checkPickReach;
  // Stores action output result for [Backend Call - API (Cargo Booking View Confirm)] action in Button widget.
  ApiCallResponse? cargoBookViewpre;
  // Stores action output result for [Backend Call - API (Find Vehicle Waiting Time)] action in Button widget.
  ApiCallResponse? waitingtimepre;
  InstantTimer? starttimernewpre;
  // Stores action output result for [Backend Call - API (Check Destination Cargo)] action in Button widget.
  ApiCallResponse? checkDestination;
  // Stores action output result for [Backend Call - API (Cargo Booking View Confirm)] action in Button widget.
  ApiCallResponse? cargoBookViewnew2;
  // Stores action output result for [Backend Call - API (Find Vehicle Waiting Time)] action in Button widget.
  ApiCallResponse? waitingtime2;
  InstantTimer? starttimernewreach;
  // Stores action output result for [Backend Call - API (Cargo Booking View Confirm)] action in CargoBookingbeforeCompleteDest widget.
  ApiCallResponse? cargoBookViewaccept;
  // Stores action output result for [Backend Call - API (Find Vehicle Waiting Time)] action in CargoBookingbeforeCompleteDest widget.
  ApiCallResponse? waitingtimeaccept;
  InstantTimer? starttimernewaccept;
  // Stores action output result for [Backend Call - API (Cargo Done Status Change)] action in Button widget.
  ApiCallResponse? bookingCompleteResult;

  /// Query cache managers for this widget.

  final _cargoBookingViewConfirmManager =
      FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> cargoBookingViewConfirm({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _cargoBookingViewConfirmManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCargoBookingViewConfirmCache() =>
      _cargoBookingViewConfirmManager.clear();
  void clearCargoBookingViewConfirmCacheKey(String? uniqueKey) =>
      _cargoBookingViewConfirmManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    LoadTimer?.cancel();
    expandableExpandableController.dispose();
    starttimernew?.cancel();
    starttimernewpre?.cancel();
    starttimernewreach?.cancel();
    starttimernewaccept?.cancel();

    /// Dispose query cache managers for this widget.

    clearCargoBookingViewConfirmCache();
  }

  /// Action blocks.
  Future timerValue(BuildContext context) async {}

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
