import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';

String rwaTypeLabel(String raw) => switch (raw) {
  'stock' => 'Saham',
  'commodity' => 'Komoditas',
  'etf' => 'ETF',
  _ => rwaHumanize(raw),
};

/// `binance-smart-chain` menjadi `Binance Smart Chain`.
String rwaHumanize(String raw) => raw
    .split(RegExp(r'[-_\s]+'))
    .where((w) => w.isNotEmpty)
    .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
    .join(' ');

String rwaShortAddress(String address) {
  if (address.length <= 14) return address;
  final head = address.substring(0, 6);
  final tail = address.substring(address.length - 4);
  return '$head…$tail';
}

String rwaUpdatedLabel(DateTime time) =>
    DateFormat('d MMM yyyy, HH.mm', 'id_ID').format(time.toLocal());

/// Avatar dengan inisial sebagai cadangan, supaya logo yang gagal dimuat
/// tidak meninggalkan lingkaran kosong.
class RwaAvatar extends StatelessWidget {
  final String label;
  final String? imageUrl;
  final double radius;

  const RwaAvatar({
    super.key,
    required this.label,
    this.imageUrl,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    final url = imageUrl ?? '';
    final hasImage = url.isNotEmpty;
    final trimmed = label.trim();
    final initial = trimmed.isEmpty
        ? '?'
        : String.fromCharCode(trimmed.runes.first).toUpperCase();

    return CircleAvatar(
      radius: radius,
      backgroundColor: defaultContainer(context),
      foregroundImage: hasImage ? NetworkImage(url) : null,
      onForegroundImageError: hasImage ? (_, _) {} : null,
      child: Text(
        initial,
        style: TextStyle(
          fontSize: radius * 0.7,
          fontWeight: FontWeight.w700,
          color: defaultSecondaryColor(context),
        ),
      ),
    );
  }
}

class RwaTypeTag extends StatelessWidget {
  final String type;

  const RwaTypeTag({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: defaultContainer(context),
        borderRadius: BorderRadius.circular(AppDesign.r8),
      ),
      child: Text(
        rwaTypeLabel(type),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: defaultSecondaryColor(context),
        ),
      ),
    );
  }
}

/// Grafik garis kecil dari data sparkline 7 hari (per jam).
class RwaSparkline extends StatelessWidget {
  final List<double> prices;
  final Color color;
  final double width;
  final double height;
  final int stride;
  final bool filled;

  const RwaSparkline({
    super.key,
    required this.prices,
    required this.color,
    this.width = double.infinity,
    this.height = 28,
    this.stride = 6,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    if (prices.length < 2) return SizedBox(width: width, height: height);

    final last = prices.length - 1;
    final spots = <FlSpot>[
      for (var i = 0; i < last; i += stride) FlSpot(i.toDouble(), prices[i]),
      FlSpot(last.toDouble(), prices[last]),
    ];

    var low = prices.first;
    var high = prices.first;
    for (final p in prices) {
      low = math.min(low, p);
      high = math.max(high, p);
    }
    final pad = high > low ? (high - low) * 0.12 : high.abs() * 0.12 + 1;

    return SizedBox(
      width: width,
      height: height,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: last.toDouble(),
          minY: low - pad,
          maxY: high + pad,
          lineTouchData: const LineTouchData(enabled: false),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: const FlTitlesData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              preventCurveOverShooting: true,
              barWidth: filled ? 2 : 1.5,
              color: color,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: filled,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [color.withValues(alpha: 0.25), Colors.transparent],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kartu untuk keadaan kosong atau informasi, dengan satu aksi opsional.
class RwaMessageCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  const RwaMessageCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final outline = theme.colorScheme.outline;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: defaultContainer(context),
        borderRadius: BorderRadius.circular(AppDesign.r24),
        border: Border.all(color: outline),
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.colorScheme.surface,
              border: Border.all(color: outline),
            ),
            child: Icon(icon, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 20),
            FilledButton(
              onPressed: onAction,
              style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}

class RwaSectionLabel extends StatelessWidget {
  final String text;

  const RwaSectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: defaultSecondaryColor(context),
      ),
    );
  }
}

class RwaStatRow extends StatelessWidget {
  final String label;
  final String value;
  final Widget? trailing;

  const RwaStatRow({
    super.key,
    required this.label,
    required this.value,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
        const SizedBox(width: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 8), trailing!],
          ],
        ),
      ],
    );
  }
}

class RwaPercentText extends StatelessWidget {
  final double value;

  const RwaPercentText(this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    final positive = value >= 0;
    return Text(
      '${positive ? '+' : ''}${value.toStringAsFixed(2)}%',
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: positive ? positiveColor(context) : negativeColor(context),
      ),
    );
  }
}

class RwaFooterNote extends StatelessWidget {
  final DateTime updatedAt;
  final RwaFx fx;

  const RwaFooterNote({super.key, required this.updatedAt, required this.fx});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 11,
      height: 1.4,
      color: defaultSecondaryColor(context),
    );

    return Column(
      children: [
        Text(
          'Data: CoinGecko. Diperbarui ${rwaUpdatedLabel(updatedAt)}',
          textAlign: TextAlign.center,
          style: style,
        ),
        if (fx.isConverted) ...[
          const SizedBox(height: 4),
          Text(
            'Nilai asli dalam USD, dikonversi ke ${fx.currency.label} '
            'dengan kurs saat ini.',
            textAlign: TextAlign.center,
            style: style,
          ),
        ],
      ],
    );
  }
}

/// Kerangka pemuatan halaman detail penerbit RWA. Susunannya mengikuti isi
/// halaman sebenarnya: kartu statistik pasar, daftar token, lalu catatan
/// pembaruan.
class RwaPageSkeleton extends StatelessWidget {
  const RwaPageSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      container: true,
      label: 'Memuat data RWA',
      child: Skeletonizer.zone(
        effect: reduceMotion
            ? SolidColorEffect(
                color: AppDesign.surfaceAlt(Theme.of(context).brightness),
              )
            : null,
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            MediaQuery.viewPaddingOf(context).bottom + 24,
          ),
          children: const [
            _IssuerStatsCard(),
            SizedBox(height: 24),
            Bone.text(fontSize: 11, width: 140),
            SizedBox(height: 12),
            _IssuerTokenCard(),
            SizedBox(height: 8),
            _IssuerTokenCard(),
            SizedBox(height: 16),
            Center(child: Bone.text(fontSize: 11, width: 232)),
            SizedBox(height: 4),
            Center(child: Bone.text(fontSize: 11, width: 264)),
          ],
        ),
      ),
    );
  }
}

class _IssuerStatsCard extends StatelessWidget {
  const _IssuerStatsCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone.text(fontSize: 11, width: 136),
            SizedBox(height: 12),
            _IssuerStatRow(labelWidth: 148, valueWidth: 64, showTrailing: true),
            SizedBox(height: 12),
            _IssuerStatRow(labelWidth: 78, valueWidth: 56),
          ],
        ),
      ),
    );
  }
}

class _IssuerStatRow extends StatelessWidget {
  final double labelWidth;
  final double valueWidth;
  final bool showTrailing;

  const _IssuerStatRow({
    required this.labelWidth,
    required this.valueWidth,
    this.showTrailing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(child: Bone.text(fontSize: 14, width: labelWidth)),
        const SizedBox(width: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Bone.text(fontSize: 14, width: valueWidth),
            if (showTrailing) ...[
              const SizedBox(width: 8),
              const Bone.text(fontSize: 13, width: 48),
            ],
          ],
        ),
      ],
    );
  }
}

class _IssuerTokenCard extends StatelessWidget {
  const _IssuerTokenCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 16, 12, 16),
        child: Row(
          children: [
            Bone.circle(size: 36),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Bone.text(fontSize: 14, width: 120),
                  SizedBox(height: 2),
                  Bone.text(fontSize: 12, width: 48),
                ],
              ),
            ),
            Bone.icon(size: 24),
          ],
        ),
      ),
    );
  }
}
