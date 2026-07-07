import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';

/// iOS Minimalist Status Badge
/// Flat design with border, no shadow
class StatusBadge extends StatelessWidget {
  final String status;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final bool withIcon;

  const StatusBadge({
    super.key,
    required this.status,
    this.fontSize,
    this.padding,
    this.withIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final statusColor = AppColors.getStatusColor(status);
    final statusBgColor = AppColors.getStatusBgColor(status);

    IconData? icon;
    switch (status.toLowerCase()) {
      case 'open':
        icon = Icons.radio_button_unchecked;
        break;
      case 'assigned':
        icon = Icons.person;
        break;
      case 'on progress':
      case 'onprogress':
        icon = Icons.pending;
        break;
      case 'closed':
        icon = Icons.check_circle;
        break;
    }

    return Container(
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
      decoration: BoxDecoration(
        color: statusBgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.3),
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (withIcon && icon != null) ...[
            Icon(
              icon,
              size: fontSize != null ? fontSize! + 2 : AppSpacing.iconSmall,
              color: statusColor,
            ),
            AppSpacing.hxs,
          ],
          Text(
            _formatStatus(status),
            style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light)
                .copyWith(
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatStatus(String status) {
    switch (status.toLowerCase()) {
      case 'in progress':
      case 'inprogress':
        return 'On Progress';
      case 'on progress':
      case 'onprogress':
        return 'On Progress';
      default:
        return status;
    }
  }
}

/// iOS Minimalist Priority Badge
class PriorityBadge extends StatelessWidget {
  final String priority;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final bool withIcon;

  const PriorityBadge({
    super.key,
    required this.priority,
    this.fontSize,
    this.padding,
    this.withIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final priorityColor = AppColors.getPriorityColor(priority);

    IconData? icon;
    switch (priority.toLowerCase()) {
      case 'low':
        icon = Icons.arrow_downward;
        break;
      case 'medium':
        icon = Icons.remove;
        break;
      case 'high':
        icon = Icons.arrow_upward;
        break;
      case 'urgent':
      case 'critical':
        icon = Icons.priority_high;
        break;
    }

    return Container(
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
      decoration: BoxDecoration(
        color: priorityColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: priorityColor.withValues(alpha: 0.3),
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (withIcon && icon != null) ...[
            Icon(
              icon,
              size: fontSize != null ? fontSize! + 2 : AppSpacing.iconSmall,
              color: priorityColor,
            ),
            AppSpacing.hxs,
          ],
          Text(
            priority,
            style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light)
                .copyWith(
              color: priorityColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// iOS Minimalist Category Badge
class CategoryBadge extends StatelessWidget {
  final String category;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;

  const CategoryBadge({
    super.key,
    required this.category,
    this.fontSize,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final categoryColor = AppColors.getCategoryColor(category);

    String emoji;
    switch (category.toLowerCase()) {
      case 'hardware':
        emoji = '💻';
        break;
      case 'software':
        emoji = '🔧';
        break;
      case 'network':
        emoji = '🌐';
        break;
      default:
        emoji = '📋';
    }

    return Container(
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
      decoration: BoxDecoration(
        color: categoryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: categoryColor.withValues(alpha: 0.3),
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            emoji,
            style: TextStyle(fontSize: fontSize ?? 14),
          ),
          AppSpacing.hxs,
          Text(
            category,
            style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light)
                .copyWith(
              color: categoryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// iOS Minimalist Notification Badge
class NotificationBadge extends StatelessWidget {
  final int count;
  final Color? color;

  const NotificationBadge({
    super.key,
    required this.count,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();

    final badgeColor = color ?? AppColors.priorityHigh;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: badgeColor,
        shape: BoxShape.circle,
      ),
      constraints: const BoxConstraints(
        minWidth: 16,
        minHeight: 16,
      ),
      child: Center(
        child: Text(
          count > 9 ? '9+' : '$count',
          style: AppTextStyles.caption2Light.copyWith(
            color: AppColors.surfaceLight,
            fontWeight: FontWeight.w600,
            fontSize: 9,
          ),
        ),
      ),
    );
  }
}
