// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions
import 'dart:async';
import 'dart:io';
import 'package:flutter_upgrade_version/flutter_upgrade_version.dart';
import '/custom_code/actions/index.dart' as actions;

Future appUpdateRequest(BuildContext context) async {
  // Add your function code here!
  /// Android
  if (Platform.isAndroid) {
    InAppUpdateManager manager = InAppUpdateManager();
    AppUpdateInfo? appUpdateInfo = await manager.checkForUpdate();
    if (appUpdateInfo == null) return; //Exception
    if (appUpdateInfo.updateAvailability ==
        UpdateAvailability.developerTriggeredUpdateInProgress) {
      ///If an in-app update is already running, resume the update.
      String? message =
          await manager.startAnUpdate(type: AppUpdateType.immediate);

      ///message return null when run update success
    } else if (appUpdateInfo.updateAvailability ==
        UpdateAvailability.updateAvailable) {
      ///Update available
      if (appUpdateInfo.immediateAllowed) {
        debugPrint('Start an immediate update');
        String? message =
            await manager.startAnUpdate(type: AppUpdateType.immediate);

        ///message return null when run update success
      } else if (appUpdateInfo.flexibleAllowed) {
        debugPrint('Start an flexible update');
        String? message =
            await manager.startAnUpdate(type: AppUpdateType.flexible);

        ///message return null when run update success
      } else {
        await actions.appUpdateRequest(
          context,
        );
        debugPrint(
            'Update available. Immediate & Flexible Update Flow not allow');
      }
    }
  }

  /// iOS
  if (Platform.isIOS) {
    PackageInfo _packageInfo = PackageInfo();

    _packageInfo = await PackageManager.getPackageInfo();

    VersionInfo? _versionInfo = await UpgradeVersion.getiOSStoreVersion(
        packageInfo: _packageInfo, regionCode: "US");
  }
}
