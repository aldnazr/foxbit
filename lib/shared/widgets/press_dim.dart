import 'package:material_ui/material_ui.dart';

class const PressDim({
  super.key,
  required final Widget child,
  final VoidCallback? onTap,
  final VoidCallback? onLongPress,
  final String? semanticLabel,
  final BorderRadius? borderRadius,
  final EdgeInsetsGeometry padding = EdgeInsets.zero,
  final double dimOpacity = 0.62,
  final double desaturation = 0.85,
  final Duration pressDuration = const Duration(milliseconds: 110),
  final Duration releaseDuration = const Duration(milliseconds: 220),
  final Curve pressCurve = Curves.easeOut,
  final Curve releaseCurve = Curves.easeOutCubic,
}) extends StatefulWidget {
  this
    : assert(dimOpacity >= 0 && dimOpacity <= 1),
      assert(desaturation >= 0 && desaturation <= 1);

  @override
  State<PressDim> createState() => _PressDimState();
}

class _PressDimState extends State<PressDim>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.pressDuration,
    reverseDuration: widget.releaseDuration,
  );

  bool _isFocused = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleHighlightChanged(bool pressed) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = pressed ? 1 : 0;
      return;
    }

    if (pressed) {
      _controller.animateTo(
        1,
        duration: widget.pressDuration,
        curve: widget.pressCurve,
      );
    } else {
      _controller.animateBack(
        0,
        duration: widget.releaseDuration,
        curve: widget.releaseCurve,
      );
    }
  }

  ColorFilter _saturationFilter(double saturation) {
    const lumR = 0.2126;
    const lumG = 0.7152;
    const lumB = 0.0722;
    final inverse = 1 - saturation;
    final r = lumR * inverse;
    final g = lumG * inverse;
    final b = lumB * inverse;

    return ColorFilter.matrix(<double>[
      ...[r + saturation, g, b, 0, 0],
      ...[r, g + saturation, b, 0, 0],
      ...[r, g, b + saturation, 0, 0],
      ...[0, 0, 0, 1, 0],
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null || widget.onLongPress != null;
    final focusColor = Theme.of(context).colorScheme.primary
        .withValues(alpha: 0.14);

    Widget content = Padding(
      padding: widget.padding,
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) {
          final t = _controller.value;
          if (t == 0) return child!;

          final saturation = 1 - (widget.desaturation * t).clamp(0.0, 1.0);
          final opacity = 1 - (1 - widget.dimOpacity) * t;

          return Opacity(
            opacity: opacity,
            child: ColorFiltered(
              colorFilter: _saturationFilter(saturation),
              child: child,
            ),
          );
        },
      ),
    );

    if (widget.borderRadius != null) {
      content = ClipRRect(borderRadius: widget.borderRadius!, child: content);
    }

    return Semantics(
      button: enabled,
      label: widget.semanticLabel,
      child: Focus(
        canRequestFocus: enabled,
        onFocusChange: (focused) {
          if (_isFocused != focused) {
            setState(() => _isFocused = focused);
          }
        },
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius,
            color: _isFocused ? focusColor : null,
          ),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            onLongPress: widget.onLongPress,
            onTapDown: enabled ? (_) => _handleHighlightChanged(true) : null,
            onTapUp: enabled ? (_) => _handleHighlightChanged(false) : null,
            onTapCancel: enabled ? () => _handleHighlightChanged(false) : null,
            onLongPressStart: enabled
                ? (_) => _handleHighlightChanged(true)
                : null,
            onLongPressEnd: enabled
                ? (_) => _handleHighlightChanged(false)
                : null,
            child: content,
          ),
        ),
      ),
    );
  }
}
