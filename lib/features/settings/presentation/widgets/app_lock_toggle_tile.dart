import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/presentation/widgets/pin_input.dart';
import 'package:foxbit/features/settings/presentation/widgets/settings_icon_badge.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class const AppLockToggleTile({super.key}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<AppLockToggleTile> createState() => _AppLockToggleTileState();
}

class _AppLockToggleTileState extends ConsumerState<AppLockToggleTile> {
  bool _busy = false;

  Future<void> _handleToggle(bool value) async {
    if (_busy) return;

    final auth = ref.read(authControllerProvider).value;

    if (value) {
      if (!(auth?.hasPin ?? false)) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            const SnackBar(
              content: Text(
                'Buat PIN terlebih dahulu sebelum mengaktifkan kunci aplikasi.',
              ),
            ),
          );
        return;
      }
      setState(() => _busy = true);
      try {
        await ref.read(authControllerProvider.notifier).setAppLockEnabled(true);
      } finally {
        if (mounted) setState(() => _busy = false);
      }
      return;
    }

    setState(() => _busy = true);
    final verified = await showDialog<bool>(
      context: context,
      builder: (context) => const _VerifyPinDialog(),
    );
    if (!mounted) return;
    if (verified != true) {
      setState(() => _busy = false);
      return;
    }

    try {
      await ref.read(authControllerProvider.notifier).setAppLockEnabled(false);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLockEnabled =
        ref.watch(authControllerProvider).value?.appLockEnabled ?? true;

    return SwitchListTile(
      value: appLockEnabled,
      onChanged: _busy ? null : _handleToggle,
      secondary: const SettingsIconBadge(icon: Icons.lock_outline),
      title: const Text('Kunci aplikasi'),
      subtitle: const Text('Minta PIN saat membuka aplikasi'),
    );
  }
}

class const _VerifyPinDialog() extends ConsumerStatefulWidget {
  @override
  ConsumerState<_VerifyPinDialog> createState() => _VerifyPinDialogState();
}

class _VerifyPinDialogState extends ConsumerState<_VerifyPinDialog> {
  final _pinController = PinInputController();
  String? _error;
  bool _busy = false;

  Future<void> _handleCompleted(String pin) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });

    final result = await ref
        .read(authControllerProvider.notifier)
        .checkPin(pin);

    if (!mounted) return;

    if (result == PinCheckResult.success) {
      Navigator.of(context).pop(true);
      return;
    }

    setState(() {
      _busy = false;
      _error = switch (result) {
        PinCheckResult.mismatch => 'PIN salah. Coba lagi.',
        PinCheckResult.failure => 'PIN tidak dapat diverifikasi. Coba lagi.',
        PinCheckResult.success => null,
      };
    });
    _pinController.clear();
    _pinController.focusFirst();
  }

  void _handleChanged(String pin) {
    if (pin.isEmpty || _error == null) return;
    setState(() => _error = null);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nonaktifkan kunci aplikasi'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Masukkan PIN untuk menonaktifkan kunci aplikasi.'),
          const SizedBox(height: 16),
          // Fixed size: keep the dialog from shrinking to its minimum
          // width around the PIN fields.
          SizedBox(
            width: 280,
            height: 58,
            child: PinInput(
              controller: _pinController,
              enabled: !_busy,
              hasError: _error != null,
              onChanged: _handleChanged,
              onCompleted: _handleCompleted,
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: TextStyle(
                fontFamily: 'SFPro',
                fontSize: 13,
                color: negativeColor(context),
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: const Text('Batal'),
        ),
      ],
    );
  }
}
