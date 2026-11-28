import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/features/settings/application/theme_controller.dart';

class SettingPage extends ConsumerWidget {
  const SettingPage({super.key});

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;
    final currency = ref.watch(currencyControllerProvider);

    return Scaffold(
      appBar: DefaultAppbar(title: 'Pengaturan'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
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
                  ListTile(
                    minTileHeight: 70.0,
                    leading: _iconBadge(context, Icons.logout),
                    title: const Text('Logout'),
                    subtitle: const Text('Keluar dari aplikasi'),
                    onTap: () {
                      ref.read(authControllerProvider.notifier).logout();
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
      trailing: _CurrencySegmentedControl(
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

class const _CurrencySegmentedControl({
  required final DisplayCurrency selected,
  required final ValueChanged<DisplayCurrency> onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: theme.colorScheme.outline.withAlpha(36),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final currency in DisplayCurrency.values)
            _CurrencySegmentButton(
              currency: currency,
              selected: currency == selected,
              onTap: () => onChanged(currency),
            ),
        ],
      ),
    );
  }
}

class const _CurrencySegmentButton({
  required final DisplayCurrency currency,
  required final bool selected,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final accent = appAccentColor(context);
    final radius = BorderRadius.circular(8);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 150);

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: currency.label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: .transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          splashColor: accent.withValues(alpha: 0.14),
          highlightColor: Colors.transparent,
          hoverColor: accent.withValues(alpha: 0.08),
          focusColor: accent.withValues(alpha: 0.16),
          child: SizedBox(
            height: 32,
            child: Center(
              child: AnimatedContainer(
                duration: duration,
                height: 30,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected
                      ? accent.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: radius,
                ),
                child: Text(
                  currency.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? .w700 : .w500,
                    color: selected
                        ? defaultTitleColor(context)
                        : defaultSecondaryColor(context),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
