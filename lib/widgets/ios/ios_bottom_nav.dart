/// iOS Modern Bottom Navigation Bar
/// iOS kekinian dengan 5 item, FAB Plus di tengah, badge positioning yang tepat

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_shadows.dart';

class IosNavDestination {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String? tooltip;
  final bool isFab; // FAB button di tengah (Plus button)

  const IosNavDestination({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.tooltip,
    this.isFab = false,
  });
}

class IosBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<IosNavDestination> destinations;
  final Color? backgroundColor;
  final Color? activeColor;
  final Color? inactiveColor;

  const IosBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.destinations,
    this.backgroundColor,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = backgroundColor ??
        (isDark
            ? AppColors.surfaceDark
            : AppColors.surfaceLight);

    final activeClr = activeColor ?? AppColors.statusOpen;
    final inactiveClr = inactiveColor ??
        (isDark
            ? AppColors.textSecondaryDark
            : AppColors.textSecondaryLight);

    final borderColor = isDark
        ? AppColors.surface2Dark
        : AppColors.surface2Light;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          top: BorderSide(
            color: borderColor,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSpacing.buttonMinHeight + AppSpacing.md,
          child: Row(
            children: [
              // Item 1
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItem(
                    icon: currentIndex == 0 ? destinations[0].activeIcon : destinations[0].icon,
                    label: destinations[0].label,
                    isActive: currentIndex == 0,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(0),
                    tooltip: destinations[0].tooltip,
                  ),
                ),
              ),
              // Item 2
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItem(
                    icon: currentIndex == 1 ? destinations[1].activeIcon : destinations[1].icon,
                    label: destinations[1].label,
                    isActive: currentIndex == 1,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(1),
                    tooltip: destinations[1].tooltip,
                  ),
                ),
              ),
              // Item 3 (FAB if present, regular item otherwise)
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItem(
                    icon: currentIndex == 2 ? destinations[2].activeIcon : destinations[2].icon,
                    label: destinations[2].label,
                    isActive: currentIndex == 2,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(2),
                    tooltip: destinations[2].tooltip,
                  ),
                ),
              ),
              // Item 4
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItem(
                    icon: currentIndex == 3 ? destinations[3].activeIcon : destinations[3].icon,
                    label: destinations[3].label,
                    isActive: currentIndex == 3,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(3),
                    tooltip: destinations[3].tooltip,
                  ),
                ),
              ),
              // Item 5
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItem(
                    icon: currentIndex == 4 ? destinations[4].activeIcon : destinations[4].icon,
                    label: destinations[4].label,
                    isActive: currentIndex == 4,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(4),
                    tooltip: destinations[4].tooltip,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IosNavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;
  final String? tooltip;

  const _IosNavBarItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final color = isActive ? activeColor : inactiveColor;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Tooltip(
        message: tooltip ?? label,
        excludeFromSemantics: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: color,
                size: AppSpacing.iconMedium,
              ),
              AppSpacing.vxs,
              Text(
                label,
                style: (isDark
                        ? AppTextStyles.caption2Dark
                        : AppTextStyles.caption2Light)
                    .copyWith(
                  color: color,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// iOS Bottom Navigation with Badge Support
class IosBottomNavBarWithBadge extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<IosNavDestination> destinations;
  final Map<int, int>? badgeCounts;
  final Color? backgroundColor;
  final Color? activeColor;
  final Color? inactiveColor;

  const IosBottomNavBarWithBadge({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.destinations,
    this.badgeCounts,
    this.backgroundColor,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = backgroundColor ??
        (isDark
            ? AppColors.surfaceDark
            : AppColors.surfaceLight);

    final activeClr = activeColor ?? AppColors.statusOpen;
    final inactiveClr = inactiveColor ??
        (isDark
            ? AppColors.textSecondaryDark
            : AppColors.textSecondaryLight);

    final borderColor = isDark
        ? AppColors.surface2Dark
        : AppColors.surface2Light;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          top: BorderSide(
            color: borderColor,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSpacing.buttonMinHeight + AppSpacing.md,
          child: Row(
            children: [
              // Item 1 - Beranda
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItemWithBadge(
                    icon: currentIndex == 0 ? destinations[0].activeIcon : destinations[0].icon,
                    label: destinations[0].label,
                    isActive: currentIndex == 0,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(0),
                    tooltip: destinations[0].tooltip,
                    badgeCount: badgeCounts?[0],
                    isFab: destinations[0].isFab,
                  ),
                ),
              ),
              // Item 2 - Tiket
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItemWithBadge(
                    icon: currentIndex == 1 ? destinations[1].activeIcon : destinations[1].icon,
                    label: destinations[1].label,
                    isActive: currentIndex == 1,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(1),
                    tooltip: destinations[1].tooltip,
                    badgeCount: badgeCounts?[1],
                    isFab: destinations[1].isFab,
                  ),
                ),
              ),
              // Item 3 - FAB Plus (fixed width, centered)
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItemWithBadge(
                    icon: currentIndex == 2 ? destinations[2].activeIcon : destinations[2].icon,
                    label: destinations[2].label,
                    isActive: currentIndex == 2,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(2),
                    tooltip: destinations[2].tooltip,
                    badgeCount: badgeCounts?[2],
                    isFab: destinations[2].isFab,
                  ),
                ),
              ),
              // Item 4 - Notif
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItemWithBadge(
                    icon: currentIndex == 3 ? destinations[3].activeIcon : destinations[3].icon,
                    label: destinations[3].label,
                    isActive: currentIndex == 3,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(3),
                    tooltip: destinations[3].tooltip,
                    badgeCount: badgeCounts?[3],
                    isFab: destinations[3].isFab,
                  ),
                ),
              ),
              // Item 5 - Profil
              Expanded(
                flex: 1,
                child: Center(
                  child: _IosNavBarItemWithBadge(
                    icon: currentIndex == 4 ? destinations[4].activeIcon : destinations[4].icon,
                    label: destinations[4].label,
                    isActive: currentIndex == 4,
                    activeColor: activeClr,
                    inactiveColor: inactiveClr,
                    onTap: () => onTap(4),
                    tooltip: destinations[4].tooltip,
                    badgeCount: badgeCounts?[4],
                    isFab: destinations[4].isFab,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IosNavBarItemWithBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;
  final String? tooltip;
  final int? badgeCount;
  final bool isFab;

  const _IosNavBarItemWithBadge({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
    this.tooltip,
    this.badgeCount,
    this.isFab = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final color = isActive ? activeColor : inactiveColor;

    // FAB Button (Plus di tengah)
    if (isFab) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppColors.gradientStyle,
              shape: BoxShape.circle,
              boxShadow: AppShadows.fab,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
      );
    }

    // Regular nav item with badge
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Tooltip(
        message: tooltip ?? label,
        excludeFromSemantics: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    color: color,
                    size: AppSpacing.iconMedium,
                  ),
                  AppSpacing.vxs,
                  Text(
                    label,
                    style: (isDark
                            ? AppTextStyles.caption2Dark
                            : AppTextStyles.caption2Light)
                        .copyWith(
                      color: color,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
              // Badge positioning - tepat di atas icon kanan
              if (badgeCount != null && badgeCount! > 0)
                Positioned(
                  top: -4,
                  right: -8,
                  child: _buildBadge(badgeCount!, isDark),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(int count, bool isDark) {
    final badgeColor = AppColors.priorityHigh;
    final badgeTextColor = AppColors.surfaceLight;

    final displayCount = count > 9 ? '9+' : '$count';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: badgeColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          width: 2,
        ),
      ),
      constraints: const BoxConstraints(
        minWidth: 18,
        minHeight: 18,
      ),
      child: Text(
        displayCount,
        style: AppTextStyles.caption2Light.copyWith(
          color: badgeTextColor,
          fontWeight: FontWeight.w700,
          fontSize: 10,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
