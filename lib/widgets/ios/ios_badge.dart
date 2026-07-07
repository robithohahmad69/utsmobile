/// iOS Minimalist Badge/Chip Components
/// Pill-shaped with status colors, 0.5px border

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

enum IosBadgeType {
  status,
  priority,
  category,
  custom,
  // Status values
  open,
  inProgress,
  closed,
  // Role values
  admin,
  helpdesk,
  user,
}

/// iOS Badge/Chip Component
class IosBadge extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? backgroundColor;
  final IosBadgeType type;
  final VoidCallback? onTap;
  final bool bordered;
  final IconData? icon;

  const IosBadge({
    super.key,
    required this.label,
    this.color,
    this.backgroundColor,
    this.type = IosBadgeType.status,
    this.onTap,
    this.bordered = true,
    this.icon,
  });

  /// Create badge from ticket status
  factory IosBadge.status(String status, {VoidCallback? onTap}) {
    return IosBadge(
      label: _formatStatus(status),
      color: AppColors.getStatusColor(status),
      backgroundColor: AppColors.getStatusBgColor(status),
      onTap: onTap,
    );
  }

  /// Create badge from priority
  factory IosBadge.priority(String priority, {VoidCallback? onTap}) {
    return IosBadge(
      label: _formatPriority(priority),
      color: AppColors.getPriorityColor(priority),
      onTap: onTap,
    );
  }

  /// Create badge from category
  factory IosBadge.category(String category, {VoidCallback? onTap}) {
    return IosBadge(
      label: category,
      color: AppColors.getCategoryColor(category),
      onTap: onTap,
    );
  }

  static String _formatStatus(String status) {
    switch (status.toLowerCase()) {
      case 'in progress':
      case 'inprogress':
        return 'In Progress';
      default:
        return status;
    }
  }

  static String _formatPriority(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return 'Low';
      case 'medium':
        return 'Medium';
      case 'high':
        return 'High';
      case 'urgent':
      case 'critical':
        return 'Critical';
      default:
        return priority;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Get badge colors
    Color getBadgeColor() {
      if (color != null) return color!;
      switch (type) {
        case IosBadgeType.status:
        case IosBadgeType.priority:
        case IosBadgeType.category:
        case IosBadgeType.custom:
        case IosBadgeType.open:
        case IosBadgeType.inProgress:
        case IosBadgeType.closed:
        case IosBadgeType.admin:
        case IosBadgeType.helpdesk:
        case IosBadgeType.user:
          return isDark
              ? AppColors.textPrimaryDark
              : AppColors.textPrimaryLight;
      }
    }

    Color getBadgeBackgroundColor() {
      if (backgroundColor != null) return backgroundColor!;
      return isDark
          ? AppColors.surface1Dark
          : AppColors.surface1Light;
    }

    final badgeColor = getBadgeColor();
    final badgeBgColor = getBadgeBackgroundColor();
    final borderColor = isDark
        ? AppColors.surface3Dark
        : AppColors.surface3Light;

    Widget badgeChild = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: AppSpacing.iconSmall,
            color: badgeColor,
          ),
          AppSpacing.hxs,
        ],
        Text(
          label,
          style: (isDark
                  ? AppTextStyles.caption2Dark
                  : AppTextStyles.caption2Light)
              .copyWith(
            color: badgeColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    Widget badge = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: badgeBgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: bordered
            ? Border.all(
                color: borderColor,
                width: AppSpacing.borderWidth,
              )
            : null,
      ),
      child: badgeChild,
    );

    if (onTap != null) {
      badge = GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: badge,
      );
    }

    return badge;
  }
}

/// iOS Status Dot (small indicator)
class IosStatusDot extends StatelessWidget {
  final Color color;
  final double? size;
  final bool bordered;

  const IosStatusDot({
    super.key,
    required this.color,
    this.size,
    this.bordered = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final dotSize = size ?? AppSpacing.iconSmall;

    return Container(
      width: dotSize,
      height: dotSize,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: bordered
            ? Border.all(
                color: isDark
                    ? AppColors.surfaceDark
                    : AppColors.surfaceLight,
                width: AppSpacing.borderWidth,
              )
            : null,
      ),
    );
  }
}

/// iOS Tag (larger, tappable badge)
class IosTag extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final Color? backgroundColor;
  final Color? textColor;

  const IosTag({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.onDelete,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = backgroundColor ??
        (isDark
            ? AppColors.surface1Dark
            : AppColors.surface1Light);

    final txtColor = textColor ??
        (isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimaryLight);

    final borderColor = isDark
        ? AppColors.surface3Dark
        : AppColors.surface3Light;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: borderColor,
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: AppSpacing.iconSmall,
              color: txtColor,
            ),
            AppSpacing.hxs,
          ],
          Text(
            label,
            style: (isDark
                    ? AppTextStyles.caption1Dark
                    : AppTextStyles.caption1Light)
                .copyWith(color: txtColor),
          ),
          if (onDelete != null) ...[
            AppSpacing.hxs,
            GestureDetector(
              onTap: onDelete,
              child: Icon(
                CupertinoIcons.clear,
                size: AppSpacing.iconSmall,
                color: txtColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
