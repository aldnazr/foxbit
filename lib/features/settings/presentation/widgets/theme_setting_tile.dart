import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/settings/application/theme_controller.dart';
import 'package:foxbit/features/settings/presentation/widgets/settings_icon_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class const ThemeSettingTile({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;

    return ListTile(
      minTileHeight: 70.0,
      onTap: () => _showThemeDialog(context, ref),
      leading: SettingsIconBadge(
        icon: brightness == Brightness.light
            ? Icons.light_mode_outlined
            : Icons.dark_mode_outlined,
      ),
      title: const Text('Tema'),
      subtitle: const Text('Pilih tema aplikasi'),
      trailing: Icon(Icons.chevron_right, color: defaultTertiaryColor(context)),
    );
  }

  void _showThemeDialog(BuildContext context, WidgetRef ref) {
    final currentMode = ref.read(themeControllerProvider);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pilih Tema'),
          content: RadioGroup(
            groupValue: currentMode,
            onChanged: (mode) {
              if (mode != null) {
                ref.read(themeControllerProvider.notifier).setThemeMode(mode);
              }
              context.pop();
            },
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile(title: Text('Light'), value: ThemeMode.light),
                RadioListTile(title: Text('Dark'), value: ThemeMode.dark),
                RadioListTile(title: Text('System'), value: ThemeMode.system),
              ],
            ),
          ),
        );
      },
    );
  }
}
