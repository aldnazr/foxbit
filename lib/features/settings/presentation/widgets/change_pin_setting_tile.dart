import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/settings/presentation/widgets/settings_icon_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class const ChangePinSettingTile({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPin = ref.watch(authControllerProvider).value?.hasPin ?? false;
    if (!hasPin) return const SizedBox.shrink();

    return ListTile(
      minTileHeight: 70.0,
      leading: const SettingsIconBadge(icon: Icons.lock_reset_outlined),
      title: const Text('Atur Ulang PIN'),
      subtitle: const Text('Ubah PIN 6 digit aplikasi'),
      trailing: Icon(Icons.chevron_right, color: defaultTertiaryColor(context)),
      onTap: () => context.push('/settings/change-pin'),
    );
  }
}
