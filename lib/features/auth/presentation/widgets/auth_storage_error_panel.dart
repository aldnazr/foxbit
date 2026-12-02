import 'package:material_ui/material_ui.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';

class AuthStorageErrorPanel extends StatelessWidget {
  final VoidCallback onRetry;

  const AuthStorageErrorPanel({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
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
        FilledButton(onPressed: onRetry, child: const Text('Coba lagi')),
      ],
    );
  }
}
