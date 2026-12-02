import 'package:foxbit/core/utils/util.dart';
import 'package:material_ui/material_ui.dart';

class const SettingsIconBadge({super.key, required final IconData icon})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: defaultContainer(context),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Icon(icon, size: 20),
    );
  }
}
