import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxbit/app/theme.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/presentation/login_page.dart';
import 'package:material_ui/material_ui.dart';

class _FakeAuthController extends AuthController {
  _FakeAuthController({required this.initial, this.storedPin});

  final AuthState initial;
  String? storedPin;

  bool get isAuthenticated => state.value?.isAuthenticated ?? false;

  @override
  Future<AuthState> build() async => initial;

  @override
  Future<bool> setPin(String pin) async {
    storedPin = pin;
    state = const AsyncData(AuthState.unlocked(hasPin: true));
    return true;
  }

  @override
  Future<PinCheckResult> verifyPin(String pin) async {
    if (storedPin != pin) return PinCheckResult.mismatch;
    state = const AsyncData(AuthState.unlocked(hasPin: true));
    return PinCheckResult.success;
  }
}

Future<void> _pumpLogin(WidgetTester tester, _FakeAuthController auth) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [authControllerProvider.overrideWith(() => auth)],
      child: MaterialApp(theme: AppTheme.lightTheme, home: const LoginPage()),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _enterPin(WidgetTester tester, String pin) async {
  for (var index = 0; index < pin.length; index++) {
    await tester.enterText(find.byType(TextField).at(index), pin[index]);
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('first launch creates and confirms a PIN', (tester) async {
    final auth = _FakeAuthController(
      initial: const AuthState.locked(hasPin: false),
    );

    await _pumpLogin(tester, auth);
    expect(find.text('Buat PIN'), findsOneWidget);

    await _enterPin(tester, '123456');
    expect(find.text('Konfirmasi PIN'), findsOneWidget);
    expect(auth.storedPin, isNull);

    await _enterPin(tester, '123456');
    expect(auth.storedPin, '123456');
    expect(auth.isAuthenticated, isTrue);
  });

  testWidgets('confirmation mismatch keeps PIN unsaved', (tester) async {
    final auth = _FakeAuthController(
      initial: const AuthState.locked(hasPin: false),
    );

    await _pumpLogin(tester, auth);
    await _enterPin(tester, '123456');
    await _enterPin(tester, '654321');

    expect(
      find.text('PIN tidak cocok. Masukkan ulang PIN yang sama.'),
      findsOneWidget,
    );
    expect(auth.storedPin, isNull);
  });

  testWidgets('existing user must enter the correct PIN', (tester) async {
    final auth = _FakeAuthController(
      initial: const AuthState.locked(hasPin: true),
      storedPin: '654321',
    );

    await _pumpLogin(tester, auth);
    expect(find.text('Masukkan PIN'), findsOneWidget);

    await _enterPin(tester, '000000');
    expect(find.text('PIN salah. Coba lagi.'), findsOneWidget);
    expect(auth.isAuthenticated, isFalse);

    await _enterPin(tester, '654321');
    expect(auth.isAuthenticated, isTrue);
  });

  testWidgets('PIN page fits a narrow phone width', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final auth = _FakeAuthController(
      initial: const AuthState.locked(hasPin: true),
      storedPin: '123456',
    );

    await _pumpLogin(tester, auth);
    expect(find.text('Masukkan PIN'), findsOneWidget);
  });

  testWidgets('backspace on an empty digit moves to the previous digit', (
    tester,
  ) async {
    final auth = _FakeAuthController(
      initial: const AuthState.locked(hasPin: false),
    );

    await _pumpLogin(tester, auth);
    await _enterPin(tester, '12');

    await tester.enterText(find.byType(TextField).at(2), '');
    await tester.pumpAndSettle();

    final firstField = tester.widget<TextField>(find.byType(TextField).at(0));
    final secondField = tester.widget<TextField>(find.byType(TextField).at(1));

    expect(firstField.controller?.text, '1');
    expect(secondField.controller?.text, ' ');
    expect(secondField.focusNode?.hasFocus, isTrue);
  });
}
