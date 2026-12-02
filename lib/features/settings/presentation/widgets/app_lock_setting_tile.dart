import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/settings/presentation/widgets/settings_icon_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class const AppLockSettingTile({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      minTileHeight: 70.0,
      leading: const SettingsIconBadge(icon: Icons.lock_outline),
      title: const Text('Kunci aplikasi'),
      subtitle: const Text('Minta PIN saat membuka aplikasi'),
      onTap: () {
        ref.read(authControllerProvider.notifier).lock();
      },
    );
  }
}
