import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';

/// CoinGecko mengirim semua nilai RWA dalam USD. [rate] mengalikan USD ke
/// mata uang tampilan, jadi [RwaFx.usd] berarti tanpa konversi.
class RwaFx {
  final DisplayCurrency currency;
  final double rate;

  const RwaFx(this.currency, this.rate);

  static const usd = RwaFx(DisplayCurrency.usd, 1);

  bool get isConverted => currency != DisplayCurrency.usd;

  double convert(num valueUsd) => valueUsd * rate;

  String format(num valueUsd) =>
      Formatter.formatCurrency(convert(valueUsd), currency: currency);

  String compact(num valueUsd) =>
      Formatter.formatCompactCurrency(convert(valueUsd), currency);
}
