import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => SplashScreenWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => SplashScreenWidget(),
        ),
        FFRoute(
          name: SplashScreenWidget.routeName,
          path: SplashScreenWidget.routePath,
          builder: (context, params) => SplashScreenWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: SMSCodeWidget.routeName,
          path: SMSCodeWidget.routePath,
          builder: (context, params) => SMSCodeWidget(
            phonenumber: params.getParam(
              'phonenumber',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: VerifiedSuccessfullyWidget.routeName,
          path: VerifiedSuccessfullyWidget.routePath,
          builder: (context, params) => VerifiedSuccessfullyWidget(
            phonenumber: params.getParam(
              'phonenumber',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: DriverRegister1Widget.routeName,
          path: DriverRegister1Widget.routePath,
          builder: (context, params) => DriverRegister1Widget(
            mobilenumber: params.getParam(
              'mobilenumber',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: DriverRegister2Widget.routeName,
          path: DriverRegister2Widget.routePath,
          builder: (context, params) => DriverRegister2Widget(),
        ),
        FFRoute(
          name: DashboardWidget.routeName,
          path: DashboardWidget.routePath,
          builder: (context, params) => DashboardWidget(),
        ),
        FFRoute(
          name: ExploreAppWidget.routeName,
          path: ExploreAppWidget.routePath,
          builder: (context, params) => ExploreAppWidget(),
        ),
        FFRoute(
          name: PrivacyPolicyWidget.routeName,
          path: PrivacyPolicyWidget.routePath,
          builder: (context, params) => PrivacyPolicyWidget(),
        ),
        FFRoute(
          name: HelpandSupportWidget.routeName,
          path: HelpandSupportWidget.routePath,
          builder: (context, params) => HelpandSupportWidget(),
        ),
        FFRoute(
          name: InformationWidget.routeName,
          path: InformationWidget.routePath,
          builder: (context, params) => InformationWidget(),
        ),
        FFRoute(
          name: VehicleInfoWidget.routeName,
          path: VehicleInfoWidget.routePath,
          builder: (context, params) => VehicleInfoWidget(),
        ),
        FFRoute(
          name: DocumentsInfoWidget.routeName,
          path: DocumentsInfoWidget.routePath,
          builder: (context, params) => DocumentsInfoWidget(),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          builder: (context, params) => EditProfileWidget(),
        ),
        FFRoute(
          name: CargoListWidget.routeName,
          path: CargoListWidget.routePath,
          builder: (context, params) => CargoListWidget(),
        ),
        FFRoute(
          name: RideHistoryViewWidget.routeName,
          path: RideHistoryViewWidget.routePath,
          builder: (context, params) => RideHistoryViewWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: DriverRegister2CargoWidget.routeName,
          path: DriverRegister2CargoWidget.routePath,
          builder: (context, params) => DriverRegister2CargoWidget(
            rideorcargo: params.getParam(
              'rideorcargo',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: RideorCargoRegisterWidget.routeName,
          path: RideorCargoRegisterWidget.routePath,
          builder: (context, params) => RideorCargoRegisterWidget(
            rideorcargo: params.getParam(
              'rideorcargo',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: NewReigistrationWidget.routeName,
          path: NewReigistrationWidget.routePath,
          builder: (context, params) => NewReigistrationWidget(
            registrationType: params.getParam(
              'registrationType',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: PermissionRequiredWidget.routeName,
          path: PermissionRequiredWidget.routePath,
          builder: (context, params) => PermissionRequiredWidget(),
        ),
        FFRoute(
          name: PickupWidget.routeName,
          path: PickupWidget.routePath,
          builder: (context, params) => PickupWidget(
            bookingId: params.getParam(
              'bookingId',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: DummyMapWidget.routeName,
          path: DummyMapWidget.routePath,
          builder: (context, params) => DummyMapWidget(),
        ),
        FFRoute(
          name: TermsCategoriesListWidget.routeName,
          path: TermsCategoriesListWidget.routePath,
          builder: (context, params) => TermsCategoriesListWidget(),
        ),
        FFRoute(
          name: ReferFriendsWidget.routeName,
          path: ReferFriendsWidget.routePath,
          builder: (context, params) => ReferFriendsWidget(),
        ),
        FFRoute(
          name: ProfileViewWidget.routeName,
          path: ProfileViewWidget.routePath,
          builder: (context, params) => ProfileViewWidget(),
        ),
        FFRoute(
          name: RechargeBalanceWidget.routeName,
          path: RechargeBalanceWidget.routePath,
          builder: (context, params) => RechargeBalanceWidget(),
        ),
        FFRoute(
          name: InviteFriendsWidget.routeName,
          path: InviteFriendsWidget.routePath,
          builder: (context, params) => InviteFriendsWidget(),
        ),
        FFRoute(
          name: CargoViewWidget.routeName,
          path: CargoViewWidget.routePath,
          builder: (context, params) => CargoViewWidget(
            bookingId: params.getParam(
              'bookingId',
              ParamType.int,
            ),
            userseq: params.getParam(
              'userseq',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: NotificationsAlertsWidget.routeName,
          path: NotificationsAlertsWidget.routePath,
          builder: (context, params) => NotificationsAlertsWidget(),
        ),
        FFRoute(
          name: RidehistoryWidget.routeName,
          path: RidehistoryWidget.routePath,
          builder: (context, params) => RidehistoryWidget(),
        ),
        FFRoute(
          name: MemberShipWidget.routeName,
          path: MemberShipWidget.routePath,
          builder: (context, params) => MemberShipWidget(),
        ),
        FFRoute(
          name: OutstationHistoryViewWidget.routeName,
          path: OutstationHistoryViewWidget.routePath,
          builder: (context, params) => OutstationHistoryViewWidget(
            bookkingId: params.getParam(
              'bookkingId',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: OnboadingCopyWidget.routeName,
          path: OnboadingCopyWidget.routePath,
          builder: (context, params) => OnboadingCopyWidget(),
        ),
        FFRoute(
          name: ContactsWidget.routeName,
          path: ContactsWidget.routePath,
          builder: (context, params) => ContactsWidget(),
        ),
        FFRoute(
          name: HelpAndSupportChatWidget.routeName,
          path: HelpAndSupportChatWidget.routePath,
          builder: (context, params) => HelpAndSupportChatWidget(
            ticketId: params.getParam(
              'ticketId',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: HelpAndSupportTechWidget.routeName,
          path: HelpAndSupportTechWidget.routePath,
          builder: (context, params) => HelpAndSupportTechWidget(
            id: params.getParam(
              'id',
              ParamType.int,
            ),
            name: params.getParam(
              'name',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SettingWidget.routeName,
          path: SettingWidget.routePath,
          builder: (context, params) => SettingWidget(),
        ),
        FFRoute(
          name: CargoPickupWidget.routeName,
          path: CargoPickupWidget.routePath,
          builder: (context, params) => CargoPickupWidget(
            bookingId: params.getParam(
              'bookingId',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: AboutusWidget.routeName,
          path: AboutusWidget.routePath,
          builder: (context, params) => AboutusWidget(),
        ),
        FFRoute(
          name: VehicleinfoeditWidget.routeName,
          path: VehicleinfoeditWidget.routePath,
          builder: (context, params) => VehicleinfoeditWidget(
            vehicleid: params.getParam(
              'vehicleid',
              ParamType.int,
            ),
            vehicletype: params.getParam(
              'vehicletype',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: OtherDeviceLogoutpageWidget.routeName,
          path: OtherDeviceLogoutpageWidget.routePath,
          builder: (context, params) => OtherDeviceLogoutpageWidget(),
        ),
        FFRoute(
          name: CargoHistoryViewWidget.routeName,
          path: CargoHistoryViewWidget.routePath,
          builder: (context, params) => CargoHistoryViewWidget(
            bookingId: params.getParam(
              'bookingId',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: DriverEarningWidget.routeName,
          path: DriverEarningWidget.routePath,
          builder: (context, params) => DriverEarningWidget(),
        ),
        FFRoute(
          name: SampleWidget.routeName,
          path: SampleWidget.routePath,
          builder: (context, params) => SampleWidget(),
        ),
        FFRoute(
          name: OutstationPickupWidget.routeName,
          path: OutstationPickupWidget.routePath,
          builder: (context, params) => OutstationPickupWidget(
            bookingId: params.getParam(
              'bookingId',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: SosListWidget.routeName,
          path: SosListWidget.routePath,
          builder: (context, params) => SosListWidget(),
        ),
        FFRoute(
          name: NoInterNetWidget.routeName,
          path: NoInterNetWidget.routePath,
          builder: (context, params) => NoInterNetWidget(),
        ),
        FFRoute(
          name: NoBookingWidget.routeName,
          path: NoBookingWidget.routePath,
          builder: (context, params) => NoBookingWidget(),
        ),
        FFRoute(
          name: ProfileDocumentWidget.routeName,
          path: ProfileDocumentWidget.routePath,
          builder: (context, params) => ProfileDocumentWidget(),
        ),
        FFRoute(
          name: OverLaypageWidget.routeName,
          path: OverLaypageWidget.routePath,
          builder: (context, params) => OverLaypageWidget(),
        ),
        FFRoute(
          name: SampleCopyWidget.routeName,
          path: SampleCopyWidget.routePath,
          builder: (context, params) => SampleCopyWidget(),
        ),
        FFRoute(
          name: SampleCopyCopyWidget.routeName,
          path: SampleCopyCopyWidget.routePath,
          builder: (context, params) => SampleCopyCopyWidget(),
        ),
        FFRoute(
          name: CashWithdrawListWidget.routeName,
          path: CashWithdrawListWidget.routePath,
          builder: (context, params) => CashWithdrawListWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(
        hasTransition: true,
        transitionType: PageTransitionType.rightToLeft,
        duration: Duration(milliseconds: 300),
      );
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
