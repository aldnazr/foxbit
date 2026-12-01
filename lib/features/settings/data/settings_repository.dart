import 'package:foxbit/core/storage/hive_manager.dart';

class SettingsRepository {
  static const String _hideBalanceKey = 'hide_balance';
  static const String _biometricEnabledKey = 'biometric_enabled';

  bool? readHideBalance() {
    return HiveManager.readBool(HiveManager.settingsBox, _hideBalanceKey);
  }

  Future<bool> loadHideBalance() async {
    final stored = await HiveManager.read(
      HiveManager.settingsBox,
      _hideBalanceKey,
    );
    return stored is bool ? stored : false;
  }

  Future<void> saveHideBalance(bool value) {
    return HiveManager.write(HiveManager.settingsBox, _hideBalanceKey, value);
  }

  bool? readBiometricEnabled() {
    return HiveManager.readBool(HiveManager.settingsBox, _biometricEnabledKey);
  }

  Future<bool> loadBiometricEnabled() async {
    final stored = await HiveManager.read(
      HiveManager.settingsBox,
      _biometricEnabledKey,
    );
    return stored is bool ? stored : false;
  }

  Future<void> saveBiometricEnabled(bool value) {
    return HiveManager.write(
      HiveManager.settingsBox,
      _biometricEnabledKey,
      value,
    );
  }
}
