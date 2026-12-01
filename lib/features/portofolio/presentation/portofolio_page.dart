import 'package:foxbit/shared/widgets/coin_price_column.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/portofolio/application/portofolio_controller.dart';
import 'package:foxbit/features/portofolio/presentation/widgets/empty_portofolio.dart';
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
const double _kCapWidth = 112;
const double _kCompactCapWidth = 96;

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

class const PortofolioPage({super.key}) extends ConsumerStatefulWidget {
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
        skipLoadingOnRefresh: true,
        loading: () => LayoutBuilder(
          builder: (context, constraints) {
            final metrics = _TableMetrics.fromWidth(constraints.maxWidth);
            final bottomSpacer = MediaQuery.viewPaddingOf(context).bottom + 88;
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  _PortfolioTableSkeleton(metrics: metrics),
                  SizedBox(height: bottomSpacer),
                ],
              ),
            );
          },
        ),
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
          final marketLoading = marketsAsync.isLoading && !marketReady;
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
                final table = DataTable(
                  columns: _columns(context, metrics),
                  rows: _rows(
                    context,
                    ordered,
                    markets,
                    currency,
                    metrics,
                    skeletonValues: marketLoading,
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
                );

                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      if (marketsAsync.hasError)
                        _MarketErrorNotice(
                          onRetry: () => ref.invalidate(
                            portofolioMarketsProvider(currency),
                          ),
                        ),
                      if (marketLoading)
                        _SkeletonZone(
                          label: 'Memuat harga portofolio',
                          child: table,
                        )
                      else
                        table,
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
        onSort: _onSort,
        label: SizedBox(
          width: metrics.nameWidth,
          child: const Text('Aset', maxLines: 1, overflow: .ellipsis),
        ),
      ),
      DataColumn(
        numeric: true,
        onSort: _onSort,
        label: SizedBox(
          width: metrics.priceWidth,
          child: const Text(
            'Harga / 24H',
            maxLines: 1,
            softWrap: false,
            textAlign: .end,
          ),
        ),
      ),
      DataColumn(
        numeric: true,
        tooltip: 'Kapitalisasi pasar',
        onSort: _onSort,
        label: SizedBox(
          width: metrics.capWidth,
          child: const Text(
            'Kapitalisasi Pasar',
            maxLines: 1,
            softWrap: false,
            overflow: .visible,
            textAlign: .right,
          ),
        ),
      ),
    ];
  }

  List<DataRow> _rows(
    BuildContext context,
    List<PortofolioModel> items,
    Map<String, MarketModel> markets,
    DisplayCurrency currency,
    _TableMetrics metrics, {
    bool skeletonValues = false,
  }) {
    return [
      for (final data in items)
        _row(
          context,
          data: data,
          market: markets[data.id],
          currency: currency,
          metrics: metrics,
          skeletonValues: skeletonValues,
        ),
    ];
  }

  DataRow _row(
    BuildContext context, {
    required PortofolioModel data,
    required MarketModel? market,
    required DisplayCurrency currency,
    required _TableMetrics metrics,
    bool skeletonValues = false,
  }) {
    return DataRow(
      key: ValueKey('portfolio-${data.id}'),
      onSelectChanged: (_) => _openCoin(context, data),
      cells: [
        DataCell(_nameCell(context, data, metrics)),
        DataCell(
          skeletonValues
              ? _priceSkeleton(metrics.priceWidth)
              : _priceCell(
                  context,
                  price: market?.currentPrice,
                  change: market?.priceChangePercentage24h,
                  currency: currency,
                  width: metrics.priceWidth,
                ),
        ),
        DataCell(
          skeletonValues
              ? _capSkeleton(metrics.capWidth)
              : _capCell(
                  context,
                  market?.marketCap,
                  currency,
                  metrics.capWidth,
                ),
        ),
      ],
    );
  }

  Widget _priceSkeleton(double width) {
    return SizedBox(
      width: width,
      child: const Align(
        alignment: Alignment.centerRight,
        child: Column(
          mainAxisSize: .min,
          mainAxisAlignment: .center,
          crossAxisAlignment: .end,
          children: [
            Bone(width: 62, height: 12, uniRadius: 4),
            SizedBox(height: 4),
            Bone(width: 42, height: 9, uniRadius: 4),
          ],
        ),
      ),
    );
  }

  Widget _capSkeleton(double width) {
    return SizedBox(
      width: width,
      child: const Align(
        alignment: Alignment.centerRight,
        child: Bone(width: 64, height: 12, uniRadius: 4),
      ),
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
              spacing: 1.8,
              children: [
                Text(
                  data.name,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.2,
                    fontWeight: .w600,
                    color: defaultTitleColor(context),
                  ),
                ),
                Text(
                  data.symbol.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.2,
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
                child: CoinPriceColumn(
                  price: price,
                  priceChangePercentage24h: change,
                  currency: currency,
                  fontSize: 12.5,
                  fontWeight: .w700,
                  letterSpacing: -0.2,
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
                fit: .scaleDown,
                alignment: .centerRight,
                child: Text(
                  Formatter.formatCompactCurrency(marketCap, currency),
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: .w700,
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

class const _SkeletonZone({
  required final String label,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    return Semantics(
      container: true,
      label: label,
      child: Skeletonizer.zone(
        effect: reduceMotion
            ? SolidColorEffect(
                color: AppDesign.surfaceAlt(Theme.of(context).brightness),
              )
            : null,
        child: child,
      ),
    );
  }
}

class const _PortfolioTableSkeleton({required final _TableMetrics metrics})
    extends StatelessWidget {
  static const _rowCount = 8;

  @override
  Widget build(BuildContext context) {
    final compact = metrics.nameWidth < 72;
    final avatarRadius = compact ? 10.0 : 14.0;
    final gap = compact ? 6.0 : 10.0;
    final textWidth = (metrics.nameWidth - (avatarRadius * 2 + gap + 2))
        .clamp(8.0, double.infinity)
        .toDouble();

    return _SkeletonZone(
      label: 'Memuat portofolio',
      child: DataTable(
        columns: [
          DataColumn(
            label: SizedBox(
              width: metrics.nameWidth,
              child: const Align(
                alignment: Alignment.centerLeft,
                child: Bone(width: 36, height: 10, uniRadius: 4),
              ),
            ),
          ),
          DataColumn(
            numeric: true,
            label: SizedBox(
              width: metrics.priceWidth,
              child: const Align(
                alignment: Alignment.centerRight,
                child: Bone(width: 62, height: 10, uniRadius: 4),
              ),
            ),
          ),
          DataColumn(
            numeric: true,
            label: SizedBox(
              width: metrics.capWidth,
              child: const Align(
                alignment: Alignment.centerRight,
                child: Bone(width: 72, height: 10, uniRadius: 4),
              ),
            ),
          ),
        ],
        rows: [
          for (var i = 0; i < _rowCount; i++)
            DataRow(
              cells: [
                DataCell(
                  SizedBox(
                    width: metrics.nameWidth,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Bone.circle(size: avatarRadius * 2),
                        SizedBox(width: gap),
                        SizedBox(
                          width: textWidth,
                          child: const Column(
                            mainAxisSize: .min,
                            mainAxisAlignment: .center,
                            crossAxisAlignment: .start,
                            children: [
                              Bone(width: 72, height: 12, uniRadius: 4),
                              SizedBox(height: 4),
                              Bone(width: 40, height: 9, uniRadius: 4),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  SizedBox(
                    width: metrics.priceWidth,
                    child: const Align(
                      alignment: Alignment.centerRight,
                      child: Column(
                        mainAxisSize: .min,
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .end,
                        children: [
                          Bone(width: 62, height: 12, uniRadius: 4),
                          SizedBox(height: 4),
                          Bone(width: 42, height: 9, uniRadius: 4),
                        ],
                      ),
                    ),
                  ),
                ),
                DataCell(
                  SizedBox(
                    width: metrics.capWidth,
                    child: const Align(
                      alignment: Alignment.centerRight,
                      child: Bone(width: 64, height: 12, uniRadius: 4),
                    ),
                  ),
                ),
              ],
            ),
        ],
        showCheckboxColumn: false,
        horizontalMargin: metrics.margin,
        columnSpacing: metrics.spacing,
        headingRowHeight: 40,
        dataRowMinHeight: 46,
        dataRowMaxHeight: 56,
        dividerThickness: 1,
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
