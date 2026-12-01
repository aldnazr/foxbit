import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/application/biometric_controller.dart';
import 'package:foxbit/features/auth/presentation/splash_page.dart';
import 'package:foxbit/features/auth/presentation/widgets/auth_brand.dart';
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
      return _buildAuthError();
    }

    final auth = authAsync.value;
    if (auth == null) {
      return const SplashPage();
    }

    final biometricEnabled = ref.watch(biometricControllerProvider);
    final useBiometric =
        !auth.isAuthenticated && auth.hasPin && biometricEnabled && !_showPin;

    if (useBiometric) {
      _scheduleBiometric();
      return _buildBiometricPage();
    }

    return _buildPinPage(auth);
  }

  Widget _buildBiometricPage() {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDesign.s16,
                vertical: AppDesign.s32,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 64).clamp(
                    0.0,
                    double.infinity,
                  ),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 380),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const AuthBrand(),
                        const SizedBox(height: AppDesign.s32),
                        Icon(
                          Icons.fingerprint,
                          size: 56,
                          color: appAccentColor(context),
                        ),
                        const SizedBox(height: AppDesign.s16),
                        Semantics(
                          header: true,
                          child: Text(
                            'Buka dengan biometrik',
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
                          _biometricNotice ?? 'Gunakan sidik jari atau wajah Anda untuk membuka aplikasi.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppDesign.s24),
                        SizedBox(
                          height: 44,
                          child: Center(
                            child: _biometricBusy
                                ? Semantics(
                                    label: 'Memproses autentikasi biometrik',
                                    child: const SizedBox(
                                      width: 26,
                                      height: 26,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.4,
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPinPage(AuthState auth) {
    final isSetup = !auth.hasPin;
    final title = _isConfirming
        ? 'Konfirmasi PIN'
        : isSetup
        ? 'Buat PIN'
        : 'Masukkan PIN';
    final subtitle = _isConfirming
        ? 'Masukkan kembali 6 digit PIN yang baru saja dibuat.'
        : isSetup
        ? 'Buat PIN 6 digit untuk mengunci aplikasi ini.'
        : 'Masukkan PIN 6 digit untuk membuka aplikasi.';
    final status = _error ?? _biometricNotice;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDesign.s16,
                vertical: AppDesign.s32,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 64).clamp(
                    0.0,
                    double.infinity,
                  ),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 380),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const AuthBrand(),
                        const SizedBox(height: AppDesign.s32),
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
                              child: status == null
                                  ? const SizedBox.shrink()
                                  : Text(
                                      status,
                                      key: ValueKey(status),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'SFPro',
                                        fontSize: 13,
                                        color: _error != null
                                            ? negativeColor(context)
                                            : defaultSecondaryColor(context),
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
                                : _isConfirming
                                ? TextButton(
                                    onPressed: _restartSetup,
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
            );
          },
        ),
      ),
    );
  }

  Widget _buildAuthError() {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDesign.s16,
              vertical: AppDesign.s32,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AuthBrand(),
                  const SizedBox(height: AppDesign.s32),
                  Text(
                    'PIN tidak dapat dibaca',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'SFPro',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: defaultTitleColor(context),
                    ),
                  ),
                  const SizedBox(height: AppDesign.s8),
                  Text(
                    'Terjadi kesalahan saat membuka penyimpanan aman. Coba lagi.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppDesign.s24),
                  FilledButton(
                    onPressed: () => ref.invalidate(authControllerProvider),
                    child: const Text('Coba lagi'),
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
