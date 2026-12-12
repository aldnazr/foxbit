import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/application/biometric_controller.dart';
import 'package:foxbit/features/settings/presentation/widgets/settings_icon_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class const BiometricSettingTile({super.key}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<BiometricSettingTile> createState() =>
      _BiometricSettingTileState();
}

class _BiometricSettingTileState extends ConsumerState<BiometricSettingTile> {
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
    final appLockEnabled =
        ref.watch(authControllerProvider).value?.appLockEnabled ?? true;
    final lockOff = !appLockEnabled;

    return SwitchListTile(
      value: enabled,
      onChanged: (_busy || lockOff) ? null : _toggle,
      secondary: const SettingsIconBadge(icon: Icons.fingerprint),
      title: const Text('Biometric Authentication'),
      subtitle: Text(
        lockOff
            ? 'Aktifkan kunci aplikasi terlebih dahulu'
            : 'Use fingerprint or face recognition to unlock the application',
      ),
    );
  }
}
