import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/portofolio/application/portofolio_controller.dart';
import 'package:foxbit/features/settings/application/balance_visibility_controller.dart';
import 'package:foxbit/features/settings/application/currency_controller.dart';
import 'package:foxbit/shared/widgets/press_dim.dart';
import 'package:foxbit/shared/widgets/price_change_icon.dart';
import 'package:foxbit/shared/widgets/shrink_to_fit_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class const PortfolioHeroCard({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(currencyControllerProvider);
    final hideBalance = ref.watch(balanceVisibilityControllerProvider);
    final summaryAsync = ref.watch(portfolioSummaryProvider(currency));
    final summary = summaryAsync.value;

    final hairline = Theme.of(context).colorScheme.outline;
    final accent = appAccentColor(context);

    final series = summary?.sparklineSeries ?? <List<num>>[];

    final value = summary?.totalValue ?? 0.0;
    final change = summary?.change24h;

    return Skeletonizer(
      enabled: summaryAsync.isLoading,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 4, 20, 0),
        padding: const EdgeInsets.fromLTRB(20, 18, 16, 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppDesign.r24),
          border: Border.all(color: hairline),
        ),
        child: Row(
          spacing: 16,
          children: [
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      Text(
                        'TOTAL PORTFOLIO',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          color: defaultTertiaryColor(context),
                        ),
                      ),
                      summaryAsync.isLoading
                          ? const Bone(width: 16, height: 16, uniRadius: 8)
                          : SvgPicture.asset(
                              hideBalance
                                  ? 'assets/icons/visibility_off.svg'
                                  : 'assets/icons/visibility_on.svg',
                              width: 16,
                              height: 16,
                              colorFilter: ColorFilter.mode(
                                defaultTertiaryColor(context),
                                BlendMode.srcIn,
                              ),
                              excludeFromSemantics: true,
                            ),
                    ],
                  ),
                  PressDim(
                    onTap: () => ref
                        .read(balanceVisibilityControllerProvider.notifier)
                        .toggle(),
                    borderRadius: BorderRadius.circular(AppDesign.r8),
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: ShrinkToFitText(
                      text: hideBalance
                          ? '••••••••'
                          : Formatter.formatCurrency(value, currency: currency),
                      style: TextStyle(
                        fontFamily: 'SFPro',
                        fontSize: 30,
                        fontWeight: .w800,
                        letterSpacing: -1,
                        color: defaultTitleColor(context),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  if (change != null) ...[
                    const SizedBox(height: 10),
                    PriceChangeIcon(
                      change > 0,
                      label: Formatter.formatPercent(change),
                      fontSize: 14,
                      iconSIze: 15,
                    ),
                  ],
                ],
              ),
            ),

            if (series.isNotEmpty)
              Expanded(
                flex: 4,
                child: _AggregatedSparkline(series: series, accent: accent),
              )
            else if (summaryAsync.isLoading)
              const Expanded(
                flex: 4,
                child: Bone(height: 72, uniRadius: AppDesign.r16),
              ),
          ],
        ),
      ),
    );
  }
}

class _AggregatedSparkline extends StatelessWidget {
  final List<List<num>> series;
  final Color accent;

  const _AggregatedSparkline({required this.series, required this.accent});

  @override
  Widget build(BuildContext context) {
    if (series.isEmpty) return const SizedBox.shrink();
    final minLength = series.fold<int>(
      series.first.isEmpty ? 0 : series.first.length,
      (min, s) => s.length < min ? s.length : min,
    );
    if (minLength == 0) return const SizedBox.shrink();
    final points = List.generate(
      minLength,
      (i) => series.fold<double>(0, (sum, s) => sum + s[i].toDouble()),
    );
    const stride = 4;
    final spots = <FlSpot>[
      for (var i = 0; i < points.length; i += stride)
        FlSpot((i ~/ stride).toDouble(), points[i]),
    ];

    return SizedBox(
      height: 72,
      child: LineChart(
        LineChartData(
          minX: spots.first.x,
          maxX: spots.last.x,
          lineTouchData: const LineTouchData(enabled: false),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: const FlTitlesData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 2,
              color: accent,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [accent.withValues(alpha: 0.25), Colors.transparent],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
