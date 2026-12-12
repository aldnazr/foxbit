import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/presentation/widgets/pin_input.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

enum _ChangePinStep { verifyOld, enterNew, confirmNew }

class const ChangePinPage({super.key}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<ChangePinPage> createState() => _ChangePinPageState();
}

class _ChangePinPageState extends ConsumerState<ChangePinPage> {
  final _pinController = PinInputController();
  _ChangePinStep _step = _ChangePinStep.verifyOld;
  String? _firstNewPin;
  String? _error;
  bool _isBusy = false;

  Future<void> _handleCompleted(String pin) async {
    if (_isBusy) return;
    if (_error != null) {
      setState(() => _error = null);
    }

    switch (_step) {
      case _ChangePinStep.verifyOld:
        await _verifyOldPin(pin);
      case _ChangePinStep.enterNew:
        setState(() {
          _firstNewPin = pin;
          _step = _ChangePinStep.confirmNew;
        });
        _resetInput();
      case _ChangePinStep.confirmNew:
        await _confirmNewPin(pin);
    }
  }

  Future<void> _verifyOldPin(String pin) async {
    setState(() => _isBusy = true);
    final result = await ref
        .read(authControllerProvider.notifier)
        .checkPin(pin);

    if (!mounted) return;

    if (result == PinCheckResult.success) {
      setState(() {
        _isBusy = false;
        _step = _ChangePinStep.enterNew;
      });
      _resetInput();
      return;
    }

    setState(() {
      _isBusy = false;
      _error = switch (result) {
        PinCheckResult.mismatch => 'PIN salah. Coba lagi.',
        PinCheckResult.failure => 'PIN tidak dapat diverifikasi. Coba lagi.',
        PinCheckResult.success => null,
      };
    });
    _resetInput();
  }

  Future<void> _confirmNewPin(String pin) async {
    if (pin != _firstNewPin) {
      setState(() {
        _step = _ChangePinStep.enterNew;
        _firstNewPin = null;
        _error = 'PIN tidak cocok. Masukkan ulang PIN yang sama.';
      });
      _resetInput();
      return;
    }

    setState(() => _isBusy = true);
    final saved = await ref.read(authControllerProvider.notifier).setPin(pin);

    if (!mounted) return;

    if (!saved) {
      setState(() {
        _isBusy = false;
        _error = 'PIN gagal disimpan. Coba lagi.';
      });
      _resetInput();
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(const SnackBar(content: Text('PIN berhasil diubah.')));
    context.pop();
  }

  void _handlePinChanged(String pin) {
    if (pin.isEmpty || _error == null) return;
    setState(() => _error = null);
  }

  void _restart() {
    if (_isBusy) return;
    setState(() {
      _step = _ChangePinStep.enterNew;
      _firstNewPin = null;
      _error = null;
    });
    _resetInput();
  }

  void _resetInput() {
    _pinController.clear();
    _pinController.focusFirst();
  }

  @override
  Widget build(BuildContext context) {
    final (title, subtitle) = switch (_step) {
      _ChangePinStep.verifyOld => (
        'PIN Lama',
        'Masukkan PIN 6 digit yang berlaku saat ini.',
      ),
      _ChangePinStep.enterNew => (
        'PIN Baru',
        'Buat PIN baru 6 digit untuk aplikasi ini.',
      ),
      _ChangePinStep.confirmNew => (
        'Konfirmasi PIN Baru',
        'Masukkan kembali PIN baru yang sama.',
      ),
    };

    return Scaffold(
      appBar: const DefaultAppbar(title: 'Atur Ulang PIN'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDesign.s16,
            vertical: AppDesign.s32,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'SFPro',
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                        color: defaultTitleColor(context),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDesign.s8),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppDesign.s24),
                  PinInput(
                    controller: _pinController,
                    enabled: !_isBusy,
                    hasError: _error != null,
                    onChanged: _handlePinChanged,
                    onCompleted: _handleCompleted,
                  ),
                  const SizedBox(height: AppDesign.s12),
                  SizedBox(
                    height: 40,
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: AppDesign.fast,
                        child: _error == null
                            ? const SizedBox.shrink()
                            : Text(
                                _error!,
                                key: ValueKey(_error),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'SFPro',
                                  fontSize: 13,
                                  color: negativeColor(context),
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 44,
                    child: Center(
                      child: _isBusy
                          ? Semantics(
                              label: 'Memproses PIN',
                              child: const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                ),
                              ),
                            )
                          : _step == _ChangePinStep.confirmNew
                          ? TextButton(
                              onPressed: _restart,
                              child: const Text('Ulangi dari awal'),
                            )
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
