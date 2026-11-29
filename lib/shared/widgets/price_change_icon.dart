import 'package:flutter_svg/svg.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:material_ui/material_ui.dart';

class const PriceChangeIcon(
  final bool isPositive, {
  super.key,
  final String? label,
  final double? fontSize,
  final double? letterSpacing,
  final FontWeight? fontWeight,
  final double iconSIze = 14,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final color = isPositive ? positiveColor(context) : negativeColor(context);
    return Row(
      mainAxisSize: .min,
      spacing: 1,
      children: [
        SvgPicture.asset(
          isPositive
              ? 'assets/icons/trend_up.svg'
              : 'assets/icons/trend_down.svg',
          width: iconSIze,
          height: iconSIze,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
        if (label != null)
          Text(
            label!,
            style: TextStyle(
              fontSize: fontSize ?? 13,
              fontWeight: fontWeight ?? .w600,
              color: color,
              letterSpacing: letterSpacing ?? -0.3,
            ),
          ),
      ],
    );
  }
}
