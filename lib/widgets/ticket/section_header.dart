import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Section Header untuk Ticket Page
/// Format: "Category (X Assigned)"
class SectionHeader extends StatelessWidget {
  final String title;
  final int count;
  final String suffix; // Default: "Assigned"
  final VoidCallback? onViewAll;
  final bool isDark;

  const SectionHeader({
    super.key,
    required this.title,
    required this.count,
    this.suffix = 'Assigned',
    this.onViewAll,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '$title ($count $suffix)',
          style: AppTextStyles.subheadlineLight.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryStyle,
          ),
        ),
        if (onViewAll != null)
          TextButton(
            onPressed: onViewAll,
            child: Text(
              'View All',
              style: AppTextStyles.footnoteLight.copyWith(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryStyle,
              ),
            ),
          ),
      ],
    );
  }
}
