import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

class RwaSummaryTile extends StatelessWidget {
  final RwaSummary item;

  const RwaSummaryTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey(item.id),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      onTap: () => context.push('/rwa/${Uri.encodeComponent(item.id)}'),
      leading: RwaAvatar(label: item.name),
      title: Text(
        item.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      subtitle: Row(
        children: [
          Flexible(
            child: Text(
              item.symbol.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(fontSize: 12, letterSpacing: 0.5),
            ),
          ),
          const SizedBox(width: 6),
          RwaTypeTag(type: item.assetType),
        ],
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: defaultSecondaryColor(context),
      ),
    );
  }
}
