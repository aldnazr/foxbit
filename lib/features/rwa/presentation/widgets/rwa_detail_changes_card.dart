import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/rwa/presentation/widgets/rwa_widgets.dart';
import 'package:foxbit/shared/models/rwa_models.dart';

class RwaDetailChangesCard extends StatelessWidget {
  final RwaTokenizedMarketData data;

  const RwaDetailChangesCard({super.key, required this.data});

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
