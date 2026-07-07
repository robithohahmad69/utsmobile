/// iOS Minimalist Card Component
/// Flat design with 0.5px border, no shadow

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class IosCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final bool bordered;

  const IosCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.bordered = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final color = backgroundColor ??
        (isDark ? AppColors.surfaceDark : AppColors.surfaceLight);

    final border = borderColor ??
        (isDark ? AppColors.surface3Dark : AppColors.surface3Light);

    final radius = borderRadius ?? AppSpacing.radiusCard;

    Widget cardChild = Container(
      padding: padding ?? AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: bordered
            ? Border.all(
                color: border,
                width: AppSpacing.borderWidth,
              )
            : null,
      ),
      child: child,
    );

    if (onTap != null) {
      cardChild = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          child: cardChild,
        ),
      );
    }

    if (margin != null) {
      cardChild = Padding(
        padding: margin!,
        child: cardChild,
      );
    }

    return cardChild;
  }
}

/// iOS Card Section - with header and content
class IosCardSection extends StatelessWidget {
  final String? title;
  final Widget? trailing;
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;
  final bool showDivider;

  const IosCardSection({
    super.key,
    this.title,
    this.trailing,
    required this.children,
    this.padding,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return IosCard(
      padding: padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Padding(
              padding: AppSpacing.cardPadding,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title!,
                      style: isDark
                          ? AppTextStyles.bodyMediumDark
                          : AppTextStyles.bodyMediumLight,
                    ),
                  ),
                  if (trailing != null) trailing!,
                ],
              ),
            ),
            if (showDivider)
              Divider(
                color: isDark
                    ? AppColors.surface2Dark
                    : AppColors.surface2Light,
                height: 1,
                thickness: AppSpacing.borderWidth,
              ),
          ],
          ...children,
        ],
      ),
    );
  }
}

/// iOS List Item Card
class IosListItemCard extends StatelessWidget {
  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showDivider;

  const IosListItemCard({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final divider = showDivider
        ? Divider(
            color: isDark
                ? AppColors.surface2Dark
                : AppColors.surface2Light,
            height: 1,
            thickness: AppSpacing.borderWidth,
          )
        : const SizedBox.shrink();

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: AppSpacing.listPadding,
        child: Column(
          children: [
            Row(
              children: [
                if (leading != null) ...[
                  leading!,
                  AppSpacing.hlg,
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (title != null) title!,
                      if (subtitle != null) ...[
                        AppSpacing.vxs,
                        subtitle!,
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[
                  AppSpacing.hsm,
                  trailing!,
                ],
              ],
            ),
            divider,
          ],
        ),
      ),
    );
  }
}
