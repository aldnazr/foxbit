/// Satu candle OHLC dari CoinGecko. [time] adalah waktu penutupan candle.
class const CandlePoint({
  required final DateTime time,
  required final double open,
  required final double high,
  required final double low,
  required final double close,
}) {
  factory CandlePoint.fromRow(List<dynamic> row) => CandlePoint(
    time: DateTime.fromMillisecondsSinceEpoch((row[0] as num).toInt()),
    open: (row[1] as num).toDouble(),
    high: (row[2] as num).toDouble(),
    low: (row[3] as num).toDouble(),
    close: (row[4] as num).toDouble(),
  );

  bool get isUp => close >= open;
}
