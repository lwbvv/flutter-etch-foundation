import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../pure/essential/index.dart';

final class DeviceInfo {
  DeviceInfo({required this.deviceModel, required this.osVersion});

  final String deviceModel;
  final String osVersion;
}

class AppInfo {
  AppInfo({
    required PackageInfo packageInfo,
    required String appstoreId,
    required DeviceInfoPlugin deviceInfoPlugin,
  }) : _packageInfo = packageInfo,
       _appstoreId = appstoreId,
       _deviceInfoPlugin = deviceInfoPlugin;

  final PackageInfo _packageInfo;
  final String _appstoreId;
  final DeviceInfoPlugin _deviceInfoPlugin;

  String get appVersion => _packageInfo.version;

  String get appName => _packageInfo.appName;

  Future<DeviceInfo> get deviceInfo async {
    if (_deviceInfo != null) {
      return _deviceInfo!;
    }

    if (Platform.isAndroid) {
      final AndroidDeviceInfo androidInfo = await _deviceInfoPlugin.androidInfo;
      return DeviceInfo(
        deviceModel: androidInfo.model,
        osVersion: androidInfo.version.release,
      );
    } else if (Platform.isIOS) {
      final IosDeviceInfo iosInfo = await _deviceInfoPlugin.iosInfo;
      return DeviceInfo(
        deviceModel: iosInfo.model,
        osVersion: iosInfo.systemVersion,
      );
    }

    return DeviceInfo(deviceModel: 'unknown', osVersion: 'unknown');
  }

  DeviceInfo? _deviceInfo;

  bool checkForceUpdate(String minVersion) {
    final currentVersion = appVersion;
    Logger.d('currentVersion: $currentVersion, minVersion: $minVersion');
    return _versionCompare(currentVersion, minVersion) < 0;
  }

  /// Android Play Store, iOS App Store로 이동
  Future<void> openStorePage() async {
    final packageName = _packageInfo.packageName; // Android: com.your.app

    Uri uri;
    if (Platform.isAndroid) {
      // Play Store
      uri = Uri.parse('market://details?id=$packageName');
      // 만약 기기에서 market:// 이 동작하지 않는다면 웹 fallback:
      if (!await canLaunchUrl(uri)) {
        uri = Uri.parse(
          'https://play.google.com/store/apps/details?id=$packageName',
        );
      }
    } else if (Platform.isIOS) {
      // App Store
      uri = Uri.parse('itms-apps://itunes.apple.com/app/id$_appstoreId');
      // App Store 앱이 없거나 스킴을 지원하지 않으면 웹 fallback:
      if (!await canLaunchUrl(uri)) {
        uri = Uri.parse('https://apps.apple.com/app/id$_appstoreId');
      }
    } else {
      // 기타 플랫폼은 웹 링크로만 띄움
      uri = Uri.parse(
        'https://play.google.com/store/apps/details?id=$packageName',
      );
    }

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  int _versionCompare(String v1, String v2) {
    List<int> v1Parts = v1.split('.').map(int.parse).toList();
    List<int> v2Parts = v2.split('.').map(int.parse).toList();
    final maxLength =
        v1Parts.length > v2Parts.length ? v1Parts.length : v2Parts.length;

    for (int i = 0; i < maxLength; i++) {
      final p1 = i < v1Parts.length ? v1Parts[i] : 0;
      final p2 = i < v2Parts.length ? v2Parts[i] : 0;
      if (p1 < p2) return -1;
      if (p1 > p2) return 1;
    }
    return 0;
  }
}
