import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart' show WidgetRef;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:foxbit/core/network/dio_providers.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/features/rwa/data/rwa_remote_source.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

part 'rwa_providers.g.dart';

enum RwaView { assets, issuers }

class RwaFilterState {
  final RwaView view;
  final String? assetType;
  final String query;

  const RwaFilterState({
    this.view = RwaView.assets,
    this.assetType,
    this.query = '',
  });
}

class RwaMarketsState {
  final List<RwaMarket> items;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final bool loadMoreFailed;

  const RwaMarketsState({
    required this.items,
    required this.page,
    required this.hasMore,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
  });

  RwaMarketsState copyWith({
    List<RwaMarket>? items,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    bool? loadMoreFailed,
  }) {
    return RwaMarketsState(
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreFailed: loadMoreFailed ?? this.loadMoreFailed,
    );
  }
}

/// Menahan provider auto-dispose selama [ttl], tapi hasil error tidak
/// disimpan supaya membuka ulang layar langsung mencoba lagi.
Future<T> _cached<T>(Ref ref, Duration ttl, Future<T> Function() load) async {
  final link = ref.keepAlive();
  final timer = Timer(ttl, link.close);
  ref.onDispose(timer.cancel);
  try {
    return await load();
  } catch (_) {
    link.close();
    rethrow;
  }
}

@Riverpod(keepAlive: true)
RwaRemoteSource rwaRemoteSource(Ref ref) =>
    RwaRemoteSource(ref.watch(coingeckoDioProvider));

/// State UI tab RWA disimpan di provider supaya pull-to-refresh di MarketPage
/// tahu list mana yang sedang tampil, dan filter bertahan saat pindah tab.
@Riverpod(keepAlive: true)
class RwaFilter extends _$RwaFilter {
  @override
  RwaFilterState build() => const RwaFilterState();

  void setView(RwaView view) {
    state = RwaFilterState(
      view: view,
      assetType: state.assetType,
      query: state.query,
    );
  }

  void setAssetType(String? assetType) {
    state = RwaFilterState(
      view: state.view,
      assetType: assetType,
      query: state.query,
    );
  }

  void setQuery(String query) {
    state = RwaFilterState(
      view: state.view,
      assetType: state.assetType,
      query: query,
    );
  }
}

/// Kurs USD ke mata uang tampilan. API RWA hanya USD, jadi untuk IDR dipakai
/// rasio harga BTC IDR terhadap USD dari [fiatPricesProvider]. Kalau kurs
/// gagal dimuat, tampilan jatuh ke USD dengan simbol `$` yang jujur.
@Riverpod(keepAlive: true)
Future<RwaFx> rwaFx(Ref ref) async {
  final currency = ref.watch(currencyControllerProvider);
  if (currency == DisplayCurrency.usd) return RwaFx.usd;
  try {
    final fiat = await ref.watch(fiatPricesProvider.future);
    if (fiat.btcUsd > 0 && fiat.btcIdr > 0) {
      return RwaFx(currency, fiat.btcIdr / fiat.btcUsd);
    }
  } catch (_) {}
  return RwaFx.usd;
}

/// Seluruh RWA (termasuk non-tokenized), dipakai untuk pencarian.
@riverpod
Future<List<RwaSummary>> rwaList(Ref ref) {
  final source = ref.watch(rwaRemoteSourceProvider);
  return _cached(ref, const Duration(minutes: 30), source.fetchList);
}

@riverpod
Future<List<RwaIssuerSummary>> rwaIssuers(Ref ref) {
  final source = ref.watch(rwaRemoteSourceProvider);
  return _cached(ref, const Duration(minutes: 30), source.fetchIssuers);
}

@riverpod
Future<RwaDetail> rwaDetail(Ref ref, String id) {
  final source = ref.watch(rwaRemoteSourceProvider);
  return _cached(ref, const Duration(minutes: 2), () => source.fetchDetail(id));
}

@riverpod
Future<RwaIssuerDetail> rwaIssuerDetail(Ref ref, String id) {
  final source = ref.watch(rwaRemoteSourceProvider);
  return _cached(ref, const Duration(minutes: 5), () => source.fetchIssuer(id));
}

/// Pasar RWA berpaginasi. [assetType] null berarti semua jenis.
@riverpod
class RwaMarketsController extends _$RwaMarketsController {
  static const _perPage = 50;

  @override
  Future<RwaMarketsState> build(String? assetType) {
    final source = ref.watch(rwaRemoteSourceProvider);
    return _cached(ref, const Duration(minutes: 2), () async {
      final items = await source.fetchMarkets(
        assetType: assetType,
        perPage: _perPage,
      );
      return RwaMarketsState(
        items: items,
        page: 1,
        hasMore: items.length >= _perPage,
      );
    });
  }

  Future<void> fetchNextPage() async {
    final current = state.value;
    if (current == null || current.isLoadingMore || !current.hasMore) return;

    state = AsyncData(
      current.copyWith(isLoadingMore: true, loadMoreFailed: false),
    );

    try {
      final nextPage = current.page + 1;
      final more = await ref
          .read(rwaRemoteSourceProvider)
          .fetchMarkets(
            assetType: assetType,
            page: nextPage,
            perPage: _perPage,
          );
      if (!ref.mounted) return;

      final known = current.items.map((e) => e.id).toSet();
      state = AsyncData(
        current.copyWith(
          items: [
            ...current.items,
            ...more.where((e) => !known.contains(e.id)),
          ],
          page: nextPage,
          hasMore: more.length >= _perPage,
          isLoadingMore: false,
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = AsyncData(
        current.copyWith(isLoadingMore: false, loadMoreFailed: true),
      );
    }
  }
}

/// Dipanggil dari `_onRefresh` MarketPage. Menunggu list yang sedang tampil
/// supaya indikator refresh baru hilang saat datanya sudah datang.
Future<void> refreshRwa(WidgetRef ref) async {
  final filter = ref.read(rwaFilterProvider);

  ref.invalidate(rwaMarketsControllerProvider);
  ref.invalidate(rwaListProvider);
  ref.invalidate(rwaIssuersProvider);

  final Future<Object?> pending = switch (filter.view) {
    RwaView.issuers => ref.read(rwaIssuersProvider.future),
    RwaView.assets when filter.query.trim().isNotEmpty => ref.read(
      rwaListProvider.future,
    ),
    RwaView.assets => ref.read(
      rwaMarketsControllerProvider(filter.assetType).future,
    ),
  };
  await pending.then<void>((_) {}, onError: (_) {});
}
