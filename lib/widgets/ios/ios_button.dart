/// iOS Minimalist Button Components
/// Flat design with 0 elevation, minimum 50px height

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

enum IosButtonType {
  primary,
  secondary,
  tertiary,
  destructive,
  positive,
}

/// iOS Primary Button
class IosButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IosButtonType type;
  final bool enabled;
  final bool fullWidth;
  final IconData? icon;
  final bool isLoading;

  const IosButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = IosButtonType.primary,
    this.enabled = true,
    this.fullWidth = false,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final effectiveEnabled = enabled && !isLoading;

    // Get button style based on type
    ButtonStyle getButtonStyle() {
      switch (type) {
        case IosButtonType.primary:
          return ElevatedButton.styleFrom(
            backgroundColor: isDark
                ? AppColors.primaryDark
                : AppColors.primaryLight,
            foregroundColor: isDark
                ? AppColors.surfaceDark
                : AppColors.surfaceLight,
            disabledBackgroundColor: isDark
                ? AppColors.surface2Dark
                : AppColors.surface2Light,
            disabledForegroundColor: isDark
                ? AppColors.textTertiaryDark
                : AppColors.textTertiaryLight,
          );

        case IosButtonType.secondary:
          return OutlinedButton.styleFrom(
            foregroundColor: isDark
                ? AppColors.primaryDark
                : AppColors.primaryLight,
            side: BorderSide(
              color: effectiveEnabled
                  ? (isDark
                      ? AppColors.surface3Dark
                      : AppColors.surface3Light)
                  : (isDark
                      ? AppColors.surface2Dark
                      : AppColors.surface2Light),
              width: AppSpacing.borderWidth,
            ),
          );

        case IosButtonType.tertiary:
          return TextButton.styleFrom(
            foregroundColor: isDark
                ? AppColors.primaryDark
                : AppColors.primaryLight,
          );

        case IosButtonType.destructive:
          return ElevatedButton.styleFrom(
            backgroundColor: AppColors.priorityHigh,
            foregroundColor: AppColors.surfaceLight,
            disabledBackgroundColor: AppColors.surface3Light,
          );

        case IosButtonType.positive:
          return ElevatedButton.styleFrom(
            backgroundColor: AppColors.statusClosed,
            foregroundColor: AppColors.surfaceLight,
            disabledBackgroundColor: AppColors.surface3Light,
          );
      }
    }

    // Get button widget based on type
    Widget buildButton() {
      final style = getButtonStyle();
      final textStyle = isDark
          ? AppTextStyles.buttonDark
          : AppTextStyles.buttonLight;

      Widget buttonChild = Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading) ...[
            SizedBox(
              width: AppSpacing.iconMedium,
              height: AppSpacing.iconMedium,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: type == IosButtonType.secondary ||
                        type == IosButtonType.tertiary
                    ? (isDark
                        ? AppColors.primaryDark
                        : AppColors.primaryLight)
                    : (isDark
                        ? AppColors.surfaceDark
                        : AppColors.surfaceLight),
              ),
            ),
          ] else if (icon != null) ...[
            Icon(icon, size: AppSpacing.iconMedium),
            AppSpacing.hsm,
          ],
          Text(text, style: textStyle),
        ],
      );

      switch (type) {
        case IosButtonType.primary:
        case IosButtonType.destructive:
        case IosButtonType.positive:
          return ElevatedButton(
            style: style,
            onPressed: effectiveEnabled ? onPressed : null,
            child: buttonChild,
          );

        case IosButtonType.secondary:
          return OutlinedButton(
            style: style,
            onPressed: effectiveEnabled ? onPressed : null,
            child: buttonChild,
          );

        case IosButtonType.tertiary:
          return TextButton(
            style: style,
            onPressed: effectiveEnabled ? onPressed : null,
            child: buttonChild,
          );
      }
    }

    if (fullWidth) {
      return SizedBox(
        width: double.infinity,
        child: buildButton(),
      );
    }

    return buildButton();
  }
}

/// iOS Icon Button (for toolbars, navigation)
class IosIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final Color? color;
  final double? size;

  const IosIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.color,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final iconColor = color ??
        (isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimaryLight);

    final iconSize = size ?? AppSpacing.iconMedium;

    Widget iconWidget = Icon(
      icon,
      color: iconColor,
      size: iconSize,
    );

    if (onPressed != null) {
      iconWidget = IconButton(
        icon: iconWidget,
        onPressed: onPressed,
        tooltip: tooltip,
        padding: AppSpacing.inputPadding,
        constraints: BoxConstraints(
          minWidth: AppSpacing.minTouchTarget,
          minHeight: AppSpacing.minTouchTarget,
        ),
      );
    }

    return iconWidget;
  }
}

/// iOS Segmented Control
class IosSegmentedControl extends StatelessWidget {
  final List<String> segments;
  final int selectedIndex;
  final ValueChanged<int> onSegmentChanged;
  final bool fullWidth;

  const IosSegmentedControl({
    super.key,
    required this.segments,
    required this.selectedIndex,
    required this.onSegmentChanged,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor = isDark
        ? AppColors.surface1Dark
        : AppColors.surface1Light;

    final selectedColor = isDark
        ? AppColors.surfaceDark
        : AppColors.surfaceLight;

    final borderColor = isDark
        ? AppColors.surface3Dark
        : AppColors.surface3Light;

    return Container(
      height: AppSpacing.buttonMinHeight,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: borderColor,
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.borderWidth),
        child: Row(
          children: segments.asMap().entries.map((entry) {
            final index = entry.key;
            final label = entry.value;
            final isSelected = index == selectedIndex;

            return Expanded(
              child: GestureDetector(
                onTap: () => onSegmentChanged(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: EdgeInsets.all(
                      isSelected ? AppSpacing.borderWidth : AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: isSelected ? selectedColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(
                        AppSpacing.radiusSmall - AppSpacing.xs),
                  ),
                  padding: AppSpacing.buttonPadding /
                      (fullWidth ? 1.5 : 1),
                  child: Center(
                    child: Text(
                      label,
                      style: (isDark
                              ? AppTextStyles.bodyMediumDark
                              : AppTextStyles.bodyMediumLight)
                          .copyWith(
                        color: isSelected
                            ? AppColors.statusOpen
                            : (isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight),
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
