import 'package:foxbit/features/settings/presentation/widgets/app_lock_toggle_tile.dart';
import 'package:foxbit/features/settings/presentation/widgets/biometric_setting_tile.dart';
import 'package:foxbit/features/settings/presentation/widgets/change_pin_setting_tile.dart';
import 'package:foxbit/features/settings/presentation/widgets/currency_setting_tile.dart';
import 'package:foxbit/features/settings/presentation/widgets/theme_setting_tile.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:material_ui/material_ui.dart';

class const SettingPage({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppbar(title: 'Pengaturan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: const [
                  ThemeSettingTile(),
                  Divider(height: 1, thickness: 0.7),
                  CurrencySettingTile(),
                  Divider(height: 1, thickness: 0.7),
                  AppLockToggleTile(),
                  Divider(height: 1, thickness: 0.7),
                  BiometricSettingTile(),
                  Divider(height: 1, thickness: 0.7),
                  ChangePinSettingTile(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
