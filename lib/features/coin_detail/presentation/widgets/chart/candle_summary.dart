import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/shared/models/candle_point.dart';
import 'package:material_ui/material_ui.dart';

class const CandleSummary({
  super.key,
  required final CandlePoint candle,
  required final DisplayCurrency currency,
  required final Color upColor,
  required final Color downColor,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final valueColor = candle.isUp ? upColor : downColor;
    final entries = [
      ('Open', candle.open),
      ('High', candle.high),
      ('Close', candle.close),
      ('Low', candle.low),
    ];

    Widget buildCell((String, dynamic) entry) {
      final (label, value) = entry;
      return Expanded(
        child: _SummaryCell(
          label: label,
          value: Formatter.formatCurrency(value, currency: currency),
          valueColor: valueColor,
        ),
      );
    }

    return Padding(
      padding: const .symmetric(vertical: 2.0),
      child: Column(
        mainAxisSize: .min,
        spacing: 10,
        children: [
          Row(children: [buildCell(entries[0]), buildCell(entries[1])]),
          Row(children: [buildCell(entries[2]), buildCell(entries[3])]),
        ],
      ),
    );
  }
}

class _SummaryCell extends StatelessWidget {
  const _SummaryCell({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      spacing: 8,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: defaultSecondaryColor(context),
          ),
        ),
        Text(
          value,
          maxLines: 1,
          overflow: .ellipsis,
          style: TextStyle(
            fontSize: 14,
            fontWeight: .w600,
            letterSpacing: -0.3,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
