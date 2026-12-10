import 'package:local_auth/local_auth.dart';

class DeviceAuthService {
  DeviceAuthService({LocalAuthentication? localAuth})
    : _localAuth = localAuth ?? LocalAuthentication();

  final LocalAuthentication _localAuth;

  Future<bool> authenticateBeforeExport() async {
    final isSupported = await _localAuth.isDeviceSupported();

    if (!isSupported) {
      throw Exception('This device does not support device authentication.');
    }

    return _localAuth.authenticate(
      localizedReason: 'Authenticate to export feedback data',
      biometricOnly: false,
      persistAcrossBackgrounding: true,
    );
  }
}
