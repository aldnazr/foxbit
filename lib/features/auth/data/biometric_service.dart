import 'package:local_auth/local_auth.dart';

enum BiometricAvailability { available, notEnrolled, unavailable }

enum BiometricStatus { success, failed, unavailable }

class BiometricResult {
  const BiometricResult(this.status);

  final BiometricStatus status;

  bool get isSuccess => status == BiometricStatus.success;

  bool get isFailure => status == BiometricStatus.failed;

  bool get isUnavailable => status == BiometricStatus.unavailable;
}

class BiometricService {
  BiometricService({LocalAuthentication? authentication})
    : _authentication = authentication ?? LocalAuthentication();

  final LocalAuthentication _authentication;

  Future<BiometricAvailability> checkAvailability() async {
    try {
      final canCheck = await _authentication.canCheckBiometrics;
      if (!canCheck) {
        return BiometricAvailability.unavailable;
      }

      final enrolled = await _authentication.getAvailableBiometrics();
      if (enrolled.isEmpty) {
        return BiometricAvailability.notEnrolled;
      }

      return BiometricAvailability.available;
    } on LocalAuthException catch (error) {
      return switch (error.code) {
        LocalAuthExceptionCode.noBiometricsEnrolled =>
          BiometricAvailability.notEnrolled,
        _ => BiometricAvailability.unavailable,
      };
    } on Exception {
      return BiometricAvailability.unavailable;
    }
  }

  Future<BiometricResult> authenticate({required String reason}) async {
    try {
      final authenticated = await _authentication.authenticate(
        localizedReason: reason,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
      return BiometricResult(
        authenticated ? BiometricStatus.success : BiometricStatus.failed,
      );
    } on LocalAuthException catch (error) {
      return switch (error.code) {
        LocalAuthExceptionCode.userCanceled ||
        LocalAuthExceptionCode.timeout ||
        LocalAuthExceptionCode.systemCanceled => const BiometricResult(
          BiometricStatus.failed,
        ),
        _ => const BiometricResult(BiometricStatus.unavailable),
      };
    } on Exception {
      return const BiometricResult(BiometricStatus.unavailable);
    }
  }
}
