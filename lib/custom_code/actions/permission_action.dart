// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

bool checkstatus = true;
Future<bool> permissionAction(BuildContext context, String? type) async {
  checkstatus = true;
  switch (type) {
    case 'location':
      await checkLocationPermissionEnabled(context);
      print('location $checkstatus');
      break;
    case 'photo':
      await checkPhotoPermissionEnabled(context);
      print('photo $checkstatus');
      break;
    case 'camera':
      await checkCameraPermissionEnabled(context);
      print('camera $checkstatus');
      break;
    // case 'contacts':
    //   await checkContactsPermissionEnabled(context);
    //   print('contacts $checkstatus');
    //   break;
    case 'notifications':
      await checkNotificationsPermissionEnabled(context);
      print('notifications $checkstatus');
      break;

    case 'backgroundLocation':
      await checkbackgroundLocationPermission(context);
      print('backgroundLocation $checkstatus');
      break;
    // case 'storage':
    //   await checkStoragePermissionEnabled(context);
    //   break;
    case 'all':
      await checkLocationPermissionEnabled(context);
      print('location $checkstatus');
      // await checkPhotoPermissionEnabled(context);
      // print('photo $checkstatus');
      // await checkCameraPermissionEnabled(context);
      // print('camera $checkstatus');
      // await checkContactsPermissionEnabled(context);
      // print('contacts $checkstatus');
      await checkNotificationsPermissionEnabled(context);
      print('notifications $checkstatus');
      // await checkStoragePermissionEnabled(context);
      // print('storage $checkstatus');
      break;
    default:
      break;
  }
  print('checkstatus: $checkstatus');
  return checkstatus;
}

checkbackgroundLocationPermission(context) async {
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.locationAlways.status;
    if (status.isDenied) {
      await Permission.locationAlways.request();
    } else if (status.isPermanentlyDenied) {
      await showToastMessage(
          context, 'Please enable always location permission', 'error', 5);
    }
  }
}

checkLocationPermissionEnabled(context) async {
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.location.status;
    print('location status: $status');
    if (status.isDenied) {
      await Permission.location.request();
      var newStatus = await Permission.location.status;
      if (newStatus.isDenied) {
        // show alert dialog
        showDialog(
            builder: (context) => AlertDialog(
                  title: Text('Permission Required'),
                  content: Text(
                      'This app needs access to your Location to function properly. Please enable access in the app settings.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel')),
                    TextButton(
                        onPressed: () => openAppSettings(),
                        child: Text('Open Settings')),
                  ],
                ),
            context: context);
      }
      var newStatus2 = await Permission.location.status;
      if (newStatus2.isDenied) {
        checkstatus = false;
      }
      print('location denied');
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      checkstatus = false;
      print('location permanently denied');
    }
  }
}

checkPhotoPermissionEnabled(context) async {
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.photos.status;
    if (status.isDenied) {
      await Permission.photos.request();
      var newStatus = await Permission.photos.status;
      if (newStatus.isDenied) {
        showDialog(
            builder: (context) => AlertDialog(
                  title: Text('Permission Required'),
                  content: Text(
                      'This app needs access to your photos to function properly. Please enable access in the app settings.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel')),
                    TextButton(
                        onPressed: () => openAppSettings(),
                        child: Text('Open Settings')),
                  ],
                ),
            context: context);
      }
      var newStatus2 = await Permission.photos.status;
      if (newStatus2.isDenied) {
        checkstatus = false;
      }
      print('photo denied');
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      checkstatus = false;
      print('photo permanently denied');
    }
  }
}

checkCameraPermissionEnabled(context) async {
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.camera.status;
    if (status.isDenied) {
      await Permission.camera.request();
      var newStatus = await Permission.camera.status;
      if (newStatus.isDenied) {
        showDialog(
            builder: (context) => AlertDialog(
                  title: Text('Permission Required'),
                  content: Text(
                      'This app needs access to your camera to function properly. Please enable access in the app settings.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel')),
                    TextButton(
                        onPressed: () => openAppSettings(),
                        child: Text('Open Settings')),
                  ],
                ),
            context: context);
      }
      var newStatus2 = await Permission.camera.status;
      if (newStatus2.isDenied) {
        checkstatus = false;
      }
      print('camera denied');
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      checkstatus = false;
      print('camera permanently denied');
    }
  }
}

checkContactsPermissionEnabled(context) async {
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.contacts.status;
    if (status.isDenied) {
      await Permission.contacts.request();
      var newStatus = await Permission.contacts.status;
      if (newStatus.isDenied) {
        showDialog(
            builder: (context) => AlertDialog(
                  title: Text('Permission Required'),
                  content: Text(
                      'This app needs access to your contacts to function properly. Please enable access in the app settings.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel')),
                    TextButton(
                        onPressed: () => openAppSettings(),
                        child: Text('Open Settings')),
                  ],
                ),
            context: context);
      }
      var newStatus2 = await Permission.contacts.status;
      if (newStatus2.isDenied) {
        checkstatus = false;
      }
      print('contacts denied');
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      print('contacts permanently denied');
      checkstatus = false;
    }
  }
}

checkNotificationsPermissionEnabled(context) async {
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.notification.status;
    if (status.isDenied) {
      await Permission.notification.request();
      var newStatus = await Permission.notification.status;
      if (newStatus.isDenied) {
        showDialog(
            builder: (context) => AlertDialog(
                  title: Text('Permission Required'),
                  content: Text(
                      'This app needs access to your notifications to function properly. Please enable access in the app settings.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel')),
                    TextButton(
                        onPressed: () => openAppSettings(),
                        child: Text('Open Settings')),
                  ],
                ),
            context: context);
      }
      var newStatus2 = await Permission.notification.status;
      if (newStatus2.isDenied) {
        checkstatus = false;
      }
      print('notifications denied');
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      print('notifications permanently denied');
      checkstatus = false;
    }
  }
}

checkStoragePermissionEnabled(context) async {
  if (Platform.isAndroid || Platform.isIOS) {
    var status = await Permission.storage.status;
    if (status.isDenied) {
      await Permission.storage.request();
      var newStatus = await Permission.storage.status;
      if (newStatus.isDenied) {
        showDialog(
            builder: (context) => AlertDialog(
                  title: Text('Permission Required'),
                  content: Text(
                      'This app needs access to your storage to function properly. Please enable access in the app settings.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel')),
                    TextButton(
                        onPressed: () => openAppSettings(),
                        child: Text('Open Settings')),
                  ],
                ),
            context: context);
      }
      var newStatus2 = await Permission.storage.status;
      if (newStatus2.isDenied) {
        checkstatus = false;
      }
      print('storage denied');
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      print('storage permanently denied');
      checkstatus = false;
    }
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
