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
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 1,
      children: [
        price == null
            ? const NullText()
            : Text(
                Formatter.formatCurrency(price!, currency: currency),
                style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                  color: defaultTitleColor(context),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
        priceChangePercentage24h == null
            ? const NullText()
            : PriceChangeIcon(
                priceChangePercentage24h! > 0,
                label: Formatter.formatPercent(priceChangePercentage24h!),
              ),
      ],
    );
  }
}
