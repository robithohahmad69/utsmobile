import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants.dart';

/// Neumorphic Text Field dengan inset shadow effect
class CustomTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? initialValue;
  final TextEditingController? controller;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final IconData? prefixIcon;
  final Widget? prefixIconWidget;
  final IconData? suffixIcon;
  final Widget? suffixIconWidget;
  final VoidCallback? onSuffixIconTap;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String?)? onSaved;
  final void Function()? onTap;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final bool autofocus;
  final EdgeInsetsGeometry? contentPadding;
  final bool filled;
  final Color? fillColor;
  final BorderRadius? borderRadius;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final bool isRequired;
  final int? errorMaxLines;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.initialValue,
    this.controller,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.keyboardType,
    this.inputFormatters,
    this.prefixIcon,
    this.prefixIconWidget,
    this.suffixIcon,
    this.suffixIconWidget,
    this.onSuffixIconTap,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.onTap,
    this.textInputAction,
    this.focusNode,
    this.autofocus = false,
    this.contentPadding,
    this.filled = true,
    this.fillColor,
    this.borderRadius,
    this.labelStyle,
    this.hintStyle,
    this.style,
    this.isRequired = false,
    this.errorMaxLines,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  bool _isFocused = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    } else {
      _focusNode.removeListener(_onFocusChange);
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Text(
                widget.label!,
                style: widget.labelStyle ??
                    TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: AppSizes.fontMedium,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Poppins',
                    ),
              ),
              if (widget.isRequired) ...[
                SizedBox(width: 4),
                Text(
                  '*',
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: AppSizes.fontMedium,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: AppSizes.marginSmall),
        ],
        Container(
          decoration: BoxDecoration(
            color: widget.fillColor ?? AppColors.background,
            borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
            boxShadow: _isFocused
                ? [
                    // Focused state dengan accent border
                    BoxShadow(
                      color: AppColors.primaryAccent.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                : NeuShadow.inset,
          ),
          child: TextFormField(
            controller: widget.controller,
            initialValue: widget.initialValue,
            obscureText: _obscureText,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            maxLines: widget.obscureText ? 1 : widget.maxLines,
            minLines: widget.minLines,
            maxLength: widget.maxLength,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            validator: widget.validator,
            onChanged: widget.onChanged,
            onSaved: widget.onSaved,
            onTap: widget.onTap,
            textInputAction: widget.textInputAction,
            focusNode: _focusNode,
            autofocus: widget.autofocus,
            style: widget.style ??
                TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: AppSizes.fontMedium,
                  fontFamily: 'Poppins',
                ),
            decoration: InputDecoration(
              hintText: widget.hint,
              filled: false,
              contentPadding: widget.contentPadding ??
                  EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingMedium,
                    vertical: AppSizes.paddingMedium,
                  ),
              border: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide(
                  color: AppColors.primaryAccent,
                  width: 2,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 1,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide(
                  color: AppColors.error,
                  width: 2,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide.none,
              ),
              hintStyle: widget.hintStyle ??
                  TextStyle(
                    color: AppColors.textMuted,
                    fontSize: AppSizes.fontMedium,
                    fontFamily: 'Poppins',
                  ),
              errorMaxLines: widget.errorMaxLines,
              prefixIcon: widget.prefixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(left: AppSizes.paddingMedium, right: AppSizes.marginSmall),
                      child: Icon(
                        widget.prefixIcon,
                        color: _isFocused ? AppColors.primaryAccent : AppColors.textSecondary,
                      ),
                    )
                  : widget.prefixIconWidget,
              suffixIcon: widget.suffixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(right: AppSizes.paddingMedium),
                      child: Icon(
                        widget.suffixIcon,
                        color: _isFocused ? AppColors.primaryAccent : AppColors.textSecondary,
                      ),
                    )
                  : widget.obscureText
                      ? IconButton(
                          icon: Icon(
                            _obscureText ? Icons.visibility_off : Icons.visibility,
                            color: _isFocused ? AppColors.primaryAccent : AppColors.textSecondary,
                          ),
                          onPressed: _toggleObscureText,
                        )
                      : widget.suffixIconWidget,
            ),
          ),
        ),
      ],
    );
  }
}

/// Neumorphic Search TextField dengan circular border
class SearchTextField extends StatefulWidget {
  final String? hint;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final VoidCallback? onClear;
  final bool autofocus;
  final EdgeInsetsGeometry? contentPadding;

  const SearchTextField({
    super.key,
    this.hint,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.autofocus = false,
    this.contentPadding,
  });

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  late TextEditingController _controller;
  bool _hasText = false;
  bool _isFocused = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(_onTextChanged);
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasText = _controller.text.isNotEmpty;
    });
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
        boxShadow: _isFocused
            ? [
                BoxShadow(
                  color: AppColors.primaryAccent.withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : NeuShadow.inset,
      ),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        autofocus: widget.autofocus,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: AppSizes.fontMedium,
          fontFamily: 'Poppins',
        ),
        decoration: InputDecoration(
          hintText: widget.hint ?? 'Cari...',
          hintStyle: TextStyle(
            color: AppColors.textMuted,
            fontSize: AppSizes.fontMedium,
            fontFamily: 'Poppins',
          ),
          filled: false,
          contentPadding: widget.contentPadding ??
              EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMedium,
                vertical: AppSizes.paddingMedium,
              ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
            borderSide: BorderSide(
              color: AppColors.primaryAccent,
              width: 2,
            ),
          ),
          prefixIcon: Icon(
            Icons.search,
            color: _isFocused ? AppColors.primaryAccent : AppColors.textSecondary,
          ),
          suffixIcon: _hasText
              ? IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: _isFocused ? AppColors.primaryAccent : AppColors.textSecondary,
                  ),
                  onPressed: _clear,
                )
              : null,
        ),
      ),
    );
  }
}

/// Neumorphic Dropdown TextField
class DropdownTextField<T> extends StatefulWidget {
  final String? label;
  final String? hint;
  final T? value;
  final List<DropdownMenuItem<T>>? items;
  final void Function(T?)? onChanged;
  final String? Function(T?)? validator;
  final IconData? prefixIcon;
  final bool isRequired;
  final bool enabled;
  final Widget? icon;

  const DropdownTextField({
    super.key,
    this.label,
    this.hint,
    this.value,
    this.items,
    this.onChanged,
    this.validator,
    this.prefixIcon,
    this.isRequired = false,
    this.enabled = true,
    this.icon,
  });

  @override
  State<DropdownTextField<T>> createState() => _DropdownTextFieldState<T>();
}

class _DropdownTextFieldState<T> extends State<DropdownTextField<T>> {
  bool _isFocused = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Text(
                widget.label!,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: AppSizes.fontMedium,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Poppins',
                ),
              ),
              if (widget.isRequired) ...[
                SizedBox(width: 4),
                Text(
                  '*',
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: AppSizes.fontMedium,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: AppSizes.marginSmall),
        ],
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
            boxShadow: NeuShadow.inset,
          ),
          child: DropdownButtonFormField<T>(
            focusNode: _focusNode,
            value: widget.value,
            items: widget.items,
            onChanged: widget.enabled ? widget.onChanged : null,
            validator: widget.validator,
            icon: widget.icon,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: AppSizes.fontMedium,
              fontFamily: 'Poppins',
            ),
            dropdownColor: AppColors.surface,
            decoration: InputDecoration(
              hintText: widget.hint,
              filled: false,
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMedium,
                vertical: AppSizes.paddingMedium,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                borderSide: BorderSide(
                  color: AppColors.primaryAccent,
                  width: 2,
                ),
              ),
              prefixIcon: widget.prefixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(left: AppSizes.paddingMedium, right: AppSizes.marginSmall),
                      child: Icon(
                        widget.prefixIcon,
                        color: _isFocused ? AppColors.primaryAccent : AppColors.textSecondary,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
