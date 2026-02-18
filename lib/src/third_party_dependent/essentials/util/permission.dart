import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_messaging/firebase_messaging.dart' show AuthorizationStatus;

// Todo: 이 정도로도 문제는 없어서 일단 아래 코드 사용 나중에 시간 되면 다듬기
final _deviceInfo = DeviceInfoPlugin();

Future<int> _androidSdk() async {
  if (Platform.isAndroid) {
    final androidInfo = await _deviceInfo.androidInfo;
    return androidInfo.version.sdkInt;
  }
  return 0;
}

// 🎯 공통 또는 플랫폼 구분 없이 바로 반환 가능한 것들 (Future 제거됨)
Permission cameraPermission() => Permission.camera;

Permission contactsPermission() => Permission.contacts;

Permission remindersPermission() => Permission.reminders;

Permission sensorsPermission() => Permission.sensors;

Permission smsPermission() => Permission.sms;

Permission speechPermission() => Permission.speech;

Permission ignoreBatteryOptimizationsPermission() =>
    Permission.ignoreBatteryOptimizations;

Permission notificationPermission() => Permission.notification;

Permission accessMediaLocationPermission() => Permission.accessMediaLocation;

Permission activityRecognitionPermission() => Permission.activityRecognition;

Permission bluetoothPermission() => Permission.bluetooth;

Permission manageExternalStoragePermission() =>
    Permission.manageExternalStorage;

Permission systemAlertWindowPermission() => Permission.systemAlertWindow;

Permission requestInstallPackagesPermission() =>
    Permission.requestInstallPackages;

Permission appTrackingTransparencyPermission() =>
    Permission.appTrackingTransparency;

Permission criticalAlertsPermission() => Permission.criticalAlerts;

Permission accessNotificationPolicyPermission() =>
    Permission.accessNotificationPolicy;

Permission bluetoothScanPermission() => Permission.bluetoothScan;

Permission bluetoothAdvertisePermission() => Permission.bluetoothAdvertise;

Permission bluetoothConnectPermission() => Permission.bluetoothConnect;

Permission nearbyWifiDevicesPermission() => Permission.nearbyWifiDevices;

Permission videosPermission() => Permission.videos;

Permission audioPermission() => Permission.audio;

Permission scheduleExactAlarmPermission() => Permission.scheduleExactAlarm;

Permission sensorsAlwaysPermission() => Permission.sensorsAlways;

Permission calendarWriteOnlyPermission() => Permission.calendarWriteOnly;

Permission calendarFullAccessPermission() => Permission.calendarFullAccess;

Permission assistantPermission() => Permission.assistant;

Permission backgroundRefreshPermission() => Permission.backgroundRefresh;

Permission locationPermission() => Permission.location;

Permission locationWhenInUsePermission() => Permission.locationWhenInUse;

Permission locationAlwaysPermission() => Permission.locationAlways;

Permission mediaLibraryPermission() => Permission.mediaLibrary;

Permission photosAddOnlyPermission() => Permission.photosAddOnly;

Permission phonePermission() => Permission.phone;

/// deprecated calendar → 안내 후 fullAccess 권장
@Deprecated(
  'Use calendarWriteOnlyPermission or calendarFullAccessPermission instead',
)
Permission calendarPermission() => Permission.calendar;

/// fallback 전용: 잘못된 상태 처리 시
Permission unknownPermission() => Permission.unknown;

// 🎯 OS/버전 분기가 필요한 것들 → 그대로 비동기
Future<Permission> galleryPermission() async {
  final sdk = await _androidSdk();
  return (Platform.isAndroid && sdk < 33)
      ? Permission.storage
      : Permission.photos;
}

Future<Permission> storagePermission() async {
  final sdk = await _androidSdk();
  return (Platform.isAndroid && sdk >= 33)
      ? Permission.photos
      : Permission.storage;
}


extension AuthorizationStatusToPermissionStatus on AuthorizationStatus {
  PermissionStatus get toPermissionStatus {
    switch (this) {
      case AuthorizationStatus.authorized:
        return PermissionStatus.granted;
      case AuthorizationStatus.denied:
        return PermissionStatus.denied;
      case AuthorizationStatus.notDetermined:
        return PermissionStatus.denied;
      case AuthorizationStatus.provisional:
        return PermissionStatus.provisional;
    }
  }
}
