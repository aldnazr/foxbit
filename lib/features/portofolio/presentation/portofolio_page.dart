import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:foxbit/shared/widgets/price_change_icon.dart';
import 'package:foxbit/shared/widgets/shrink_to_fit_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/portofolio/application/portofolio_controller.dart';
import 'package:foxbit/features/portofolio/widgets/empty_portofolio.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/shared/models/coin_detail_args.dart';
import 'package:foxbit/shared/models/market_model.dart';
import 'package:foxbit/shared/models/portofolio_model.dart';
import 'package:foxbit/shared/widgets/null_text.dart';

enum _SortKey { name, price, cap }

const double _kTableMargin = 20;
const double _kTableSpacing = 8;
const double _kCompactBreakpoint = 400;
const double _kCompactMargin = 14;
const double _kCompactSpacing = 6;
const double _kSortArrow = 18;
const double _kPriceWidth = 96;
const double _kCompactPriceWidth = 82;
const double _kCapWidth = 72;
const double _kCompactCapWidth = 62;

class _TableMetrics({
  required final double nameWidth,
  required final double priceWidth,
  required final double capWidth,
  required final double margin,
  required final double spacing,
}) {
  factory _TableMetrics.fromWidth(double width) {
    final compact = width < _kCompactBreakpoint;
    final margin = compact ? _kCompactMargin : _kTableMargin;
    final spacing = compact ? _kCompactSpacing : _kTableSpacing;
    final priceWidth = compact ? _kCompactPriceWidth : _kPriceWidth;
    final capWidth = compact ? _kCompactCapWidth : _kCapWidth;
    final fixedWidth =
        (margin * 2) +
        (spacing * 2) +
        priceWidth +
        capWidth +
        (_kSortArrow * 3);
    return _TableMetrics(
      nameWidth: (width - fixedWidth).clamp(24.0, double.infinity).toDouble(),
      priceWidth: priceWidth,
      capWidth: capWidth,
      margin: margin,
      spacing: spacing,
    );
  }
}

class PortofolioPage extends ConsumerStatefulWidget {
  const PortofolioPage({super.key});

  @override
  ConsumerState<PortofolioPage> createState() => _PortofolioPageState();
}

class _PortofolioPageState extends ConsumerState<PortofolioPage> {
  _SortKey? _sortKey;
  bool _ascending = true;

  Future<void> _refresh(DisplayCurrency currency) async {
    ref.invalidate(portofolioControllerProvider);
    ref.invalidate(portofolioMarketsProvider(currency));
    await ref.read(portofolioControllerProvider.future);
  }

  int _compareName(PortofolioModel a, PortofolioModel b) {
    final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    if (byName != 0) return byName;
    return a.symbol.toLowerCase().compareTo(b.symbol.toLowerCase());
  }

  int _compareNumber(num? a, num? b, bool ascending) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    final result = a.compareTo(b);
    return ascending ? result : -result;
  }

  int _compare(
    PortofolioModel a,
    PortofolioModel b,
    Map<String, MarketModel> markets,
    _SortKey key,
    bool ascending,
  ) {
    switch (key) {
      case _SortKey.name:
        final result = _compareName(a, b);
        return ascending ? result : -result;
      case _SortKey.price:
        final result = _compareNumber(
          markets[a.id]?.currentPrice,
          markets[b.id]?.currentPrice,
          ascending,
        );
        return result != 0 ? result : _compareName(a, b);
      case _SortKey.cap:
        final result = _compareNumber(
          markets[a.id]?.marketCap,
          markets[b.id]?.marketCap,
          ascending,
        );
        return result != 0 ? result : _compareName(a, b);
    }
  }

  List<PortofolioModel> _ordered(
    List<PortofolioModel> saved,
    Map<String, MarketModel> markets, {
    required bool marketReady,
  }) {
    final key = _sortKey;
    if (key == null) return saved;
    if (!marketReady && (key == _SortKey.price || key == _SortKey.cap)) {
      return saved;
    }

    final list = [...saved];
    list.sort((a, b) => _compare(a, b, markets, key, _ascending));
    return list;
  }

  int? _sortColumnIndex(bool marketReady) => switch (_sortKey) {
    _SortKey.name => 0,
    _SortKey.price => marketReady ? 1 : null,
    _SortKey.cap => marketReady ? 2 : null,
    null => null,
  };

  void _onSort(int columnIndex, bool ascending) {
    final key = switch (columnIndex) {
      0 => _SortKey.name,
      1 => _SortKey.price,
      2 => _SortKey.cap,
      _ => null,
    };
    if (key == null) return;

    setState(() {
      _sortKey = key;
      _ascending = ascending;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currency = ref.watch(currencyControllerProvider);
    final portoAsync = ref.watch(portofolioControllerProvider);

    return Scaffold(
      appBar: const DefaultAppbar(title: 'Portofolio'),
      body: portoAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, st) => Center(child: Text('Error: $err')),
        data: (portofolioList) {
          if (portofolioList.isEmpty) {
            return RefreshIndicator(
              onRefresh: () => _refresh(currency),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: EmptyPortofolio(onAddTap: () => context.go('/market')),
              ),
            );
          }

          final marketsAsync = ref.watch(portofolioMarketsProvider(currency));
          final markets = marketsAsync.value ?? const <String, MarketModel>{};
          final marketReady = marketsAsync.hasValue && !marketsAsync.hasError;
          final ordered = _ordered(
            portofolioList,
            markets,
            marketReady: marketReady,
          );
          final bottomSpacer = MediaQuery.viewPaddingOf(context).bottom + 88;

          return RefreshIndicator(
            onRefresh: () => _refresh(currency),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final metrics = _TableMetrics.fromWidth(constraints.maxWidth);
                final sortColumnIndex = _sortColumnIndex(marketReady);

                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      if (marketsAsync.isLoading)
                        const LinearProgressIndicator(minHeight: 2),
                      if (marketsAsync.hasError)
                        _MarketErrorNotice(
                          onRetry: () => ref.invalidate(
                            portofolioMarketsProvider(currency),
                          ),
                        ),
                      DataTable(
                        columns: _columns(context, metrics),
                        rows: _rows(
                          context,
                          ordered,
                          markets,
                          currency,
                          metrics,
                        ),
                        sortColumnIndex: sortColumnIndex,
                        sortAscending: _ascending,
                        showCheckboxColumn: false,
                        horizontalMargin: metrics.margin,
                        columnSpacing: metrics.spacing,
                        headingRowHeight: 40,
                        dataRowMinHeight: 46,
                        dataRowMaxHeight: 56,
                        dividerThickness: 1,
                        headingTextStyle: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                          color: defaultSecondaryColor(context),
                        ),
                      ),
                      SizedBox(height: bottomSpacer),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  List<DataColumn> _columns(BuildContext context, _TableMetrics metrics) {
    return [
      DataColumn(
        label: SizedBox(
          width: metrics.nameWidth,
          child: const Text('Aset', maxLines: 1, overflow: .ellipsis),
        ),
        onSort: _onSort,
      ),
      DataColumn(
        numeric: true,
        label: SizedBox(
          width: metrics.priceWidth,
          child: const Text(
            'Harga / 24H',
            maxLines: 1,
            softWrap: false,
            textAlign: .end,
          ),
        ),
        onSort: _onSort,
      ),
      DataColumn(
        numeric: true,
        label: SizedBox(
          width: metrics.capWidth,
          child: const Text(
            'Kapitalisasi Pasar',
            maxLines: 1,
            softWrap: false,
            textAlign: .right,
          ),
        ),
        tooltip: 'Kapitalisasi pasar',
        onSort: _onSort,
      ),
    ];
  }

  List<DataRow> _rows(
    BuildContext context,
    List<PortofolioModel> items,
    Map<String, MarketModel> markets,
    DisplayCurrency currency,
    _TableMetrics metrics,
  ) {
    return [
      for (final data in items)
        _row(
          context,
          data: data,
          market: markets[data.id],
          currency: currency,
          metrics: metrics,
        ),
    ];
  }

  DataRow _row(
    BuildContext context, {
    required PortofolioModel data,
    required MarketModel? market,
    required DisplayCurrency currency,
    required _TableMetrics metrics,
  }) {
    return DataRow(
      key: ValueKey('portfolio-${data.id}'),
      onSelectChanged: (_) => _openCoin(context, data),
      cells: [
        DataCell(_nameCell(context, data, metrics)),
        DataCell(
          _priceCell(
            context,
            price: market?.currentPrice,
            change: market?.priceChangePercentage24h,
            currency: currency,
            width: metrics.priceWidth,
          ),
        ),
        DataCell(
          _capCell(context, market?.marketCap, currency, metrics.capWidth),
        ),
      ],
    );
  }

  Widget _nameCell(
    BuildContext context,
    PortofolioModel data,
    _TableMetrics metrics,
  ) {
    final compact = metrics.nameWidth < 72;
    final avatarRadius = compact ? 10.0 : 14.0;
    final gap = compact ? 6.0 : 10.0;
    final textWidth = (metrics.nameWidth - (avatarRadius * 2 + gap + 2))
        .clamp(8.0, double.infinity)
        .toDouble();

    return SizedBox(
      width: metrics.nameWidth,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: avatarRadius,
            foregroundImage: NetworkImage(
              data.image.replaceAll('/small_2x', 'small'),
            ),
            backgroundColor: Colors.transparent,
          ),
          SizedBox(width: gap),
          SizedBox(
            width: textWidth,
            child: Column(
              mainAxisSize: .min,
              mainAxisAlignment: .center,
              crossAxisAlignment: .start,
              children: [
                Text(
                  data.name,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.15,
                    fontWeight: .w600,
                    color: defaultTitleColor(context),
                  ),
                ),
                Text(
                  data.symbol.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.15,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.4,
                    color: defaultSecondaryColor(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceCell(
    BuildContext context, {
    required num? price,
    required num? change,
    required DisplayCurrency currency,
    required double width,
  }) {
    return SizedBox(
      width: width,
      child: Align(
        alignment: Alignment.centerRight,
        child: price == null
            ? const NullText()
            : FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .end,
                  children: [
                    ShrinkToFitText(
                      text: Formatter.formatCurrency(price, currency: currency),
                      minFontSize: 11,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: .w600,
                        letterSpacing: -0.5,
                        fontFeatures: const [.tabularFigures()],
                        color: defaultTitleColor(context),
                      ),
                    ),
                    if (change != null)
                      PriceChangeIcon(
                        change >= 0,
                        label: Formatter.formatPercent(change),
                        fontSize: 13,
                        fontWeight: .w500,
                        letterSpacing: -0.5,
                      ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _capCell(
    BuildContext context,
    num? marketCap,
    DisplayCurrency currency,
    double width,
  ) {
    return SizedBox(
      width: width,
      child: Align(
        alignment: Alignment.centerRight,
        child: marketCap == null
            ? const NullText()
            : FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  Formatter.formatCompactCurrency(marketCap, currency),
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: .w600,
                    letterSpacing: -0.6,
                    fontFeatures: const [.tabularFigures()],
                    color: defaultTitleColor(context),
                  ),
                ),
              ),
      ),
    );
  }

  void _openCoin(BuildContext context, PortofolioModel data) {
    context.push(
      '/coin/${data.id}',
      extra: CoinDetailArgs(
        id: data.id,
        name: data.name,
        symbol: data.symbol,
        image: data.image,
        marketCapRank: data.marketCapRank,
      ),
    );
  }
}

class const _MarketErrorNotice({required final VoidCallback onRetry})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Harga belum bisa dimuat.',
              style: TextStyle(
                fontSize: 12,
                color: defaultSecondaryColor(context),
              ),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Coba lagi')),
        ],
      ),
    );
  }
}
