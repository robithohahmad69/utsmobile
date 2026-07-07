import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// Segmented Tab untuk Ticket Page
/// Opsi: "In Progress" | "Assigned" | "Completed"
class SegmentedTab extends StatelessWidget {
  final String selectedTab;
  final Function(String) onTabChanged;
  final bool isDark;

  const SegmentedTab({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = ['In Progress', 'Assigned', 'Completed'];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceStyle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
        border: Border.all(
          color: isDark
              ? AppColors.surface3Dark
              : AppColors.borderStyle,
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = selectedTab == tab;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged(tab),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryStyle)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
                ),
                child: Text(
                  tab,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyLight.copyWith(
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? (isDark
                            ? AppColors.surfaceDark
                            : AppColors.surfaceStyle)
                        : (isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryStyle),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
