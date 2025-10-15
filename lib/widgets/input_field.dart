import 'package:flutter/material.dart';
import '../theme.dart';

class InputField extends StatefulWidget {
  final TextEditingController? controller;
  final String hint;
  final TextInputType? keyboardType;
  final bool obscure;
  final Widget? prefix;
  final Widget? suffix;
  final EdgeInsetsGeometry? margin;
  final String? Function(String? value)? validator;
  final bool moveIconToRight;
  final Color? fillColor; // always-filled color if provided

  final bool fillOnFocusOrHasText;
  final Color? activeFillColor;
  final Color? inactiveFillColor;

  const InputField({
    super.key,
    this.controller,
    required this.hint,
    this.keyboardType,
    this.obscure = false,
    this.prefix,
    this.suffix,
    this.margin,
    this.validator,
    this.moveIconToRight = false, // Changed default back to false for clarity
    this.fillColor,
    this.fillOnFocusOrHasText = false,
    this.activeFillColor = AppColors.chipMale, // Retain default from previous code
    this.inactiveFillColor = Colors.transparent, // Retain default from previous code
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  late final FocusNode _focusNode;
  bool _focused = false;
  String _text = '';

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() => _focused = _focusNode.hasFocus);
    });
    // Initialize text and listen to controller if provided
    _text = widget.controller?.text ?? '';
    widget.controller?.addListener(_onTextChange);
  }

  void _onTextChange() {
    final next = widget.controller?.text ?? '';
    if (next != _text) {
      // Use mounted check before calling setState
      if (mounted) {
        setState(() => _text = next);
      }
    }
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_onTextChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine active state for coloring
    final bool isActive = _focused || _text.isNotEmpty;

    // Determine fill color
    final Color resolvedFill = widget.fillColor ??
        (widget.fillOnFocusOrHasText
            ? (isActive
            ? (widget.activeFillColor ?? AppColors.chipMale)
            : (widget.inactiveFillColor ?? Colors.transparent))
            : Colors.transparent); // Default to transparent if no specific logic is enabled

    // Determine border color based on activity (for dynamic border logic)
    // NOTE: While we calculate borderColor, the InputDecoration uses explicit
    // focusedBorder/enabledBorder fields to handle the border style,
    // which is more reliable for TextFormField.

    return Padding(
      padding: widget.margin ?? const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: widget.controller,
        focusNode: _focusNode,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        obscureText: widget.obscure,
        cursorColor: AppColors.primary,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        style: const TextStyle(color: AppColors.textPrimary),

        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: const TextStyle(color: AppColors.textSecondary),
          filled: true,
          fillColor: resolvedFill,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          isDense: true,

          // Prefix Icon/Widget Logic (Used if moveIconToRight is false)
          prefixIcon: widget.moveIconToRight ? null : widget.prefix,
          prefixIconConstraints: widget.prefix != null
              ? const BoxConstraints(minWidth: 40)
              : null,

          // Suffix Icon/Widget Logic (Puts prefix/suffix on the right if moveIconToRight is true)
          suffixIcon: widget.moveIconToRight ? (widget.suffix ?? widget.prefix) : widget.suffix,
          suffixIconConstraints: const BoxConstraints(minWidth: 40),

          // Common Border styling
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.inputBorder,
              width: 1.2,
            ),
          ),

          // Focused Border styling (Applies the primary color when active/focused)
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.primary, // Primary color on focus
              width: 1.5,
            ),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.error,
              width: 1.2,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: AppColors.error,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
