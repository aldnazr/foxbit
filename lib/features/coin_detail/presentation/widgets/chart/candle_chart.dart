import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/formatter.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/chart/chart_core.dart';
import 'package:foxbit/shared/models/candle_point.dart';
import 'package:material_ui/material_ui.dart';

/// Chart candlestick (OHLC) dengan label sumbu-Y mengambang di atas candle.
///
/// Mengisi seluruh ruang yang diberikan, jadi bungkus dengan SizedBox atau
/// AspectRatio. [onScrub] dipanggil dengan candle terdekat saat jari menahan
/// lalu menggeser di atas chart, dan dengan null saat jari dilepas.
class const CandleChart({
  super.key,
  required final List<CandlePoint> candles,
  required final DisplayCurrency currency,
  required final Color upColor,
  required final Color downColor,
  final ValueChanged<CandlePoint?>? onScrub,
}) extends StatefulWidget {
  @override
  State<CandleChart> createState() => _CandleChartState();
}

class _CandleChartState extends State<CandleChart> {
  final ValueNotifier<int?> _hover = ValueNotifier<int?>(null);
  late ChartScale _scale = _scaleOf(widget.candles);

  @override
  void didUpdateWidget(CandleChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.candles, widget.candles)) {
      _scale = _scaleOf(widget.candles);
      _hover.value = null;
    }
  }

  @override
  void dispose() {
    _hover.dispose();
    super.dispose();
  }

  void _scrubTo(double dx, double width) {
    final candles = widget.candles;
    if (candles.length < 2 || width <= 0) return;
    final padding = _CandleMetrics.of(width, candles.length).padding;
    final fraction = (dx - padding) / math.max(1, width - 2 * padding);
    final index = _scale.nearestIndex(
      candles.length,
      (i) => candles[i].time,
      fraction,
    );
    if (index == _hover.value) return;
    _hover.value = index;
    widget.onScrub?.call(candles[index]);
  }

  void _endScrub() {
    if (_hover.value == null) return;
    _hover.value = null;
    widget.onScrub?.call(null);
  }

  @override
  Widget build(BuildContext context) {
    final palette = resolveChartPalette(context);

    return Semantics(
      label:
          'Grafik candlestick, terendah '
          '${Formatter.formatCurrency(_scale.min, currency: widget.currency)}, '
          'tertinggi '
          '${Formatter.formatCurrency(_scale.max, currency: widget.currency)}. '
          'Tahan lalu geser untuk melihat open, high, low, dan close per waktu.',
      child: ChartScrubDetector(
        onScrub: _scrubTo,
        onEnd: _endScrub,
        // Candle dan crosshair di lapisan terpisah, jadi geser jari tidak menggambar ulang candle.
        child: Stack(
          fit: StackFit.expand,
          children: [
            RepaintBoundary(
              child: CustomPaint(
                painter: _CandlePainter(
                  candles: widget.candles,
                  scale: _scale,
                  palette: palette,
                  currency: widget.currency,
                  upColor: widget.upColor,
                  downColor: widget.downColor,
                ),
              ),
            ),
            CustomPaint(
              painter: _CandleCrosshairPainter(
                hover: _hover,
                candles: widget.candles,
                scale: _scale,
                palette: palette,
                upColor: widget.upColor,
                downColor: widget.downColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

ChartScale _scaleOf(List<CandlePoint> candles) {
  var low = double.infinity;
  var high = double.negativeInfinity;
  for (final candle in candles) {
    low = math.min(low, candle.low);
    high = math.max(high, candle.high);
  }
  return ChartScale.from(
    count: candles.length,
    timeAt: (index) => candles[index].time,
    low: low,
    high: high,
  );
}

/// Lebar badan candle dan jarak aman di tepi, dihitung dari lebar chart.
class const _CandleMetrics(final double body, final double padding) {
  factory _CandleMetrics.of(double width, int count) {
    final slot = width / math.max(count, 1);
    final body = clampValue(slot * 0.68, 1.2, 14);
    return _CandleMetrics(body, body / 2 + 1);
  }
}

class _CandlePainter({
  required final List<CandlePoint> candles,
  required final ChartScale scale,
  required final ChartPalette palette,
  required final DisplayCurrency currency,
  required final Color upColor,
  required final Color downColor,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    if (candles.length < 2) return;
    final metrics = _CandleMetrics.of(size.width, candles.length);
    final geometry = ChartGeometry(
      scale,
      size,
      horizontalPadding: metrics.padding,
    );

    paintGrid(canvas, size, geometry, scale, palette);

    final upPaint = Paint()
      ..color = upColor
      ..strokeWidth = 1.2;
    final downPaint = Paint()
      ..color = downColor
      ..strokeWidth = 1.2;
    final half = metrics.body / 2;

    for (final candle in candles) {
      final candlePaint = candle.isUp ? upPaint : downPaint;
      final x = geometry.xOfTime(candle.time);
      canvas.drawLine(
        Offset(x, geometry.yOf(candle.high)),
        Offset(x, geometry.yOf(candle.low)),
        candlePaint,
      );

      final yOpen = geometry.yOf(candle.open);
      final yClose = geometry.yOf(candle.close);
      final top = math.min(yOpen, yClose);
      final bottom = math.max(math.max(yOpen, yClose), top + 1);
      canvas.drawRect(
        Rect.fromLTRB(x - half, top, x + half, bottom),
        candlePaint,
      );
    }

    paintPriceLabels(canvas, geometry, scale, palette, currency);
    paintTimeLabels(canvas, size, geometry, scale, palette);
  }

  @override
  bool shouldRepaint(_CandlePainter oldDelegate) =>
      !identical(oldDelegate.candles, candles) ||
      !identical(oldDelegate.scale, scale) ||
      oldDelegate.palette != palette ||
      oldDelegate.currency != currency ||
      oldDelegate.upColor != upColor ||
      oldDelegate.downColor != downColor;
}

class _CandleCrosshairPainter({
  required final ValueListenable<int?> hover,
  required final List<CandlePoint> candles,
  required final ChartScale scale,
  required final ChartPalette palette,
  required final Color upColor,
  required final Color downColor,
}) extends CustomPainter {
  this : super(repaint: hover);

  @override
  void paint(Canvas canvas, Size size) {
    final index = hover.value;
    if (index == null || candles.length < 2 || index >= candles.length) return;
    final metrics = _CandleMetrics.of(size.width, candles.length);
    final geometry = ChartGeometry(
      scale,
      size,
      horizontalPadding: metrics.padding,
    );
    final candle = candles[index];
    final x = geometry.xOfTime(candle.time);

    paintCrosshair(
      canvas,
      size,
      geometry,
      palette,
      x: x,
      dimFrom: x + metrics.body / 2 + 1,
      color: candle.isUp ? upColor : downColor,
    );
  }

  @override
  bool shouldRepaint(_CandleCrosshairPainter oldDelegate) =>
      !identical(oldDelegate.candles, candles) ||
      !identical(oldDelegate.scale, scale) ||
      oldDelegate.palette != palette ||
      oldDelegate.upColor != upColor ||
      oldDelegate.downColor != downColor;
}
