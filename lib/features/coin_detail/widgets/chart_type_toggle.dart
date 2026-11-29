import 'package:foxbit/core/utils/util.dart';
import 'package:material_ui/material_ui.dart';

enum ChartType(final String label, final IconData icon) {
  line('Grafik garis', Icons.show_chart),
  candle('Grafik candlestick', Icons.candlestick_chart),
}

/// Pilihan tampilan chart: garis atau candlestick.
class const ChartTypeToggle({
  super.key,
  required final ChartType selected,
  required final ValueChanged<ChartType> onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: theme.colorScheme.outline.withAlpha(36),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final type in ChartType.values)
            _ChartTypeButton(
              type: type,
              selected: type == selected,
              onTap: () => onChanged(type),
            ),
        ],
      ),
    );
  }
}

class const _ChartTypeButton({
  required final ChartType type,
  required final bool selected,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final accent = appAccentColor(context);
    final radius = BorderRadius.circular(8);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      button: true,
      selected: selected,
      label: type.label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          splashColor: accent.withValues(alpha: 0.14),
          highlightColor: Colors.transparent,
          hoverColor: accent.withValues(alpha: 0.08),
          focusColor: accent.withValues(alpha: 0.16),
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: AnimatedContainer(
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 150),
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: selected
                      ? accent.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: radius,
                ),
                child: Icon(
                  type.icon,
                  size: 18,
                  color: selected ? accent : defaultSecondaryColor(context),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
