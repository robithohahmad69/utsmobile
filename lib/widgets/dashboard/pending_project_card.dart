import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_shadows.dart';

/// Pending Project Card untuk Dashboard
/// Menampilkan tiket/proyek yang masih pending (Open/Assigned/On Progress)
class PendingProjectCard extends StatelessWidget {
  final String id;
  final String title;
  final String description;
  final String category;
  final String priority;
  final String status;
  final String daysLeft;
  final bool isDark;

  const PendingProjectCard({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.daysLeft,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = AppColors.getStatusColor(status);

    return Container(
      padding: AppSpacing.mdPadding,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceStyle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        boxShadow: AppShadows.card,
        border: Border.all(
          color: isDark
              ? AppColors.surface3Dark
              : AppColors.borderStyle,
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Category + Priority
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(isDark ? 0.15 : 0.08),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
                  border: Border.all(
                    color: statusColor.withOpacity(isDark ? 0.3 : 0.2),
                    width: AppSpacing.borderWidth,
                  ),
                ),
                child: Text(
                  category,
                  style: AppTextStyles.caption2Light.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              AppSpacing.hsm,
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.getPriorityColor(priority).withOpacity(isDark ? 0.15 : 0.08),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
                  border: Border.all(
                    color: AppColors.getPriorityColor(priority).withOpacity(isDark ? 0.3 : 0.2),
                    width: AppSpacing.borderWidth,
                  ),
                ),
                child: Text(
                  priority,
                  style: AppTextStyles.caption2Light.copyWith(
                    color: AppColors.getPriorityColor(priority),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.vsm,
          // Title
          Text(
            title,
            style: AppTextStyles.bodyMediumLight.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryStyle,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.vxs,
          // Description
          Text(
            description,
            style: AppTextStyles.caption1Light.copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryStyle,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.vsm,
          // Footer: Days Left
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: AppSpacing.iconSmall,
                color: isDark
                    ? AppColors.textTertiaryDark
                    : AppColors.textSecondaryStyle,
              ),
              AppSpacing.hxs,
              Text(
                daysLeft,
                style: AppTextStyles.caption2Light.copyWith(
                  color: isDark
                      ? AppColors.textTertiaryDark
                      : AppColors.textSecondaryStyle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
