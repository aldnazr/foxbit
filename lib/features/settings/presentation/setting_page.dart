import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:foxbit/shared/widgets/segmented_control.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/application/biometric_controller.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/features/settings/application/theme_controller.dart';

Widget _iconBadge(BuildContext context, IconData icon) {
  return Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: defaultContainer(context),
      border: Border.all(color: Theme.of(context).colorScheme.outline),
    ),
    child: Icon(icon, size: 20),
  );
}

class SettingPage extends ConsumerWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;
    final currency = ref.watch(currencyControllerProvider);

    return Scaffold(
      appBar: DefaultAppbar(title: 'Pengaturan'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Card(
              clipBehavior: .antiAlias,
              child: Column(
                children: [
                  ListTile(
                    minTileHeight: 70.0,
                    onTap: () => _showThemeDialog(context, ref),
                    leading: _iconBadge(
                      context,
                      brightness == Brightness.light
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                    ),
                    title: const Text('Tema'),
                    subtitle: const Text('Pilih tema aplikasi'),
                    trailing: Icon(
                      Icons.chevron_right,
                      color: defaultTertiaryColor(context),
                    ),
                  ),
                  const Divider(height: 1, thickness: 0.7),
                  _currencyTile(context, ref, currency),
                  const Divider(height: 1, thickness: 0.7),
                  const _BiometricTile(),
                  const Divider(height: 1, thickness: 0.7),
                  ListTile(
                    minTileHeight: 70.0,
                    leading: _iconBadge(context, Icons.lock_outline),
                    title: const Text('Kunci aplikasi'),
                    subtitle: const Text('Minta PIN saat membuka aplikasi'),
                    onTap: () {
                      ref.read(authControllerProvider.notifier).lock();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _currencyTile(
    BuildContext context,
    WidgetRef ref,
    DisplayCurrency currency,
  ) {
    return ListTile(
      leading: _iconBadge(context, Icons.payments_outlined),
      title: const Text('Mata uang'),
      subtitle: const Text('Berlaku untuk semua nominal crypto.'),
      trailing: SegmentedControl<DisplayCurrency>(
        values: DisplayCurrency.values,
        labelOf: (currency) => currency.label,
        selected: currency,
        onChanged: (value) {
          ref.read(currencyControllerProvider.notifier).setCurrency(value);
        },
      ),
    );
  }

  void _showThemeDialog(BuildContext context, WidgetRef ref) {
    final currentMode = ref.read(themeControllerProvider);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pilih Tema'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioGroup(
                groupValue: currentMode,
                onChanged: (mode) {
                  if (mode != null) {
                    ref
                        .read(themeControllerProvider.notifier)
                        .setThemeMode(mode);
                  }
                  context.pop();
                },
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RadioListTile(title: Text('Light'), value: ThemeMode.light),
                    RadioListTile(title: Text('Dark'), value: ThemeMode.dark),
                    RadioListTile(
                      title: Text('System'),
                      value: ThemeMode.system,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BiometricTile extends ConsumerStatefulWidget {
  const _BiometricTile();

  @override
  ConsumerState<_BiometricTile> createState() => _BiometricTileState();
}

class _BiometricTileState extends ConsumerState<_BiometricTile> {
  bool _busy = false;

  Future<void> _toggle(bool value) async {
    if (_busy) return;

    final notifier = ref.read(biometricControllerProvider.notifier);
    setState(() => _busy = true);

    if (!value) {
      await notifier.disable();
      if (!mounted) return;
      setState(() => _busy = false);
      return;
    }

    final result = await notifier.enable();
    if (!mounted) return;
    setState(() => _busy = false);

    if (result == BiometricEnableResult.success) return;

    final message = switch (result) {
      BiometricEnableResult.notEnrolled => 'Daftarkan sidik jari atau wajah pada pengaturan perangkat terlebih dahulu.',
      BiometricEnableResult.unavailable =>
        'Perangkat ini tidak mendukung autentikasi biometrik.',
      BiometricEnableResult.success => '',
    };

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final enabled = ref.watch(biometricControllerProvider);

    return SwitchListTile(
      value: enabled,
      onChanged: _busy ? null : _toggle,
      secondary: _iconBadge(context, Icons.fingerprint),
      title: const Text('Biometric Authentication'),
      subtitle: const Text(
        'Use fingerprint or face recognition to unlock the application',
      ),
    );
  }
}
