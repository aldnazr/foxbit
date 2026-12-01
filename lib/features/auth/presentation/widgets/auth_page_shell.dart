import 'package:material_ui/material_ui.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/features/auth/presentation/widgets/auth_brand.dart';

class AuthPageShell extends StatelessWidget {
  final Widget child;

  const AuthPageShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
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
                        child,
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
}
