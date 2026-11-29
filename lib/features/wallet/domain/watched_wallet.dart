import 'package:freezed_annotation/freezed_annotation.dart';

part 'watched_wallet.freezed.dart';
part 'watched_wallet.g.dart';

enum Chain {
  @JsonValue('btc')
  btc,
  @JsonValue('eth')
  eth,
}

extension ChainX on Chain {
  String get code => this == Chain.btc ? 'btc' : 'eth';

  String get label => this == Chain.btc ? 'BTC' : 'ETH';
}

@freezed
abstract class WatchedWallet with _$WatchedWallet {
  const factory WatchedWallet({
    required String id,
    required String label,
    required Chain chain,
    required String address,
    required DateTime addedAt,
  }) = _WatchedWallet;

  factory WatchedWallet.fromJson(Map<String, dynamic> json) =>
      _$WatchedWalletFromJson(json);
}
