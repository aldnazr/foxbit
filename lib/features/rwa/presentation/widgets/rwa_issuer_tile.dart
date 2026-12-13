import 'package:foxbit/shared/widgets/press_dim.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

class const RwaIssuerTile({super.key, required final RwaIssuerSummary issuer})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PressDim(
      key: ValueKey(issuer.id),
      onTap: () =>
          context.push('/rwa/issuers/${Uri.encodeComponent(issuer.id)}'),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        leading: RwaAvatar(label: issuer.name),
        title: Text(
          issuer.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: defaultSecondaryColor(context),
        ),
      ),
    );
  }
}
