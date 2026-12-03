import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class const AssetDetailHeader({
  super.key,
  required final String image,
  required final String symbol,
  final String? name,
  final String? assetType,
  final int? rank,
  final bool loading = false,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (loading) {
      return _AssetDetailHeaderSkeleton(
        titleWidth: name == null ? 120 : 44,
        showName: name != null,
      );
    }

    return Row(
      crossAxisAlignment: .center,
      children: [
        if (image.isNotEmpty)
          CircleAvatar(
            radius: 14,
            backgroundImage: NetworkImage(
              image.replaceAll('/large/', '/small/'),
            ),
            backgroundColor: Colors.transparent,
          ),
        const SizedBox(width: 7),
        Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Text(
                  symbol.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                if (rank != null || assetType != null)
                  Card.filled(
                    color: defaultPrimaryContainer(context),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDesign.r8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        assetType != null
                            ? rwaTypeLabel(assetType!).toUpperCase()
                            : '#$rank',
                        style: TextStyle(
                          fontSize: 11,
                          color: defaultOnPrimaryContainer(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            name != null
                ? SizedBox(
                    width: 150,
                    child: Text(
                      name!,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: defaultOnPrimaryContainer(context),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
      ],
    );
  }
}

class const _AssetDetailHeaderSkeleton({
  required final double titleWidth,
  required final bool showName,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      container: true,
      label: 'Memuat header aset',
      child: Skeletonizer.zone(
        effect: reduceMotion
            ? SolidColorEffect(
                color: AppDesign.surfaceAlt(Theme.of(context).brightness),
              )
            : null,
        child: Row(
          crossAxisAlignment: .center,
          children: [
            const Bone.circle(size: 28),
            const SizedBox(width: 7),
            Column(
              crossAxisAlignment: .start,
              children: [
                Bone.text(fontSize: 14, width: titleWidth),
                if (showName) ...[
                  const SizedBox(height: 2),
                  const Bone.text(fontSize: 14, width: 104),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
