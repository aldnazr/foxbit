import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';
import 'package:foxbit/shared/widgets/price_change_icon.dart';

class RwaDetailHero extends StatelessWidget {
  final RwaDetail detail;
  final RwaFx fx;

  const RwaDetailHero({super.key, required this.detail, required this.fx});

  @override
  Widget build(BuildContext context) {
    final data = detail.tokenizedMarketData;
    final price = data?.currentPrice;
    final change = data?.priceChangePercentage24h;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            RwaAvatar(
              label: detail.name,
              imageUrl: detail.image.small,
              radius: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    detail.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        detail.symbol.toUpperCase(),
                        style: TextStyle(
                          fontSize: 13,
                          letterSpacing: 0.5,
                          color: defaultSecondaryColor(context),
                        ),
                      ),
                      const SizedBox(width: 8),
                      RwaTypeTag(type: detail.assetType),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (price != null) ...[
          const SizedBox(height: 20),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              fx.format(price),
              style: TextStyle(
                fontFamily: 'SFPro',
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                color: defaultTitleColor(context),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          if (change != null)
            Row(
              children: [
                PriceChangeIcon(
                  change > 0,
                  label: Formatter.formatPercent(change),
                ),
                const SizedBox(width: 6),
                Text(
                  '(24H)',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: defaultSecondaryColor(context),
                  ),
                ),
              ],
            ),
        ],
      ],
    );
  }
}
