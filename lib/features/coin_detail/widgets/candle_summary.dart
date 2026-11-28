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
      ('O', candle.open),
      ('H', candle.high),
      ('L', candle.low),
      ('C', candle.close),
    ];

    return Row(
      children: [
        for (final (index, (label, value)) in entries.indexed) ...[
          if (index > 0) const SizedBox(width: 8),
          Expanded(
            child: _SummaryCell(
              label: label,
              value: Formatter.formatCurrency(value, currency: currency),
              valueColor: valueColor,
            ),
          ),
        ],
      ],
    );
  }
}

class const _SummaryCell({
  required final String label,
  required final String value,
  required final Color valueColor,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
