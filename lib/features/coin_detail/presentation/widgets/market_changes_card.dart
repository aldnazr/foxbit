import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/shared/widgets/null_text.dart';
import 'package:material_ui/material_ui.dart';

class const MarketChangesCard({
  super.key,
  required final Map<String, double?> changes,
  required final Color positive,
  required final Color negative,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: .circular(AppDesign.r10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
        child: Row(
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
        ),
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
            fontWeight: .w600,
            letterSpacing: -0.1,
          ),
        ),
        const SizedBox(
          width: double.infinity,
          height: 16,
          child: Divider(thickness: 0.8),
        ),
        value == null
            ? const NullText(text: '—', isShrink: false)
            : Text(
                Formatter.formatPercent(value),
                overflow: .ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  letterSpacing: -0.1,
                  color: value >= 0 ? positive : negative,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ],
    );
  }
}
