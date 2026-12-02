import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/coin_detail/application/coin_detail_controller.dart';
import 'package:foxbit/features/coin_detail/presentation/utils/chart_formatters.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/chart/candle_chart.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/chart/candle_summary.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/chart_type_toggle.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/coin_detail_header.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/coin_detail_skeleton.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/converter_fields.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/chart/line_chart.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/live_price_text.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/market_changes_card.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/range_chips.dart';
import 'package:foxbit/features/portofolio/application/portofolio_controller.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/shared/models/candle_point.dart';
import 'package:foxbit/shared/models/chart_point.dart';
import 'package:foxbit/shared/models/coin_detail.dart';
import 'package:foxbit/shared/models/coin_detail_args.dart';
import 'package:foxbit/shared/models/portofolio_model.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:foxbit/shared/widgets/error_handler.dart';
import 'package:foxbit/shared/widgets/null_text.dart';
import 'package:foxbit/shared/widgets/price_change_icon.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class CoinDetailPage extends ConsumerStatefulWidget {
  final String id;
  final CoinDetailArgs? args;

  const CoinDetailPage({super.key, required this.id, this.args});

  @override
  ConsumerState<CoinDetailPage> createState() => _CoinDetailPageState();
}

class _CoinDetailPageState extends ConsumerState<CoinDetailPage>
    with WidgetsBindingObserver {
  final _textCoinController = TextEditingController();
  final _textCurrencyController = TextEditingController();
  final _scrub = ValueNotifier<ChartPoint?>(null);
  final _candleScrub = ValueNotifier<CandlePoint?>(null);
  late final Listenable _readouts = Listenable.merge([_scrub, _candleScrub]);
  ChartType _chartType = ChartType.line;
  DisplayCurrency? _converterCurrency;

  static const _ranges = ['1D', '7D', '14D', '1M', '3M', '6M', '1Y'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setWakelock(true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _setWakelock(state == AppLifecycleState.resumed);
  }

  void _setWakelock(bool enabled) {
    unawaited(
      (enabled ? WakelockPlus.enable() : WakelockPlus.disable()).catchError(
        (_) {},
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _setWakelock(false);
    _textCoinController.dispose();
    _textCurrencyController.dispose();
    _scrub.dispose();
    _candleScrub.dispose();
    super.dispose();
  }

  void _setChartType(ChartType type) {
    if (type == _chartType) return;
    setState(() {
      _chartType = type;
      _scrub.value = null;
      _candleScrub.value = null;
    });
  }

  double _marketPrice(CoinDetail detail, DisplayCurrency currency) {
    final marketPriceRaw = detail.marketData.currentPrice[currency.name];
    return (marketPriceRaw is num)
        ? marketPriceRaw.toDouble()
        : double.tryParse(marketPriceRaw.toString()) ?? 0.0;
  }

  void _initConverters(CoinDetail detail, DisplayCurrency currency) {
    if (_converterCurrency == currency) return;
    _converterCurrency = currency;
    _textCoinController.text = "1.0";
    _textCurrencyController.text = _marketPrice(detail, currency).toString();
  }

  void _cryptoConverter(
    String value,
    CoinDetail detail,
    DisplayCurrency currency,
  ) {
    final price = double.tryParse(value) ?? 0.0;
    final marketPrice = _marketPrice(detail, currency);
    final total = marketPrice > 0 ? price / marketPrice : 0.0;
    _textCoinController.text = total.toString();
  }

  void _currencyConverter(
    String value,
    CoinDetail detail,
    DisplayCurrency currency,
  ) {
    final coins = double.tryParse(value) ?? 0.0;
    final total = coins * _marketPrice(detail, currency);
    _textCurrencyController.text = total.toString();
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.args;
    final id = widget.id;
    final currency = ref.watch(currencyControllerProvider);
    final isFav = ref.watch(isFavoriteProvider(id));
    final detailAsync = ref.watch(coinDetailControllerProvider(id, currency));

    final displayName = args?.name ?? id;
    final displaySymbol = args?.symbol ?? id;
    final displayImage = args?.image ?? '';
    final displayRank = args?.marketCapRank;

    return Scaffold(
      appBar: DefaultAppbar(
        titleWidget: CoinDetailHeader(
          image: displayImage,
          symbol: displaySymbol,
          name: displayName,
          rank: displayRank,
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref
                  .read(portofolioControllerProvider.notifier)
                  .toggleFavorite(
                    PortofolioModel(
                      id: id,
                      name: displayName,
                      symbol: displaySymbol,
                      image: displayImage,
                      marketCapRank: displayRank ?? 0,
                    ),
                  );
            },
            isSelected: isFav,
            icon: const Icon(Icons.star_border_outlined),
            selectedIcon: Icon(Icons.star, color: appAccentColor(context)),
          ),
        ],
      ),
      body: detailAsync.when(
        loading: () => const CoinDetailSkeleton(),
        error: (err, st) => ErrorHandler(
          errorText: 'Error: $err',
          onPressed: () => ref
              .read(coinDetailControllerProvider(id, currency).notifier)
              .refresh(),
        ),
        data: (state) {
          final detail = state.detail;
          final points = state.chartPoints;

          if (detail == null || points == null) {
            return const CoinDetailSkeleton();
          }

          _initConverters(detail, currency);

          final positive = positiveColor(context);
          final negative = negativeColor(context);
          final range = state.range;
          final change = changePercent(points);
          final intraday = isIntraday(points);
          final reducedMotion = MediaQuery.disableAnimationsOf(context);
          final candlesAsync = _chartType == ChartType.candle
              ? ref.watch(coinCandlesProvider(id, currency, range))
              : null;
          final candles = candlesAsync?.value;
          final candleIntraday =
              candles != null &&
              candles.length > 1 &&
              candles[1].time.difference(candles[0].time) <
                  const Duration(hours: 20);

          Widget chartArea;
          if (candlesAsync == null) {
            chartArea = AnimatedOpacity(
              duration: reducedMotion ? Duration.zero : AppDesign.base,
              opacity: state.isRangeLoading ? 0.4 : 1,
              child: points.length < 2
                  ? Center(
                      child: state.isRangeLoading
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              child: Text(
                                'Belum ada data grafik untuk rentang ini.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: defaultSecondaryColor(context),
                                ),
                              ),
                            ),
                    )
                  : IgnorePointer(
                      ignoring: state.isRangeLoading,
                      child: LineChart(
                        points: points,
                        currency: currency,
                        lineColor: points.first.price <= points.last.price
                            ? positive
                            : negative,
                        onScrub: (point) => _scrub.value = point,
                      ),
                    ),
            );
          } else {
            chartArea = candlesAsync.when(
              loading: () => Center(
                child: Semantics(
                  label: 'Memuat grafik candlestick',
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              error: (err, st) => Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Candlestick gagal dimuat.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: defaultSecondaryColor(context),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 4,
                        children: [
                          TextButton(
                            onPressed: () => ref.invalidate(
                              coinCandlesProvider(id, currency, range),
                            ),
                            child: const Text('Coba lagi'),
                          ),
                          TextButton(
                            onPressed: () => _setChartType(ChartType.line),
                            child: const Text('Pakai grafik garis'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              data: (data) => data.length < 2
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          'Belum ada data candlestick untuk rentang ini.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: defaultSecondaryColor(context),
                          ),
                        ),
                      ),
                    )
                  : CandleChart(
                      candles: data,
                      currency: currency,
                      upColor: positive,
                      downColor: negative,
                      onScrub: (candle) => _candleScrub.value = candle,
                    ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              _scrub.value = null;
              _candleScrub.value = null;
              final detailRefresh = ref
                  .read(coinDetailControllerProvider(id, currency).notifier)
                  .refresh();
              if (_chartType != ChartType.candle) {
                await detailRefresh;
                return;
              }
              await Future.wait([
                detailRefresh,
                ref.refresh(coinCandlesProvider(id, currency, range).future),
              ]);
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4.0),
                      child: Row(
                        crossAxisAlignment: .center,
                        spacing: 24,
                        children: [
                          Expanded(
                            child: ListenableBuilder(
                              listenable: _readouts,
                              builder: (context, _) {
                                final lineScrub = _scrub.value;
                                final candleScrub = _candleScrub.value;
                                final isCandle = _chartType == .candle;
                                final scrubTime = isCandle
                                    ? candleScrub?.time
                                    : lineScrub?.time;
                                final livePrice = detail
                                    .marketData
                                    .currentPrice[currency.name];
                                final scrubPrice = isCandle
                                    ? candleScrub?.close
                                    : lineScrub?.price;
                                final price = scrubPrice ?? livePrice;

                                return Column(
                                  crossAxisAlignment: .start,
                                  spacing: 4,
                                  children: [
                                    if (price != null)
                                      LivePriceText(
                                        price: price,
                                        livePrice: livePrice,
                                        isLive: scrubPrice == null,
                                        currency: currency,
                                        style: const TextStyle(
                                          fontFamily: 'SFPro',
                                          fontSize: 32.0,
                                          fontWeight: .w800,
                                          letterSpacing: -1.8,
                                          fontFeatures: [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      ),
                                    if (scrubTime != null)
                                      Text(
                                        formatPointTime(
                                          scrubTime,
                                          intraday: isCandle
                                              ? candleIntraday
                                              : intraday,
                                        ),
                                        style: TextStyle(
                                          fontWeight: .w500,
                                          letterSpacing: -0.5,
                                          color: defaultSecondaryColor(context),
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      )
                                    else if (change == null)
                                      const NullText()
                                    else
                                      AnimatedOpacity(
                                        duration: reducedMotion
                                            ? Duration.zero
                                            : AppDesign.base,
                                        opacity: state.isRangeLoading ? 0.4 : 1,
                                        child: Row(
                                          spacing: 4,
                                          children: [
                                            PriceChangeIcon(
                                              change > 0,
                                              label: Formatter.formatPercent(
                                                change,
                                              ),
                                              fontSize: 14,
                                              fontWeight: .w600,
                                              letterSpacing: -0.2,
                                            ),
                                            Text(
                                              '(${_rangeChangeLabel(range)})',
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: .w500,
                                                letterSpacing: -0.2,
                                                color: defaultTertiaryColor(
                                                  context,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                          ),
                          ChartTypeToggle(
                            selected: _chartType,
                            onChanged: _setChartType,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  RangeChips(
                    ranges: _ranges,
                    selected: range,
                    onSelected: (r) {
                      _scrub.value = null;
                      _candleScrub.value = null;
                      ref
                          .read(
                            coinDetailControllerProvider(id, currency).notifier,
                          )
                          .setRange(r);
                    },
                  ),
                  const SizedBox(height: 12),
                  SizedBox(height: 230, child: chartArea),
                  if (candles != null && candles.length >= 2) ...[
                    const SizedBox(height: 8),
                    ValueListenableBuilder<CandlePoint?>(
                      valueListenable: _candleScrub,
                      builder: (context, scrub, _) => CandleSummary(
                        candle: scrub ?? candles.last,
                        currency: currency,
                        upColor: positive,
                        downColor: negative,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ] else
                    const SizedBox(height: 16),
                  MarketChangesCard(
                    changes: detail.marketData.changes,
                    positive: positive,
                    negative: negative,
                  ),
                  const SizedBox(height: 16.0),
                  ConverterFields(
                    coinController: _textCoinController,
                    currencyController: _textCurrencyController,
                    imageUrl: detail.image.small,
                    currencyLabel: currency.label,
                    onCoinChanged: (value) {
                      _currencyConverter(value, detail, currency);
                    },
                    onCurrencyChanged: (value) {
                      _cryptoConverter(value, detail, currency);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

String _rangeChangeLabel(String range) => range == '1D' ? '24H' : range;
