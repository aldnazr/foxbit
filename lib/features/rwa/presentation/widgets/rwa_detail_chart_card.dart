import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/domain/rwa_fx.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';

class RwaDetailChartCard extends StatelessWidget {
  final List<double> prices;
  final RwaFx fx;
  final Color color;

  const RwaDetailChartCard({
    super.key,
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
