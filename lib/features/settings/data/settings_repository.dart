import 'package:foxbit/core/storage/hive_manager.dart';

class SettingsRepository {
  static const String _hideBalanceKey = 'hide_balance';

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
}
