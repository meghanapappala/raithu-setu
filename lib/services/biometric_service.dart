import 'package:local_auth/local_auth.dart';

class BiometricService {
  static final LocalAuthentication _auth = LocalAuthentication();

  static Future<bool> authenticate() async {
    try {
      // 1️⃣ Check device support
      final bool isSupported = await _auth.isDeviceSupported();
      if (!isSupported) return false;

      // 2️⃣ Check enrolled biometrics
      final List<BiometricType> available =
      await _auth.getAvailableBiometrics();

      if (available.isEmpty) return false;

      // 3️⃣ Authenticate
      return await _auth.authenticate(
        localizedReason: 'Please authenticate using fingerprint',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
          useErrorDialogs: true,
        ),
      );
    } catch (e) {
      print("Biometric error: $e");
      return false;
    }
  }
}
