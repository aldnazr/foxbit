import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/features/settings/presentation/widgets/settings_icon_badge.dart';
import 'package:foxbit/shared/widgets/segmented_control.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class const CurrencySettingTile({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(currencyControllerProvider);

    return ListTile(
      leading: const SettingsIconBadge(icon: Icons.payments_outlined),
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
}
