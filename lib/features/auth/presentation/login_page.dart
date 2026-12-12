import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/application/biometric_controller.dart';
import 'package:foxbit/features/auth/presentation/splash_page.dart';
import 'package:foxbit/features/auth/presentation/widgets/auth_biometric_panel.dart';
import 'package:foxbit/features/auth/presentation/widgets/auth_page_shell.dart';
import 'package:foxbit/features/auth/presentation/widgets/auth_pin_panel.dart';
import 'package:foxbit/features/auth/presentation/widgets/auth_storage_error_panel.dart';
import 'package:foxbit/features/auth/presentation/widgets/pin_input.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  static const _maxBiometricAttempts = 3;

  final _pinController = PinInputController();
  String? _firstPin;
  String? _error;
  bool _isBusy = false;

  bool _biometricStarted = false;
  bool _biometricBusy = false;
  bool _showPin = false;
  int _biometricFailures = 0;
  String? _biometricNotice;

  bool get _isConfirming => _firstPin != null;

  Future<void> _handleCompleted(String pin) async {
    if (_isBusy) return;
    final auth = ref.read(authControllerProvider).value;
    if (auth == null) return;

    if (_error != null) {
      setState(() => _error = null);
    }

    if (!auth.hasPin) {
      if (_firstPin == null) {
        setState(() => _firstPin = pin);
        _resetInput();
        return;
      }
      if (pin != _firstPin) {
        setState(() {
          _error = 'PIN tidak cocok. Masukkan ulang PIN yang sama.';
        });
        _resetInput();
        return;
      }
      await _savePin(pin);
      return;
    }

    await _verifyPin(pin);
  }

  Future<void> _savePin(String pin) async {
    setState(() => _isBusy = true);
    final saved = await ref.read(authControllerProvider.notifier).setPin(pin);

    if (!mounted) return;

    setState(() {
      _isBusy = false;
      if (!saved) {
        _error = 'PIN gagal disimpan. Coba lagi.';
      }
    });
    if (!saved) {
      _resetInput();
    }
  }

  Future<void> _verifyPin(String pin) async {
    setState(() => _isBusy = true);
    final result = await ref
        .read(authControllerProvider.notifier)
        .verifyPin(pin);

    if (!mounted) return;

    setState(() {
      _isBusy = false;
      _error = switch (result) {
        PinCheckResult.mismatch => 'PIN salah. Coba lagi.',
        PinCheckResult.failure => 'PIN tidak dapat diverifikasi. Coba lagi.',
        PinCheckResult.success => null,
      };
    });
    if (result != PinCheckResult.success) {
      _resetInput();
    }
  }

  void _handlePinChanged(String pin) {
    if (pin.isEmpty || (_error == null && _biometricNotice == null)) {
      return;
    }
    setState(() {
      _error = null;
      _biometricNotice = null;
    });
  }

  void _restartSetup() {
    setState(() {
      _firstPin = null;
      _error = null;
    });
    _resetInput();
  }

  void _resetInput() {
    _pinController.clear();
    _pinController.focusFirst();
  }

  void _scheduleBiometric() {
    if (_biometricStarted) return;
    _biometricStarted = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _runBiometric();
    });
  }

  Future<void> _runBiometric() async {
    final service = ref.read(biometricServiceProvider);

    while (mounted && _biometricFailures < _maxBiometricAttempts) {
      setState(() {
        _biometricBusy = true;
        _biometricNotice = _biometricFailures == 0
            ? 'Gunakan sidik jari atau wajah Anda untuk membuka aplikasi.'
            : 'Autentikasi gagal. Silakan coba lagi.';
      });

      final result = await service.authenticate(
        reason: 'Autentikasi untuk membuka Foxbit',
      );

      if (!mounted) return;

      if (result.isSuccess) {
        _biometricFailures = 0;
        setState(() {
          _biometricBusy = false;
          _biometricNotice = null;
        });
        ref.read(authControllerProvider.notifier).unlockWithBiometrics();
        return;
      }

      if (result.isUnavailable) {
        setState(() {
          _biometricBusy = false;
          _showPin = true;
          _biometricNotice =
              'Biometrik tidak tersedia. Silakan masukkan PIN Anda.';
        });
        return;
      }

      _biometricFailures++;

      if (_biometricFailures >= _maxBiometricAttempts) {
        setState(() {
          _biometricBusy = false;
          _showPin = true;
          _biometricNotice = '3 percobaan gagal. Silakan masukkan PIN Anda.';
        });
        return;
      }

      setState(() {
        _biometricBusy = false;
        _biometricNotice = 'Autentikasi gagal. Silakan coba lagi.';
      });

      await Future<void>.delayed(const Duration(milliseconds: 600));
    }
  }

  @override
  Widget build(BuildContext context) {
    final authAsync = ref.watch(authControllerProvider);

    if (authAsync.hasError) {
      return AuthPageShell(
        child: AuthStorageErrorPanel(
          onRetry: () => ref.invalidate(authControllerProvider),
        ),
      );
    }

    final auth = authAsync.value;
    if (auth == null) {
      return const SplashPage();
    }

    final biometricEnabled = ref.watch(biometricControllerProvider);
    final useBiometric =
        !auth.isAuthenticated &&
        auth.hasPin &&
        auth.appLockEnabled &&
        biometricEnabled &&
        !_showPin;

    if (useBiometric) {
      _scheduleBiometric();
      return AuthPageShell(
        child: AuthBiometricPanel(
          busy: _biometricBusy,
          notice: _biometricNotice,
        ),
      );
    }

    return AuthPageShell(
      child: AuthPinPanel(
        auth: auth,
        confirming: _isConfirming,
        busy: _isBusy,
        isError: _error != null,
        status: _error ?? _biometricNotice,
        controller: _pinController,
        onChanged: _handlePinChanged,
        onCompleted: _handleCompleted,
        onRestart: _restartSetup,
      ),
    );
  }
}
