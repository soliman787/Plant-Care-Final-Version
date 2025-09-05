import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static final PermissionService _instance = PermissionService._internal();

  factory PermissionService() {
    return _instance;
  }

  PermissionService._internal();

  Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    
    switch (status) {
      case PermissionStatus.granted:
        return true;
      case PermissionStatus.denied:
        debugPrint('Location permission denied');
        return false;
      case PermissionStatus.permanentlyDenied:
        debugPrint('Location permission permanently denied');
        // You might want to show a dialog here to guide users to app settings
        return false;
      default:
        return false;
    }
  }

  Future<bool> isLocationPermissionGranted() async {
    return await Permission.location.isGranted;
  }

  Future<bool> openAppSettings() async {
    return await openAppSettings();
  }
} 