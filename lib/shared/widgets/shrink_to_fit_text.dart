import 'package:material_ui/material_ui.dart';

class const ShrinkToFitText({
  super.key,
  required final String text,
  required final TextStyle style,
  final double minFontSize = 14,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final maxFontSize = style.fontSize ?? 14;

    return LayoutBuilder(
      builder: (context, constraints) {
        final fontSize = _fitFontSize(
          context,
          constraints.maxWidth,
          maxFontSize,
        );

        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: style.copyWith(fontSize: fontSize),
          ),
        );
      },
    );
  }

  double _fitFontSize(BuildContext context, double maxWidth, double maxSize) {
    if (!maxWidth.isFinite) return maxSize;

    final textScaler = MediaQuery.textScalerOf(context);
    final textDirection = Directionality.of(context);

    double measure(double size) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: style.copyWith(fontSize: size),
        ),
        maxLines: 1,
        textDirection: textDirection,
        textScaler: textScaler,
      )..layout(); // tanpa maxWidth → lebar natural satu baris
      final width = painter.width;
      painter.dispose();
      return width;
    }

    if (measure(maxSize) <= maxWidth) return maxSize;
    if (measure(minFontSize) > maxWidth) return minFontSize;

    var lo = minFontSize;
    var hi = maxSize;
    while (hi - lo > 0.5) {
      final mid = (lo + hi) / 2;
      if (measure(mid) <= maxWidth) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    return lo;
  }
}
