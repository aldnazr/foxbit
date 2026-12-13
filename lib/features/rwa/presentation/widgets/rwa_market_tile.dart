import 'package:foxbit/shared/widgets/press_dim.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';
import 'package:foxbit/shared/widgets/coin_price_column.dart';

class const RwaMarketTile({
  super.key,
  required final RwaMarket item,
  required final RwaFx fx,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = item.tokenizedMarketData;
    final price = data.currentPrice;
    final change = data.priceChangePercentage24h;
    final spark = data.sparklineIn7d?.price ?? const <double>[];
    final sparkColor = (change ?? 0) >= 0
        ? positiveColor(context)
        : negativeColor(context);

    return PressDim(
      key: ValueKey(item.id),
      onTap: () => context.push('/rwa/${Uri.encodeComponent(item.id)}'),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        leading: RwaAvatar(label: item.name, imageUrl: item.image),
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
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CoinPriceColumn(
              price: price == null ? null : fx.convert(price),
              priceChangePercentage24h: change,
              currency: fx.currency,
            ),
            if (spark.length > 2) ...[
              const SizedBox(width: 14),
              ExcludeSemantics(
                child: RwaSparkline(
                  prices: spark,
                  color: sparkColor,
                  width: 56,
                  height: 28,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
