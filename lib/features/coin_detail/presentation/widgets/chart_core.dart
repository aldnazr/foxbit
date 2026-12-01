import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:foxbit/core/utils/display_currency.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:foxbit/features/coin_detail/presentation/widgets/chart_formatters.dart';
import 'package:material_ui/material_ui.dart';

const double chartTopPadding = 12;
const double chartAxisHeight = 30;

typedef ChartPalette = ({
  Color grid,
  Color muted,
  Color background,
  Color text,
});

typedef ScrubCallback = void Function(double dx, double width);

/// Warna chart diambil dari tema, sama seperti PriceChart.
ChartPalette resolveChartPalette(BuildContext context) {
  final theme = Theme.of(context);
  return (
    grid: theme.colorScheme.outline,
    muted: defaultSecondaryColor(context),
    background: theme.scaffoldBackgroundColor,
    text: defaultTitleColor(context),
  );
}

/// Menangkap tahan-lalu-geser di atas [child] dan melaporkan posisi jari.
class const ChartScrubDetector({
  super.key,
  required final Widget child,
  required final ScrubCallback onScrub,
  required final VoidCallback onEnd,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return RawGestureDetector(
          behavior: HitTestBehavior.opaque,
          gestures: <Type, GestureRecognizerFactory>{
            LongPressGestureRecognizer:
                GestureRecognizerFactoryWithHandlers<
                  LongPressGestureRecognizer
                >(
                  // Tahan 150 ms sebelum scrub, supaya swipe vertikal tetap menggulir halaman.
                  () => LongPressGestureRecognizer(
                    duration: const Duration(milliseconds: 150),
                  ),
                  (recognizer) {
                    recognizer
                      ..onLongPressStart = (details) {
                        HapticFeedback.selectionClick();
                        onScrub(details.localPosition.dx, width);
                      }
                      ..onLongPressMoveUpdate = (details) {
                        onScrub(details.localPosition.dx, width);
                      }
                      ..onLongPressEnd = (details) {
                        onEnd();
                      }
                      ..onLongPressCancel = onEnd;
                  },
                ),
          },
          child: child,
        );
      },
    );
  }
}

/// Skala sumbu yang dipakai bersama: rentang harga, rentang waktu, dan tick-nya.
class const ChartScale({
  required final double min,
  required final double max,
  required final int startMs,
  required final int spanMs,
  required final PriceTicks priceTicks,
  required final List<TimeTick> timeTicks,
}) {
  factory ChartScale.from({
    required int count,
    required DateTime Function(int index) timeAt,
    required double low,
    required double high,
  }) {
    if (count < 2) {
      return const ChartScale(
        min: 0,
        max: 1,
        startMs: 0,
        spanMs: 1,
        priceTicks: PriceTicks([], 1),
        timeTicks: [],
      );
    }

    var lo = low;
    var hi = high;
    // Harga datar butuh sedikit ruang, kalau tidak pembagian skala jadi nol.
    if (hi - lo < 1e-12) {
      final pad = lo.abs() * 0.005 + 1e-8;
      lo -= pad;
      hi += pad;
    }

    final start = timeAt(0);
    final end = timeAt(count - 1);
    return ChartScale(
      min: lo,
      max: hi,
      startMs: start.millisecondsSinceEpoch,
      spanMs: math.max(
        1,
        end.millisecondsSinceEpoch - start.millisecondsSinceEpoch,
      ),
      priceTicks: buildPriceTicks(lo, hi),
      timeTicks: buildTimeTicks(start, end),
    );
  }

  /// Indeks titik terdekat ke posisi [fraction] (0 sampai 1) di sumbu waktu.
  int nearestIndex(
    int count,
    DateTime Function(int index) timeAt,
    double fraction,
  ) {
    final target = startMs + clampValue(fraction, 0, 1) * spanMs;
    var lo = 0;
    var hi = count - 1;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (timeAt(mid).millisecondsSinceEpoch < target) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    if (lo > 0) {
      final before = timeAt(lo - 1).millisecondsSinceEpoch;
      final after = timeAt(lo).millisecondsSinceEpoch;
      if (target - before <= after - target) lo--;
    }
    return lo;
  }
}

/// Area gambar: [horizontalPadding] menyisakan ruang di tepi kiri dan kanan.
class ChartGeometry(
  final ChartScale scale,
  Size size, {
  double horizontalPadding = 0,
}) {
  final Rect plot = Rect.fromLTRB(
    horizontalPadding,
    chartTopPadding,
    size.width - horizontalPadding,
    size.height - chartAxisHeight,
  );

  double xOfTime(DateTime time) =>
      plot.left +
      (time.millisecondsSinceEpoch - scale.startMs) / scale.spanMs * plot.width;

  double yOf(double price) =>
      plot.bottom - (price - scale.min) / (scale.max - scale.min) * plot.height;
}

void paintGrid(
  Canvas canvas,
  Size size,
  ChartGeometry geometry,
  ChartScale scale,
  ChartPalette palette,
) {
  final paint = Paint()
    ..color = palette.grid
    ..strokeWidth = 1;
  for (final value in scale.priceTicks.values) {
    final y = geometry.yOf(value);
    canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
  }
}

void paintPriceLabels(
  Canvas canvas,
  ChartGeometry geometry,
  ChartScale scale,
  ChartPalette palette,
  DisplayCurrency currency,
) {
  const fontSize = 11.0;
  final fillStyle = TextStyle(
    color: palette.muted,
    fontFamily: 'SFPro',
    fontSize: fontSize,
    fontWeight: FontWeight.w500,
  );
  // Halo tipis menjaga label tetap terbaca saat candle atau garis harga melewatinya.
  final haloStyle = TextStyle(
    fontFamily: 'SFPro',
    fontSize: fontSize,
    fontWeight: FontWeight.w500,
    foreground: Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round
      ..color = palette.background,
  );

  final ticks = scale.priceTicks;
  for (final value in ticks.values) {
    final text = formatAxisPrice(value, ticks.step, currency);
    final fill = layoutLabel(text, fillStyle);
    final halo = layoutLabel(text, haloStyle);
    final dy = clampValue(
      geometry.yOf(value) - fill.height / 2,
      0,
      geometry.plot.bottom - fill.height,
    );
    halo.paint(canvas, Offset(6, dy));
    fill.paint(canvas, Offset(6, dy));
  }
}

void paintTimeLabels(
  Canvas canvas,
  Size size,
  ChartGeometry geometry,
  ChartScale scale,
  ChartPalette palette,
) {
  final style = TextStyle(
    color: palette.muted,
    fontFamily: 'SFPro',
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );
  for (final tick in scale.timeTicks) {
    final painter = layoutLabel(formatTimeLabel(tick), style);
    final dx = clampValue(
      geometry.xOfTime(tick.time) - painter.width / 2,
      0,
      size.width - painter.width,
    );
    painter.paint(canvas, Offset(dx, geometry.plot.bottom + 10));
  }
}

/// Garis putus-putus vertikal di [x], area setelah [dimFrom] diredupkan, dan
/// titik penanda di [dotY] kalau diisi.
void paintCrosshair(
  Canvas canvas,
  Size size,
  ChartGeometry geometry,
  ChartPalette palette, {
  required double x,
  required double dimFrom,
  required Color color,
  double? dotY,
}) {
  final plot = geometry.plot;

  // Bagian setelah titik yang disentuh diredupkan, seperti di aplikasi CoinGecko.
  canvas.drawRect(
    Rect.fromLTRB(dimFrom, 0, size.width, plot.bottom + 1),
    Paint()..color = palette.background.withAlpha(178),
  );

  final dashPaint = Paint()
    ..color = color
    ..strokeWidth = 1.2;
  final bottom = plot.bottom + 6;
  for (var dy = plot.top; dy < bottom; dy += 6) {
    canvas.drawLine(
      Offset(x, dy),
      Offset(x, math.min(dy + 3, bottom)),
      dashPaint,
    );
  }

  if (dotY == null) return;
  final center = Offset(x, dotY);
  canvas.drawCircle(center, 6, Paint()..color = palette.background);
  canvas.drawCircle(
    center,
    6,
    Paint()
      ..color = palette.text
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5,
  );
  canvas.drawCircle(center, 3.5, Paint()..color = color);
}

TextPainter layoutLabel(String text, TextStyle style) => TextPainter(
  text: TextSpan(text: text, style: style),
  textDirection: TextDirection.ltr,
  maxLines: 1,
)..layout();

double clampValue(double value, double low, double high) =>
    value < low ? low : (value > high ? high : value);
