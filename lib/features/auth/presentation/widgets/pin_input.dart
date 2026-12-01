import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:foxbit/app/design/app_design.dart';

class PinInputController {
  _PinInputState? _state;

  void _attach(_PinInputState state) => _state = state;

  void _detach(_PinInputState state) {
    if (identical(_state, state)) _state = null;
  }

  void clear() => _state?._clear();

  void focusFirst() => _state?._focusFirst();
}

class PinInput extends StatefulWidget {
  final ValueChanged<String> onCompleted;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final bool hasError;
  final PinInputController? controller;

  const PinInput({
    super.key,
    required this.onCompleted,
    this.onChanged,
    this.enabled = true,
    this.hasError = false,
    this.controller,
  });

  @override
  State<PinInput> createState() => _PinInputState();
}

class _PinInputState extends State<PinInput> {
  static const _length = 6;
  static const _emptySlot = ' ';

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  late final List<String> _lastValues;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _lastValues = List.filled(_length, _emptySlot);
    _controllers = List.generate(
      _length,
      (_) => TextEditingController(text: _emptySlot),
    );
    _focusNodes = List.generate(_length, _createFocusNode);
    widget.controller?._attach(this);
  }

  @override
  void didUpdateWidget(covariant PinInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._detach(this);
      widget.controller?._attach(this);
    }
  }

  @override
  void dispose() {
    widget.controller?._detach(this);
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  FocusNode _createFocusNode(int index) {
    final node = FocusNode(debugLabel: 'pin-$index');
    node.addListener(() {
      if (node.hasFocus) _selectSlot(index);
    });
    return node;
  }

  String get _pin => _controllers
      .map((controller) => _isEmpty(controller.text) ? '' : controller.text)
      .join();

  bool _isEmpty(String value) => value == _emptySlot || value.isEmpty;

  void _selectSlot(int index) {
    final controller = _controllers[index];
    if (controller.text.isEmpty) return;
    controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: controller.text.length,
    );
  }

  void _setSlot(int index, String value) {
    _controllers[index].value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
  }

  void _handleChanged(int index, String value) {
    final previous = _lastValues[index];
    final digits = value.replaceAll(RegExp('[^0-9]'), '');

    if (digits.isNotEmpty) {
      final digit = digits.substring(digits.length - 1);
      _setSlot(index, digit);
      _lastValues[index] = digit;
      _completed = false;
      if (index < _length - 1) {
        _focus(index + 1);
      }
      _finishChange();
      return;
    }

    if (previous != _emptySlot) {
      _setSlot(index, _emptySlot);
      _lastValues[index] = _emptySlot;
      _completed = false;
      _finishChange();
      return;
    }

    _setSlot(index, _emptySlot);
    _lastValues[index] = _emptySlot;
    _completed = false;
    if (index > 0) {
      _setSlot(index - 1, _emptySlot);
      _lastValues[index - 1] = _emptySlot;
      _focus(index - 1);
    }
    _finishChange();
  }

  void _finishChange() {
    if (!mounted) return;
    setState(() {});
    widget.onChanged?.call(_pin);
    _maybeComplete();
  }

  void _maybeComplete() {
    final pin = _pin;
    if (pin.length != _length || _completed) return;
    _completed = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onCompleted(pin);
    });
  }

  void _focus(int index) {
    if (!mounted) return;
    _focusNodes[index].requestFocus();
    _selectSlot(index);
  }

  void _clear() {
    for (var i = 0; i < _length; i++) {
      _setSlot(i, _emptySlot);
      _lastValues[i] = _emptySlot;
    }
    _completed = false;
    if (mounted) setState(() {});
  }

  void _focusFirst() => _focus(0);

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final borderColor = widget.hasError
        ? AppDesign.negative(brightness)
        : AppDesign.hairline(brightness);
    final focusColor = widget.hasError
        ? AppDesign.negative(brightness)
        : AppDesign.primary(brightness);

    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = constraints.maxWidth < 320 ? AppDesign.s4 : AppDesign.s8;
        return ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Row(
            children: [
              for (var index = 0; index < _length; index++) ...[
                if (index > 0) SizedBox(width: gap),
                Expanded(
                  child: Semantics(
                    label: 'Digit ${index + 1}',
                    child: SizedBox(
                      height: 58,
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        autofocus: index == 0,
                        readOnly: !widget.enabled,
                        obscureText: !_isEmpty(_controllers[index].text),
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        textInputAction: index == _length - 1
                            ? TextInputAction.done
                            : TextInputAction.next,
                        enableSuggestions: false,
                        autocorrect: false,
                        cursorColor: focusColor,
                        style: TextStyle(
                          fontFamily: 'SFPro',
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppDesign.textPrimary(brightness),
                        ),
                        decoration: InputDecoration(
                          counterText: '',
                          contentPadding: EdgeInsets.zero,
                          filled: true,
                          fillColor: AppDesign.surfaceAlt(brightness),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDesign.r16),
                            borderSide: BorderSide(color: borderColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDesign.r16),
                            borderSide: BorderSide(
                              color: focusColor,
                              width: 1.4,
                            ),
                          ),
                        ),
                        inputFormatters: const [_SingleDigitFormatter()],
                        onTap: () => _selectSlot(index),
                        onChanged: (value) => _handleChanged(index, value),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _SingleDigitFormatter extends TextInputFormatter {
  const _SingleDigitFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp('[^0-9]'), '');
    if (digits.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }
    final digit = digits.substring(digits.length - 1);
    return TextEditingValue(
      text: digit,
      selection: const TextSelection.collapsed(offset: 1),
    );
  }
}
