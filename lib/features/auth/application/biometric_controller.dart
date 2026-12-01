import 'package:foxbit/features/auth/data/biometric_service.dart';
import 'package:foxbit/features/settings/data/settings_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'biometric_controller.g.dart';

enum BiometricEnableResult { success, notEnrolled, unavailable }

@Riverpod(keepAlive: true)
BiometricService biometricService(Ref ref) => BiometricService();

@Riverpod(keepAlive: true)
class BiometricController extends _$BiometricController {
  final _repository = SettingsRepository();

  bool _userChanged = false;

  @override
  bool build() {
    final stored = _repository.readBiometricEnabled();
    if (stored != null) {
      return stored;
    }
    _load();
    return false;
  }

  Future<void> _load() async {
    final stored = await _repository.loadBiometricEnabled();
    if (_userChanged) return;
    state = stored;
  }

  Future<BiometricEnableResult> enable() async {
    final availability = await ref
        .read(biometricServiceProvider)
        .checkAvailability();

    switch (availability) {
      case .available:
        _userChanged = true;
        state = true;
        await _repository.saveBiometricEnabled(true);
        return .success;
      case .notEnrolled:
        return .notEnrolled;
      case .unavailable:
        return .unavailable;
    }
  }

  Future<void> disable() async {
    _userChanged = true;
    state = false;
    await _repository.saveBiometricEnabled(false);
  }
}
