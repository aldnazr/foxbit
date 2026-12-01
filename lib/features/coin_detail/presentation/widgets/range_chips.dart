import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:material_ui/material_ui.dart';

class const RangeChips({
  super.key,
  required final List<String> ranges,
  required final String selected,
  required final ValueChanged<String> onSelected,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: .horizontal,
        child: Row(
          spacing: 8,
          children: [
            for (final range in ranges)
              _RangeChip(
                label: range,
                selected: selected == range,
                onTap: () => onSelected(range),
              ),
          ],
        ),
      ),
    );
  }
}

class const _RangeChip({
  required final String label,
  required final bool selected,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final accent = appAccentColor(context);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDesign.base;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: AnimatedContainer(
        duration: duration,
        curve: AppDesign.curve,
        constraints: const BoxConstraints(minWidth: 48, minHeight: 36),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: selected
              ? accent.withValues(alpha: 0.18)
              : defaultContainer(context),
          borderRadius: BorderRadius.circular(AppDesign.full),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppDesign.full),
            splashColor: accent.withValues(alpha: 0.14),
            highlightColor: Colors.transparent,
            hoverColor: accent.withValues(alpha: 0.08),
            focusColor: accent.withValues(alpha: 0.16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    letterSpacing: -0.15,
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
