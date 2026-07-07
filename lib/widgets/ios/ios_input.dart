/// iOS Minimalist Input Components
/// Filled style with no border, rounded corners

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

enum IosInputType {
  text,
  email,
  password,
  number,
  phone,
  multiline,
  search,
}

/// iOS Text Input Field
class IosInput extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? maxLength;
  final bool obscureText;
  final IosInputType type;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconTap;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final String? errorText;

  const IosInput({
    super.key,
    this.label,
    this.hint,
    this.initialValue,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.obscureText = false,
    this.type = IosInputType.text,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconTap,
    this.textInputAction,
    this.inputFormatters,
    this.errorText,
  });

  @override
  State<IosInput> createState() => _IosInputState();
}

class _IosInputState extends State<IosInput> {
  late TextEditingController _controller;
  bool _obscureText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ??
        TextEditingController(text: widget.initialValue);
    _obscureText = widget.obscureText;
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  TextInputType _getKeyboardType() {
    switch (widget.type) {
      case IosInputType.email:
        return TextInputType.emailAddress;
      case IosInputType.password:
      case IosInputType.text:
        return TextInputType.text;
      case IosInputType.number:
        return TextInputType.number;
      case IosInputType.phone:
        return TextInputType.phone;
      case IosInputType.multiline:
        return TextInputType.multiline;
      case IosInputType.search:
        return TextInputType.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final effectiveMaxLines = widget.type == IosInputType.multiline
        ? (widget.maxLines ?? 5)
        : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: isDark
                ? AppTextStyles.bodyMediumDark
                : AppTextStyles.bodyMediumLight,
          ),
          AppSpacing.vxs,
        ],
        TextField(
          controller: _controller,
          keyboardType: _getKeyboardType(),
          textInputAction: widget.textInputAction,
          maxLines: effectiveMaxLines,
          maxLength: widget.maxLength,
          obscureText: _obscureText,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          onTap: widget.onTap,
          style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
          decoration: InputDecoration(
            hintText: widget.hint,
            counterText: '',
            filled: true,
            fillColor: widget.enabled
                ? (isDark
                    ? AppColors.surface1Dark
                    : AppColors.surface1Light)
                : (isDark
                    ? AppColors.surface2Dark
                    : AppColors.surface2Light),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(
                color: AppColors.statusOpen,
                width: AppSpacing.borderThickWidth,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(
                color: AppColors.priorityHigh,
                width: AppSpacing.borderThickWidth,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(
                color: AppColors.priorityHigh,
                width: AppSpacing.borderThickWidth,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide.none,
            ),
            contentPadding: AppSpacing.inputPadding,
            hintStyle: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight)
                .copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    size: AppSpacing.iconMedium,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  )
                : null,
            suffixIcon: widget.suffixIcon != null ||
                    widget.type == IosInputType.password
                ? GestureDetector(
                    onTap: () {
                      if (widget.type == IosInputType.password) {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      } else if (widget.onSuffixIconTap != null) {
                        widget.onSuffixIconTap!();
                      }
                    },
                    child: Icon(
                      widget.type == IosInputType.password
                          ? (_obscureText
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined)
                          : widget.suffixIcon,
                      size: AppSpacing.iconMedium,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  )
                : null,
            errorText: widget.errorText,
          ),
        ),
      ],
    );
  }
}

/// iOS Search Input
class IosSearchInput extends StatefulWidget {
  final String? hint;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final TextEditingController? controller;

  const IosSearchInput({
    super.key,
    this.hint = 'Search',
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.controller,
  });

  @override
  State<IosSearchInput> createState() => _IosSearchInputState();
}

class _IosSearchInputState extends State<IosSearchInput> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasText = _controller.text.isNotEmpty;
    });
  }

  void _clearText() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: AppSpacing.buttonMinHeight,
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.surface1Dark
            : AppColors.surface1Light,
        borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
        border: Border.all(
          color: isDark
              ? AppColors.surface3Dark
              : AppColors.surface3Light,
          width: AppSpacing.borderWidth,
        ),
      ),
      child: TextField(
        controller: _controller,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        enabled: widget.enabled,
        style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: (isDark
                  ? AppTextStyles.bodyDark
                  : AppTextStyles.bodyLight)
              .copyWith(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
          prefixIcon: Icon(
            CupertinoIcons.search,
            size: AppSpacing.iconMedium,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
          suffixIcon: _hasText
              ? GestureDetector(
                  onTap: _clearText,
                  child: Icon(
                    CupertinoIcons.clear_circled_solid,
                    size: AppSpacing.iconMedium,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: AppSpacing.inputPadding,
        ),
      ),
    );
  }
}
