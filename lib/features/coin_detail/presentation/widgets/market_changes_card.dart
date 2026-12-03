import 'package:flutter/foundation.dart';
import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/chart/candle_summary.dart';
import 'package:foxbit/shared/models/candle_point.dart';
import 'package:foxbit/shared/widgets/null_text.dart';
import 'package:material_ui/material_ui.dart';

class const MarketChangesCard({
  super.key,
  required final Map<String, double?> changes,
  required final Color positive,
  required final Color negative,
  required final DisplayCurrency currency,
  final List<CandlePoint>? candles,
  final ValueListenable<CandlePoint?>? candleScrub,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final candles = this.candles;
    final candleScrub = this.candleScrub;

    final changesRow = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final entry in changes.entries)
          Expanded(
            child: _MarketChangeCell(
              label: entry.key.toUpperCase(),
              change: entry.value,
              positive: positive,
              negative: negative,
            ),
          ),
      ],
    );

    return Card(
      shape: RoundedRectangleBorder(borderRadius: .circular(AppDesign.r10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
        child: candles != null && candles.length >= 2 && candleScrub != null
            ? ValueListenableBuilder(
                valueListenable: candleScrub,
                builder: (context, scrub, _) => scrub == null
                    ? changesRow
                    : CandleSummary(
                        candle: scrub,
                        currency: currency,
                        upColor: positive,
                        downColor: negative,
                      ),
              )
            : changesRow,
      ),
    );
  }
}

class const _MarketChangeCell({
  required final String label,
  required final double? change,
  required final Color positive,
  required final Color negative,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final value = change;
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            letterSpacing: -0.2,
            fontWeight: .w600,
          ),
        ),
        const SizedBox(
          width: double.infinity,
          height: 16,
          child: Divider(thickness: 0.8),
        ),
        value == null
            ? const NullText(text: '—', isShrink: false)
            : Padding(
                padding: const .symmetric(horizontal: 3),
                child: Text(
                  Formatter.formatPercent(value),
                  overflow: .ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    letterSpacing: -0.2,
                    color: value >= 0 ? positive : negative,
                    fontWeight: .w600,
                  ),
                ),
              ),
      ],
    );
  }
}
