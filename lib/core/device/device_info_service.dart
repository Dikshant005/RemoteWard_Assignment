import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoService {
  final DeviceInfoPlugin _deviceInfoPlugin;

  DeviceInfoService({DeviceInfoPlugin? deviceInfoPlugin})
    : _deviceInfoPlugin = deviceInfoPlugin ?? DeviceInfoPlugin();

  Future<String> getDeviceInfo() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfoPlugin.androidInfo;

      return [
        'Platform: Android',
        'Manufacturer: ${info.manufacturer}',
        'Brand: ${info.brand}',
        'Model: ${info.model}',
        'Device: ${info.device}',
        'Android Version: ${info.version.release}',
        'SDK Version: ${info.version.sdkInt}',
      ].join('\n');
    }

    if (Platform.isIOS) {
      final info = await _deviceInfoPlugin.iosInfo;

      return [
        'Platform: iOS',
        'Device Name: ${info.name}',
        'Model: ${info.model}',
        'System Name: ${info.systemName}',
        'System Version: ${info.systemVersion}',
      ].join('\n');
    }

    return 'Platform: ${Platform.operatingSystem}';
  }
}
