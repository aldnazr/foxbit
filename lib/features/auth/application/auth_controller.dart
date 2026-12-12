import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:foxbit/features/settings/data/settings_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

const _pinStorageKey = 'app_pin';

enum PinCheckResult { success, mismatch, failure }

class AuthState {
  final bool isAuthenticated;
  final bool hasPin;
  final bool appLockEnabled;

  const AuthState({
    required this.isAuthenticated,
    required this.hasPin,
    this.appLockEnabled = true,
  });

  const AuthState.locked({required this.hasPin, this.appLockEnabled = true})
    : isAuthenticated = false;

  const AuthState.unlocked({required this.hasPin, this.appLockEnabled = true})
    : isAuthenticated = true;
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  final _storage = const FlutterSecureStorage();
  final _repository = SettingsRepository();

  @override
  Future<AuthState> build() async {
    final pin = await _storage.read(key: _pinStorageKey);
    final appLockEnabled = await _repository.loadAppLockEnabled();
    final hasPin = pin != null && pin.isNotEmpty;

    if (!hasPin) {
      return AuthState.locked(hasPin: false, appLockEnabled: appLockEnabled);
    }
    if (!appLockEnabled) {
      return const AuthState.unlocked(hasPin: true, appLockEnabled: false);
    }
    return const AuthState.locked(hasPin: true, appLockEnabled: true);
  }

  Future<bool> setPin(String pin) async {
    try {
      final current = state.value;
      final isFirstSetup = !(current?.hasPin ?? false);
      final appLockEnabled = isFirstSetup
          ? true
          : (current?.appLockEnabled ?? true);

      await _storage.write(key: _pinStorageKey, value: pin);
      if (isFirstSetup) {
        await _repository.saveAppLockEnabled(true);
      }
      state = AsyncData(
        AuthState.unlocked(hasPin: true, appLockEnabled: appLockEnabled),
      );
      return true;
    } on Exception {
      return false;
    }
  }

  Future<PinCheckResult> checkPin(String pin) async {
    try {
      final storedPin = await _storage.read(key: _pinStorageKey);
      if (storedPin == null || storedPin.isEmpty) {
        return PinCheckResult.failure;
      }
      return storedPin == pin
          ? PinCheckResult.success
          : PinCheckResult.mismatch;
    } on Exception {
      return PinCheckResult.failure;
    }
  }

  Future<PinCheckResult> verifyPin(String pin) async {
    final result = await checkPin(pin);
    switch (result) {
      case PinCheckResult.success:
        final appLockEnabled = state.value?.appLockEnabled ?? true;
        state = AsyncData(
          AuthState.unlocked(hasPin: true, appLockEnabled: appLockEnabled),
        );
      case PinCheckResult.mismatch:
        break;
      case PinCheckResult.failure:
        try {
          final storedPin = await _storage.read(key: _pinStorageKey);
          if (storedPin == null || storedPin.isEmpty) {
            final appLockEnabled = state.value?.appLockEnabled ?? true;
            state = AsyncData(
              AuthState.locked(hasPin: false, appLockEnabled: appLockEnabled),
            );
          }
        } on Exception {
          break;
        }
    }
    return result;
  }

  Future<void> setAppLockEnabled(bool enabled) async {
    await _repository.saveAppLockEnabled(enabled);
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.isAuthenticated
          ? AuthState.unlocked(hasPin: current.hasPin, appLockEnabled: enabled)
          : AuthState.locked(hasPin: current.hasPin, appLockEnabled: enabled),
    );
  }

  void unlockWithBiometrics() {
    final current = state.value;
    state = AsyncData(
      AuthState.unlocked(
        hasPin: current?.hasPin ?? true,
        appLockEnabled: current?.appLockEnabled ?? true,
      ),
    );
  }
}
