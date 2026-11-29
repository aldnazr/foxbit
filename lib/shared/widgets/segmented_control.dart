import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:material_ui/material_ui.dart';

/// Compact segmented control untuk pilihan tunggal dari daftar nilai.
class const SegmentedControl<T>({
  super.key,
  required final List<T> values,
  required final T selected,
  required final ValueChanged<T> onChanged,
  required final String Function(T value) labelOf,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.outline.withAlpha(36),
        borderRadius: BorderRadius.circular(AppDesign.r10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final value in values)
            _SegmentButton(
              label: labelOf(value),
              selected: value == selected,
              onTap: () => onChanged(value),
            ),
        ],
      ),
    );
  }
}

class const _SegmentButton({
  required final String label,
  required final bool selected,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final accent = appAccentColor(context);
    final radius = BorderRadius.circular(AppDesign.r8);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDesign.fast;

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: .transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          splashColor: accent.withValues(alpha: 0.14),
          highlightColor: Colors.transparent,
          hoverColor: accent.withValues(alpha: 0.08),
          focusColor: accent.withValues(alpha: 0.16),
          child: SizedBox(
            height: 32,
            child: Center(
              child: AnimatedContainer(
                duration: duration,
                height: 30,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected
                      ? accent.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: radius,
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? .w700 : .w500,
                    color: selected
                        ? defaultTitleColor(context)
                        : defaultSecondaryColor(context),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
