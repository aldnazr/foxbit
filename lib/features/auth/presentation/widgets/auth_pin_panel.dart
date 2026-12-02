import 'package:material_ui/material_ui.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/auth/application/auth_controller.dart';
import 'package:foxbit/features/auth/presentation/widgets/pin_input.dart';

class AuthPinPanel extends StatelessWidget {
  final AuthState auth;
  final bool confirming;
  final bool busy;
  final bool isError;
  final String? status;
  final PinInputController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onCompleted;
  final VoidCallback onRestart;

  const AuthPinPanel({
    super.key,
    required this.auth,
    required this.confirming,
    required this.busy,
    required this.isError,
    required this.controller,
    required this.onChanged,
    required this.onCompleted,
    required this.onRestart,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    final isSetup = !auth.hasPin;
    final title = confirming
        ? 'Konfirmasi PIN'
        : isSetup
        ? 'Buat PIN'
        : 'Masukkan PIN';
    final subtitle = confirming
        ? 'Masukkan kembali 6 digit PIN yang baru saja dibuat.'
        : isSetup
        ? 'Buat PIN 6 digit untuk mengunci aplikasi ini.'
        : 'Masukkan PIN 6 digit untuk membuka aplikasi.';

    return Column(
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
          controller: controller,
          enabled: !busy,
          hasError: isError,
          onChanged: onChanged,
          onCompleted: onCompleted,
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
                      status!,
                      key: ValueKey(status),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'SFPro',
                        fontSize: 13,
                        color: isError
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
            child: busy
                ? Semantics(
                    label: 'Memproses PIN',
                    child: const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.2),
                    ),
                  )
                : confirming
                ? TextButton(
                    onPressed: onRestart,
                    child: const Text('Ulangi dari awal'),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
