import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Campo grande, sem borda, usado em cada etapa de auth.
class AuthStepField extends StatelessWidget {
  const AuthStepField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.hint,
    this.keyboardType,
    this.obscureText = false,
    this.onSubmitted,
    this.suffix,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.fontSize = 28,
    this.letterSpacing,
    this.color,
    this.textInputAction = TextInputAction.done,
    this.maxLength,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hint;
  final TextInputType? keyboardType;
  final bool obscureText;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final bool autocorrect;
  final bool enableSuggestions;
  final double fontSize;
  final double? letterSpacing;
  final Color? color;
  final TextInputAction textInputAction;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    final valueColor = color ?? AppColors.textPrimary(context);
    final hintColor = AppColors.textSecondary(context).withValues(alpha: 0.7);
    const border = InputBorder.none;

    return TextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      obscureText: obscureText,
      onSubmitted: onSubmitted,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      textInputAction: textInputAction,
      maxLength: maxLength,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        letterSpacing: letterSpacing,
        color: valueColor,
        height: 1.2,
      ),
      cursorColor: AppColors.accentOf(context),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: letterSpacing,
          color: hintColor,
          height: 1.2,
        ),
        filled: true,
        fillColor: Colors.transparent,
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        disabledBorder: border,
        errorBorder: border,
        focusedErrorBorder: border,
        contentPadding: EdgeInsets.zero,
        counterText: '',
        suffixIcon: suffix,
        suffixIconConstraints: const BoxConstraints(
          minWidth: 40,
          minHeight: 40,
        ),
      ),
    );
  }
}
