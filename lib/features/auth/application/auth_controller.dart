import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

const _pinStorageKey = 'app_pin';

enum PinCheckResult { success, mismatch, failure }

class AuthState {
  final bool isAuthenticated;
  final bool hasPin;

  const AuthState({required this.isAuthenticated, required this.hasPin});

  const AuthState.locked({required this.hasPin}) : isAuthenticated = false;

  const AuthState.unlocked({required this.hasPin}) : isAuthenticated = true;
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  final _storage = const FlutterSecureStorage();

  @override
  Future<AuthState> build() async {
    final pin = await _storage.read(key: _pinStorageKey);
    return AuthState.locked(hasPin: pin != null && pin.isNotEmpty);
  }

  Future<bool> setPin(String pin) async {
    try {
      await _storage.write(key: _pinStorageKey, value: pin);
      state = const AsyncData(AuthState.unlocked(hasPin: true));
      return true;
    } on Exception {
      return false;
    }
  }

  Future<PinCheckResult> verifyPin(String pin) async {
    try {
      final storedPin = await _storage.read(key: _pinStorageKey);
      if (storedPin == null || storedPin.isEmpty) {
        state = const AsyncData(AuthState.locked(hasPin: false));
        return PinCheckResult.failure;
      }
      if (storedPin != pin) {
        return PinCheckResult.mismatch;
      }
      state = const AsyncData(AuthState.unlocked(hasPin: true));
      return PinCheckResult.success;
    } on Exception {
      return PinCheckResult.failure;
    }
  }

  void unlockWithBiometrics() {
    final hasPin = state.value?.hasPin ?? true;
    state = AsyncData(AuthState.unlocked(hasPin: hasPin));
  }

  void lock() {
    final hasPin = state.value?.hasPin ?? true;
    state = AsyncData(AuthState.locked(hasPin: hasPin));
  }
}
