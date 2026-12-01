import 'package:material_ui/material_ui.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';

class AuthBiometricPanel extends StatelessWidget {
  final bool busy;
  final String? notice;

  const AuthBiometricPanel({super.key, required this.busy, this.notice});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.fingerprint, size: 56, color: appAccentColor(context)),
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
          notice ??
              'Gunakan sidik jari atau wajah Anda untuk membuka aplikasi.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppDesign.s24),
        SizedBox(
          height: 44,
          child: Center(
            child: busy
                ? Semantics(
                    label: 'Memproses autentikasi biometrik',
                    child: const SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(strokeWidth: 2.4),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}
