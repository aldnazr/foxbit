import 'package:material_ui/material_ui.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';

class AuthBrand extends StatelessWidget {
  const AuthBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return AppEntry(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: defaultContainer(context),
              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            child: Image.asset('assets/app_logo.png', fit: BoxFit.cover),
          ),
          const SizedBox(height: AppDesign.s16),
          Text(
            'Foxbit',
            style: TextStyle(
              fontFamily: 'SFPro',
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: defaultTitleColor(context),
            ),
          ),
        ],
      ),
    );
  }
}
