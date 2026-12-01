class WalletBalance({
  required final double coinAmount,
  final double? usd,
  final double? idr,
});

class WalletTx({
  required final String id,
  required final DateTime? time,
  required final bool isIn,
  required final double amountCoin,
  final bool confirmed = true,
});

class FiatPrices({
  required final double btcUsd,
  required final double btcIdr,
  required final double ethUsd,
  required final double ethIdr,
});
