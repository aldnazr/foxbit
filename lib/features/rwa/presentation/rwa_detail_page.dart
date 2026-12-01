import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/application/rwa_providers.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_token_card.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';
import 'package:foxbit/shared/widgets/default_appbar.dart';
import 'package:foxbit/shared/widgets/error_handler.dart';
import 'package:foxbit/shared/widgets/price_change_icon.dart';

class RwaDetailPage extends ConsumerWidget {
  final String id;

  const RwaDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(rwaDetailProvider(id));
    final fx = ref.watch(rwaFxProvider).value;

    Future<void> refresh() async {
      ref.invalidate(rwaDetailProvider(id));
      await ref
          .read(rwaDetailProvider(id).future)
          .then<void>((_) {}, onError: (_) {});
    }

    return Scaffold(
      appBar: DefaultAppbar(title: detailAsync.value?.name ?? 'Detail RWA'),
      body: detailAsync.when(
        loading: () => const RwaPageSkeleton(),
        error: (e, _) => ErrorHandler(
          errorText: e.toString(),
          onPressed: () => ref.invalidate(rwaDetailProvider(id)),
        ),
        data: (detail) => fx == null
            ? const RwaPageSkeleton()
            : RefreshIndicator(
                onRefresh: refresh,
                child: _DetailBody(detail: detail, fx: fx),
              ),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final RwaDetail detail;
  final RwaFx fx;

  const _DetailBody({required this.detail, required this.fx});

  @override
  Widget build(BuildContext context) {
    final data = detail.tokenizedMarketData;
    final perps = detail.perpsMarketData;
    final tokens = detail.tokens ?? const <RwaToken>[];
    final spark = data?.sparklineIn7d?.price ?? const <double>[];
    final chartColor = spark.length > 1 && spark.first > spark.last
        ? negativeColor(context)
        : positiveColor(context);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.viewPaddingOf(context).bottom + 24,
      ),
      children: [
        _Hero(detail: detail, fx: fx),
        const SizedBox(height: 20),
        if (data == null)
          const RwaMessageCard(
            icon: Icons.search_off,
            title: 'Belum ada data pasar token',
            body:
                'CoinGecko hanya menyediakan harga dan kapitalisasi pasar '
                'untuk RWA yang sudah ditokenisasi.',
          )
        else ...[
          if (spark.length > 1) ...[
            _ChartCard(prices: spark, fx: fx, color: chartColor),
            const SizedBox(height: 12),
          ],
          _MarketCard(data: data, fx: fx),
          const SizedBox(height: 12),
          _ChangesCard(data: data),
        ],
        if (perps != null &&
            (perps.volume24h != null || perps.openInterest24h != null)) ...[
          const SizedBox(height: 12),
          _PerpsCard(perps: perps, fx: fx),
        ],
        if (tokens.isNotEmpty) ...[
          const SizedBox(height: 24),
          RwaSectionLabel('TOKEN (${tokens.length})'),
          const SizedBox(height: 12),
          for (final token in tokens)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RwaTokenCard(token: token, fx: fx),
            ),
        ],
        const SizedBox(height: 16),
        RwaFooterNote(updatedAt: detail.lastUpdated, fx: fx),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  final RwaDetail detail;
  final RwaFx fx;

  const _Hero({required this.detail, required this.fx});

  @override
  Widget build(BuildContext context) {
    final data = detail.tokenizedMarketData;
    final price = data?.currentPrice;
    final change = data?.priceChangePercentage24h;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            RwaAvatar(
              label: detail.name,
              imageUrl: detail.image.small,
              radius: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    detail.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        detail.symbol.toUpperCase(),
                        style: TextStyle(
                          fontSize: 13,
                          letterSpacing: 0.5,
                          color: defaultSecondaryColor(context),
                        ),
                      ),
                      const SizedBox(width: 8),
                      RwaTypeTag(type: detail.assetType),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (price != null) ...[
          const SizedBox(height: 20),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              fx.format(price),
              style: TextStyle(
                fontFamily: 'SFPro',
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                color: defaultTitleColor(context),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          if (change != null)
            Row(
              children: [
                PriceChangeIcon(
                  change > 0,
                  label: Formatter.formatPercent(change),
                ),
                const SizedBox(width: 6),
                Text(
                  '(24H)',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: defaultSecondaryColor(context),
                  ),
                ),
              ],
            ),
        ],
      ],
    );
  }
}

class _ChartCard extends StatelessWidget {
  final List<double> prices;
  final RwaFx fx;
  final Color color;

  const _ChartCard({
    required this.prices,
    required this.fx,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    var low = prices.first;
    var high = prices.first;
    for (final p in prices) {
      low = math.min(low, p);
      high = math.max(high, p);
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RwaSectionLabel('HARGA TOKEN 7 HARI'),
            const SizedBox(height: 16),
            Semantics(
              label:
                  'Grafik harga token 7 hari, terendah ${fx.format(low)}, '
                  'tertinggi ${fx.format(high)}',
              child: ExcludeSemantics(
                child: RwaSparkline(
                  prices: prices,
                  color: color,
                  height: 120,
                  stride: 2,
                  filled: true,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _Extreme(label: 'Terendah', value: fx.format(low)),
                _Extreme(
                  label: 'Tertinggi',
                  value: fx.format(high),
                  alignEnd: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Extreme extends StatelessWidget {
  final String label;
  final String value;
  final bool alignEnd;

  const _Extreme({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: defaultSecondaryColor(context),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _MarketCard extends StatelessWidget {
  final RwaTokenizedMarketData data;
  final RwaFx fx;

  const _MarketCard({required this.data, required this.fx});

  String _compact(double? value) => value == null ? '--' : fx.compact(value);

  String _full(double? value) => value == null ? '--' : fx.format(value);

  @override
  Widget build(BuildContext context) {
    final capChange = data.marketCapChangePercentage24h;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RwaSectionLabel('PASAR TOKEN'),
            const SizedBox(height: 12),
            RwaStatRow(
              label: 'Kapitalisasi pasar',
              value: _compact(data.marketCap),
              trailing: capChange == null ? null : RwaPercentText(capChange),
            ),
            const SizedBox(height: 12),
            RwaStatRow(label: 'Volume 24j', value: _compact(data.totalVolume)),
            const SizedBox(height: 12),
            RwaStatRow(label: 'Tertinggi 24j', value: _full(data.high24h)),
            const SizedBox(height: 12),
            RwaStatRow(label: 'Terendah 24j', value: _full(data.low24h)),
          ],
        ),
      ),
    );
  }
}

class _ChangesCard extends StatelessWidget {
  final RwaTokenizedMarketData data;

  const _ChangesCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final entries = <(String, double?)>[
      ('1H', data.priceChangePercentage1hInCurrency),
      (
        '24H',
        data.priceChangePercentage24hInCurrency ??
            data.priceChangePercentage24h,
      ),
      ('7D', data.priceChangePercentage7dInCurrency),
      ('14D', data.priceChangePercentage14dInCurrency),
      ('30D', data.priceChangePercentage30dInCurrency),
      ('200D', data.priceChangePercentage200dInCurrency),
      ('1Y', data.priceChangePercentage1yInCurrency),
    ];
    if (entries.every((e) => e.$2 == null)) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RwaSectionLabel('PERUBAHAN HARGA'),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                const gap = 12.0;
                final cell = (constraints.maxWidth - gap * 3) / 4;
                return Wrap(
                  spacing: gap,
                  runSpacing: 16,
                  children: [
                    for (final (label, value) in entries)
                      SizedBox(
                        width: cell,
                        child: _ChangeCell(label: label, value: value),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ChangeCell extends StatelessWidget {
  final String label;
  final double? value;

  const _ChangeCell({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final v = value;
    final color = v == null
        ? defaultSecondaryColor(context)
        : (v >= 0 ? positiveColor(context) : negativeColor(context));
    final text = v == null
        ? '--'
        : '${v >= 0 ? '+' : '-'}${Formatter.formatPercent(v)}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: defaultSecondaryColor(context),
          ),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class _PerpsCard extends StatelessWidget {
  final RwaPerpsMarketData perps;
  final RwaFx fx;

  const _PerpsCard({required this.perps, required this.fx});

  @override
  Widget build(BuildContext context) {
    final volume = perps.volume24h;
    final openInterest = perps.openInterest24h;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const RwaSectionLabel('PASAR PERPETUAL'),
            const SizedBox(height: 12),
            if (volume != null)
              RwaStatRow(label: 'Volume 24j', value: fx.compact(volume)),
            if (volume != null && openInterest != null)
              const SizedBox(height: 12),
            if (openInterest != null)
              RwaStatRow(
                label: 'Open interest 24j',
                value: fx.compact(openInterest),
              ),
          ],
        ),
      ),
    );
  }
}
