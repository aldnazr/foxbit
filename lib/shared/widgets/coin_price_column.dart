import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/shared/widgets/null_text.dart';
import 'package:foxbit/shared/widgets/price_change_icon.dart';
import 'package:material_ui/material_ui.dart';

class const CoinPriceColumn({
  super.key,
  required final num? price,
  required final num? priceChangePercentage24h,
  required final DisplayCurrency currency,
  final double fontSize = 13.5,
  final FontWeight fontWeight = .w700,
  final double fontHeight = 1.2,
  final double letterSpacing = -0.6,
  final double spacing = 0.0,
  final double? iconSize,
  final CrossAxisAlignment crossAxisAlignment = .end,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final currentPrice = price;
    final change24h = priceChangePercentage24h;

    return Column(
      mainAxisSize: .min,
      mainAxisAlignment: .center,
      crossAxisAlignment: crossAxisAlignment,
      spacing: spacing,
      children: [
        currentPrice == null
            ? const NullText()
            : Text(
                Formatter.formatCurrency(currentPrice, currency: currency),
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                  height: fontHeight,
                  letterSpacing: letterSpacing,
                  // fontFeatures: const [FontFeature.tabularFigures()],
                  color: defaultTitleColor(context),
                ),
              ),
        change24h == null
            ? const NullText()
            : PriceChangeIcon(
                change24h > 0,
                label: Formatter.formatPercent(change24h),
                fontSize: fontSize - 1,
                iconSIze: iconSize ?? fontSize - 1,
              ),
      ],
    );
  }
}
