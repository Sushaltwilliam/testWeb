import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'package:flutter/material.dart';

class MemberShipModel extends FlutterFlowModel<MemberShipWidget> {
  ///  Local state fields for this page.

  int? selectedIndex;

  int? selectedMemberShip;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Membership Plan View)] action in Button widget.
  ApiCallResponse? membershipPlanView;
  // Stores action output result for [Custom Action - initiateRazorPayPayment] action in Button widget.
  dynamic paymentResult;

  /// Query cache managers for this widget.

  final _memberShipListManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> memberShipList({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _memberShipListManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMemberShipListCache() => _memberShipListManager.clear();
  void clearMemberShipListCacheKey(String? uniqueKey) =>
      _memberShipListManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearMemberShipListCache();
  }

  /// Action blocks.
  Future buyMemberShip(BuildContext context) async {
    ApiCallResponse? membershipSubscription;

    logFirebaseEvent('BuyMemberShip_backend_call');
    membershipSubscription =
        await MembershipApiGroup.memberShipUpdateDriverCall.call(
      authToken: FFAppState().authtoken,
      driverId: FFAppState().DriverId,
      membershipId: selectedMemberShip,
      graphurl: FFAppConstants.graphqlurl,
    );

    if ((membershipSubscription.succeeded ?? true)) {
      logFirebaseEvent('BuyMemberShip_navigate_to');

      context.pushNamed(RechargeBalanceWidget.routeName);

      logFirebaseEvent('BuyMemberShip_custom_action');
      await actions.showToastMessage(
        context,
        'Membership Purchased Successfully',
        'success',
        5,
      );
    } else {
      return;
    }
  }
}
