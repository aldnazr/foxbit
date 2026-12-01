import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/data/api/coin_gecko_api.dart';
import 'package:foxbit/data/api/endpoint.dart';
import 'package:foxbit/features/market/application/market_controller.dart';
import 'package:foxbit/features/portofolio/data/portofolio_repository.dart';
import 'package:foxbit/features/wallet/domain/wallet_models.dart';
import 'package:foxbit/features/wallet/domain/watched_wallet.dart';
import 'package:foxbit/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:foxbit/shared/models/market_model.dart';
import 'package:foxbit/shared/models/portofolio_model.dart';

part 'portofolio_controller.g.dart';

class PortfolioSummary {
  final double totalValue;
  final double? change24h;
  final List<List<num>> sparklineSeries;

  const PortfolioSummary({
    required this.totalValue,
    this.change24h,
    required this.sparklineSeries,
  });
}

@Riverpod(keepAlive: true)
class PortofolioController extends _$PortofolioController {
  final _repository = PortofolioRepository();

  @override
  Future<List<PortofolioModel>> build() {
    return _repository.load();
  }

  Future<void> toggleFavorite(PortofolioModel portofolio) async {
    final current = state.value ?? await _repository.load();
    final updated = _toggle(current, portofolio);

    await _repository.save(updated);
    state = AsyncData(updated);
  }

  Future<void> reorder(int oldIndex, int newIndex) async {
    final current = state.value ?? await _repository.load();
    if (oldIndex < 0 || oldIndex >= current.length) return;
    if (newIndex > oldIndex) newIndex -= 1;
    if (newIndex < 0 || newIndex >= current.length || newIndex == oldIndex) {
      return;
    }
    final updated = [...current];
    final item = updated.removeAt(oldIndex);
    updated.insert(newIndex, item);
    await _repository.save(updated);
    state = AsyncData(updated);
  }

  List<PortofolioModel> _toggle(
    List<PortofolioModel> current,
    PortofolioModel portofolio,
  ) {
    final exists = current.any((item) => item.id == portofolio.id);
    if (exists) {
      return current.where((item) => item.id != portofolio.id).toList();
    }
    return [...current, portofolio];
  }
}

@riverpod
Future<PortfolioSummary> portfolioSummary(
  Ref ref,
  DisplayCurrency currency,
) async {
  final watchlist = await ref.watch(portofolioControllerProvider.future);
  final marketState = await ref.watch(
    marketControllerProvider(currency).future,
  );
  final markets = marketState.markets;
  final wallets = await ref.watch(walletsControllerProvider.future);

  double totalValue = 0;
  double prevValue = 0;
  bool hasPrev = false;
  final series = <List<num>>[];

  for (final coin in markets) {
    final id = coin.id;
    if (id == null || coin.currentPrice == null) continue;
    if (!watchlist.any((e) => e.id == id)) continue;

    final value = coin.currentPrice!.toDouble();
    totalValue += value;

    final change = coin.priceChangePercentage24h;
    if (change != null) {
      final denom = 1 + change / 100;
      if (denom != 0) {
        prevValue += value / denom;
        hasPrev = true;
      }
    }

    final spark = coin.sparklineIn7d?.price;
    if (spark != null) series.add(spark);
  }

  FiatPrices? fiat;
  try {
    fiat = await ref.watch(fiatPricesProvider.future);
  } catch (_) {}

  for (final wallet in wallets) {
    WalletBalance? balance;
    try {
      balance = await ref.watch(walletBalanceProvider(wallet.id).future);
    } catch (_) {
      continue;
    }
    if (balance == null) continue;

    final coinAmount = balance.coinAmount;
    double price;
    String marketId;
    if (wallet.chain == Chain.btc) {
      price = currency == DisplayCurrency.idr
          ? fiat?.btcIdr ?? 0
          : fiat?.btcUsd ?? 0;
      marketId = 'bitcoin';
    } else {
      price = currency == DisplayCurrency.idr
          ? fiat?.ethIdr ?? 0
          : fiat?.ethUsd ?? 0;
      marketId = 'ethereum';
    }

    final value = coinAmount * price;
    totalValue += value;

    MarketModel? marketCoin;
    for (final m in markets) {
      if (m.id == marketId) {
        marketCoin = m;
        break;
      }
    }
    final change = marketCoin?.priceChangePercentage24h;
    if (change != null) {
      final denom = 1 + change / 100;
      if (denom != 0) {
        prevValue += value / denom;
        hasPrev = true;
      }
    }

    final spark = marketCoin?.sparklineIn7d?.price;
    if (spark != null) {
      series.add(spark.map((p) => p * coinAmount).toList());
    }
  }

  final change24h = (hasPrev && prevValue > 0)
      ? ((totalValue - prevValue) / prevValue) * 100
      : null;

  return PortfolioSummary(
    totalValue: totalValue,
    change24h: change24h,
    sparklineSeries: series,
  );
}

@riverpod
bool isFavorite(Ref ref, String id) {
  final portofolioList = ref.watch(
    portofolioControllerProvider.select((async) => async.value ?? []),
  );
  return portofolioList.any((e) => e.id == id);
}

final portofolioMarketsProvider =
    FutureProvider.family<Map<String, MarketModel>, DisplayCurrency>((
      ref,
      currency,
    ) async {
      final ids = await ref.watch(
        portofolioControllerProvider.selectAsync((list) {
          final values = list.map((item) => item.id).toList()..sort();
          return values.join(',');
        }),
      );
      if (ids.isEmpty) return const <String, MarketModel>{};

      final markets = await CoinGeckoApi().getMarkets(
        Endpoint.markets(vsCurrency: currency.name, ids: ids),
      );

      final result = <String, MarketModel>{};
      for (final market in markets) {
        final id = market.id;
        if (id != null) result[id] = market;
      }
      return result;
    });
