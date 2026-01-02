import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wi_cash/core/constants/app_colors.dart';
import 'package:wi_cash/core/constants/app_text_styles.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class CCurrencyInputField extends StatefulWidget {
  final Function(double)? onValueChanged;
  final double? initialValue;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextEditingController? controller;

  const CCurrencyInputField({
    super.key,
    this.onValueChanged,
    this.initialValue,
    this.textStyle,
    this.hintStyle,
    this.controller,
  });

  @override
  State<CCurrencyInputField> createState() => _CCurrencyInputFieldState();
}

class _CCurrencyInputFieldState extends State<CCurrencyInputField> with AppContextMixin {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _hasValue = false;
  bool _isFocused = false;
  bool _isExternalController = false;

  @override
  void initState() {
    super.initState();

    if (widget.controller != null) {
      _controller = widget.controller!;
      _isExternalController = true;
    } else {
      _controller = TextEditingController();
      _isExternalController = false;
    }

    _focusNode = FocusNode();

    if (widget.initialValue != null && widget.initialValue! > 0) {
      _controller.text = _formatValue(widget.initialValue!);
      _hasValue = true;
    }

    _controller.addListener(_onTextChanged);
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _focusNode.removeListener(_onFocusChanged);

    // Only dispose controller if it's internal
    if (!_isExternalController) {
      _controller.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  String _formatValue(double value) {
    String formatted = value.toStringAsFixed(2);
    if (formatted.endsWith('00')) {
      formatted = value.toInt().toString();
    } else if (formatted.endsWith('0')) {
      formatted = formatted.substring(0, formatted.length - 1);
    }
    return formatted;
  }

  void _onTextChanged() {
    final text = _controller.text;
    final hasValueNow = text.isNotEmpty;

    if (_hasValue != hasValueNow) {
      setState(() {
        _hasValue = hasValueNow;
      });
    }

    if (text.isNotEmpty) {
      try {
        final value = double.parse(text);
        widget.onValueChanged?.call(value);
      } catch (e) {
        debugPrint(e.toString());
      }
    } else {
      widget.onValueChanged?.call(0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final fontSize = c.sizes.fontSize48;
    final defaultTextStyle = semiBoldStyle.copyWith(fontSize: fontSize, height: 1.0);

    final textColor = _hasValue ? AppColors.primary : AppColors.primary.withAlpha(50);

    return IntrinsicWidth(
      child: Container(
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Dollar sign
            //Text('\$', style: (widget.textStyle ?? defaultTextStyle).copyWith(color: textColor)),
			Text('CFA', style: (widget.textStyle ?? defaultTextStyle).copyWith(color: textColor)),
            // Input field
            Flexible(
              child: IntrinsicWidth(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  textAlign: TextAlign.left,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))],
                  cursorColor: AppColors.primary,
                  cursorHeight: fontSize * 1.0,
                  style: (widget.textStyle ?? defaultTextStyle).copyWith(color: textColor),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: _hasValue ? '' : '0.00',
                    hintStyle: (widget.hintStyle ?? defaultTextStyle).copyWith(color: AppColors.primary.withAlpha(50)),
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                    counterText: '',
                  ),
                  onTap: () {
                    Future.delayed(Duration.zero, () {
                      _controller.selection = TextSelection.fromPosition(TextPosition(offset: _controller.text.length));
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
