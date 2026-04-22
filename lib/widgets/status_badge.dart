import 'package:flutter/material.dart';
import '../core/constants.dart';
import 'neu_box.dart';

/// Neumorphic Status Badge - Pill shape dengan raised effect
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
    final statusLower = status.toLowerCase();
    Color textColor;
    IconData? icon;

    // Tentukan warna dan icon berdasarkan status
    switch (statusLower) {
      case 'open':
        textColor = AppColors.statusOpen;
        icon = Icons.radio_button_unchecked;
        break;
      case 'in progress':
        textColor = AppColors.statusInProgress;
        icon = Icons.pending;
        break;
      case 'resolved':
        textColor = AppColors.statusResolved;
        icon = Icons.check_circle;
        break;
      case 'closed':
        textColor = AppColors.statusClosed;
        icon = Icons.lock;
        break;
      default:
        textColor = AppColors.textSecondary;
        icon = Icons.help_outline;
    }

    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMedium,
            vertical: AppSizes.paddingSmall,
          ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        boxShadow: NeuShadow.raised,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (withIcon && icon != null) ...[
            Icon(
              icon,
              size: fontSize != null ? fontSize! + 4 : AppSizes.iconSmall,
              color: textColor,
            ),
            SizedBox(width: AppSizes.marginSmall),
          ],
          Text(
            status,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize ?? AppSizes.fontSmall,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

/// Neumorphic Priority Badge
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
    final priorityLower = priority.toLowerCase();
    Color textColor;
    IconData? icon;

    switch (priorityLower) {
      case 'low':
        textColor = AppColors.priorityLow;
        icon = Icons.arrow_downward;
        break;
      case 'medium':
        textColor = AppColors.priorityMedium;
        icon = Icons.remove;
        break;
      case 'high':
        textColor = AppColors.priorityHigh;
        icon = Icons.arrow_upward;
        break;
      case 'urgent':
        textColor = AppColors.priorityUrgent;
        icon = Icons.priority_high;
        break;
      default:
        textColor = AppColors.textSecondary;
        icon = Icons.help_outline;
    }

    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMedium,
            vertical: AppSizes.paddingSmall,
          ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        boxShadow: NeuShadow.raised,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (withIcon && icon != null) ...[
            Icon(
              icon,
              size: fontSize != null ? fontSize! + 4 : AppSizes.iconSmall,
              color: textColor,
            ),
            SizedBox(width: AppSizes.marginSmall),
          ],
          Text(
            priority,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize ?? AppSizes.fontSmall,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

/// Neumorphic Category Badge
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
    final categoryLower = category.toLowerCase();
    String emoji;
    Color categoryColor;

    switch (categoryLower) {
      case 'hardware':
        emoji = '💻';
        categoryColor = AppColors.categoryHardware;
        break;
      case 'software':
        emoji = '🔧';
        categoryColor = AppColors.categorySoftware;
        break;
      case 'network':
        emoji = '🌐';
        categoryColor = AppColors.categoryNetwork;
        break;
      default:
        emoji = '📋';
        categoryColor = AppColors.categoryOther;
    }

    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMedium,
            vertical: AppSizes.paddingSmall,
          ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        boxShadow: NeuShadow.raised,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            emoji,
            style: TextStyle(fontSize: fontSize ?? AppSizes.fontMedium),
          ),
          SizedBox(width: AppSizes.marginSmall),
          Text(
            category,
            style: TextStyle(
              color: categoryColor,
              fontSize: fontSize ?? AppSizes.fontSmall,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom Badge dengan glow effect untuk notifikasi
class GlowBadge extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;

  const GlowBadge({
    super.key,
    required this.text,
    required this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingSmall,
        vertical: AppSizes.paddingExtraSmall,
      ),
      decoration: BoxDecoration(
        // FIXED: withOpacity deprecated, use withValues instead
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        boxShadow: [
          BoxShadow(
            // FIXED: withOpacity deprecated, use withValues instead
            color: color.withValues(alpha: 0.3),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
        border: Border.all(
          // FIXED: withOpacity deprecated, use withValues instead
          color: color.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: AppSizes.iconSmall, color: color),
            SizedBox(width: AppSizes.marginSmall),
          ],
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: AppSizes.fontSmall,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}
