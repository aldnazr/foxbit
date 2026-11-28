import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/data/api/coin_gecko_api.dart';
import 'package:foxbit/data/api/endpoint.dart';
import 'package:foxbit/features/coin_detail/state/coin_detail_state.dart';
import 'package:foxbit/shared/models/candle_point.dart';
import 'package:foxbit/shared/models/chart_point.dart';
import 'package:foxbit/shared/models/coin_detail.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'coin_detail_controller.g.dart';

const _rangeDays = <String, Object>{
  '1D': 1,
  '7D': 7,
  '14D': 14,
  '1M': 30,
  '1Y': 365,
  'All': 'max',
};

@riverpod
Future<List<CandlePoint>> coinCandles(
  Ref ref,
  String id,
  DisplayCurrency currency,
  String range,
) {
  final days = _rangeDays[range] ?? 1;
  return CoinGeckoApi().getOhlc(
    Endpoint.ohlc(coinId: id, days: days, vsCurrency: currency.name),
  );
}

@riverpod
class CoinDetailController extends _$CoinDetailController {
  final _api = CoinGeckoApi();

  @override
  Future<CoinDetailState> build(String id, DisplayCurrency currency) async {
    final detailFuture = _api.getDetails(Endpoint.details(id));
    final chartFuture = _api.getMarketChart(
      Endpoint.marketChart(
        coinId: id,
        days: _rangeDays['1D']!,
        vsCurrency: currency.name,
      ),
    );

    final results = await Future.wait([detailFuture, chartFuture]);

    return CoinDetailState(
      detail: results[0] as CoinDetail,
      chartPoints: results[1] as List<ChartPoint>,
    );
  }

  Future<void> setRange(String range) async {
    final current = state.value;
    if (current == null || current.detail == null || range == current.range) {
      return;
    }

    final previousRange = current.range;
    state = AsyncData(current.copyWith(range: range, isRangeLoading: true));

    try {
      final chartPoints = await _api.getMarketChart(
        Endpoint.marketChart(
          coinId: id,
          days: _rangeDays[range]!,
          vsCurrency: currency.name,
        ),
      );
      final latest = state.value;
      if (latest == null || latest.range != range) return;
      state = AsyncData(
        latest.copyWith(chartPoints: chartPoints, isRangeLoading: false),
      );
    } catch (_) {
      final latest = state.value;
      if (latest == null || latest.range != range) return;
      state = AsyncData(
        latest.copyWith(range: previousRange, isRangeLoading: false),
      );
    }
  }

  Future<void> refresh() async {
    final range = state.value?.range ?? '1D';
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final detailFuture = _api.getDetails(Endpoint.details(id));
      final chartFuture = _api.getMarketChart(
        Endpoint.marketChart(
          coinId: id,
          days: _rangeDays[range]!,
          vsCurrency: currency.name,
        ),
      );

      final results = await Future.wait([detailFuture, chartFuture]);

      return CoinDetailState(
        detail: results[0] as CoinDetail,
        chartPoints: results[1] as List<ChartPoint>,
        range: range,
      );
    });
  }
}
