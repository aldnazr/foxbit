import 'dart:async';

import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/shared/widgets/shrink_to_fit_text.dart';
import 'package:material_ui/material_ui.dart';

class const LivePriceText({
  super.key,
  required final num price,
  required final num? livePrice,
  required final bool isLive,
  required final DisplayCurrency currency,
  required final TextStyle style,
}) extends StatefulWidget {
  @override
  State<LivePriceText> createState() => _LivePriceTextState();
}

class _LivePriceTextState extends State<LivePriceText> {
  static const _hold = Duration(milliseconds: 1200);

  Color? _flashColor;
  Timer? _holdTimer;

  @override
  void didUpdateWidget(LivePriceText oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.currency != oldWidget.currency) {
      _clearFlash();
      return;
    }

    if (!widget.isLive) {
      _clearFlash();
      return;
    }

    final oldPrice = oldWidget.livePrice;
    final livePrice = widget.livePrice;
    if (oldPrice == null || livePrice == null) return;

    final oldFormatted = Formatter.formatCurrency(
      oldPrice,
      currency: widget.currency,
    );
    final formatted = Formatter.formatCurrency(
      livePrice,
      currency: widget.currency,
    );
    if (oldFormatted == formatted) return;

    _flashColor = livePrice > oldPrice
        ? positiveColor(context)
        : negativeColor(context);
    _holdTimer?.cancel();
    _holdTimer = Timer(_hold, () {
      if (!mounted) return;
      setState(() => _flashColor = null);
    });
  }

  void _clearFlash() {
    _flashColor = null;
    _holdTimer?.cancel();
    _holdTimer = null;
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDesign.base;

    return AnimatedDefaultTextStyle(
      duration: duration,
      curve: AppDesign.curve,
      style: widget.style.copyWith(
        color: _flashColor ?? defaultTitleColor(context),
      ),
      maxLines: 1,
      child: ShrinkToFitText(
        text: Formatter.formatCurrency(widget.price, currency: widget.currency),
        style: widget.style,
      ),
    );
  }
}
