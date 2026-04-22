import 'package:flutter/material.dart';
import '../core/constants.dart';
import 'neu_box.dart';

/// Neumorphic Stat Card dengan icon circular container
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final bool isLoading;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final cardIconColor = iconColor ?? AppColors.primaryAccent;

    return NeuCard(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMedium,
        vertical: AppSizes.paddingSmall,
      ),
      child: isLoading
          ? Center(
              child: SizedBox(
                width: AppSizes.iconLarge,
                height: AppSizes.iconLarge,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: cardIconColor,
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon and Value row
                Row(
                  children: [
                    // Circular icon container dengan neumorphic style
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        boxShadow: NeuShadow.raised,
                      ),
                      child: Center(
                        child: Icon(
                          icon,
                          color: cardIconColor,
                          size: AppSizes.iconMedium - 4,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Value
                    Text(
                      value,
                      style: TextStyle(
                        color: cardIconColor,
                        fontSize: AppSizes.fontXLarge,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.marginSmall),
                // Title
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: AppSizes.fontSmall,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
    );
  }
}

/// Data class untuk StatGrid
class StatCardData {
  final String title;
  final String value;
  final IconData icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final bool isLoading;

  StatCardData({
    required this.title,
    required this.value,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
    this.onTap,
    this.isLoading = false,
  });
}

/// Grid dari StatCard dengan neumorphic style
class StatGrid extends StatelessWidget {
  final String title;
  final List<StatCardData> items;
  final int crossAxisCount;
  final double childAspectRatio;
  final double spacing;
  final double runSpacing;

  const StatGrid({
    super.key,
    required this.title,
    required this.items,
    this.crossAxisCount = 2,
    this.childAspectRatio = 1.8, // Increase more to prevent overflow
    this.spacing = AppSizes.marginMedium,
    this.runSpacing = AppSizes.marginMedium,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingMedium),
          child: Text(
            title,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: AppSizes.fontXLarge,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ),
        SizedBox(height: AppSizes.marginMedium),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingMedium),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            crossAxisSpacing: spacing,
            mainAxisSpacing: runSpacing,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return StatCard(
              title: item.title,
              value: item.value,
              icon: item.icon,
              iconColor: item.iconColor,
              backgroundColor: item.backgroundColor,
              onTap: item.onTap,
              isLoading: item.isLoading,
            );
          },
        ),
      ],
    );
  }
}

/// Mini Stat Card untuk horizontal layout
class MiniStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? color;
  final VoidCallback? onTap;

  const MiniStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = color ?? AppColors.primaryAccent;

    return NeuCard(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      padding: EdgeInsets.all(AppSizes.paddingMedium),
      child: Row(
        children: [
          // Icon container
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              boxShadow: NeuShadow.raised,
            ),
            child: Center(
              child: Icon(
                icon,
                color: cardColor,
                size: AppSizes.iconMedium * 0.7,
              ),
            ),
          ),
          SizedBox(width: AppSizes.marginMedium),
          // Value and Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: cardColor,
                    fontSize: AppSizes.fontXLarge,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: AppSizes.fontSmall,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Circular Stat Card dengan progress indicator
class CircularStatCard extends StatelessWidget {
  final String title;
  final int value;
  final int total;
  final Color? color;
  final double size;

  const CircularStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.total,
    this.color,
    this.size = 120,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = color ?? AppColors.primaryAccent;
    final percentage = total > 0 ? value / total : 0.0;

    return NeuCard(
      borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      padding: EdgeInsets.all(AppSizes.paddingMedium),
      child: Column(
        children: [
          SizedBox(
            width: size,
            height: size,
            child: Stack(
              children: [
                // Progress indicator
                Center(
                  child: SizedBox(
                    width: size,
                    height: size,
                    child: CircularProgressIndicator(
                      value: percentage,
                      strokeWidth: 8,
                      backgroundColor: AppColors.surface,
                      valueColor: AlwaysStoppedAnimation<Color>(cardColor),
                    ),
                  ),
                ),
                // Center text
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$value',
                        style: TextStyle(
                          color: cardColor,
                          fontSize: AppSizes.fontXXLarge,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      Text(
                        'of $total',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: AppSizes.fontSmall,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSizes.marginMedium),
          Text(
            title,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: AppSizes.fontMedium,
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Compact Stat Card untuk list view
class CompactStatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const CompactStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return NeuCard(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMedium,
        vertical: AppSizes.paddingSmall,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              boxShadow: NeuShadow.raised,
            ),
            child: Center(
              child: Icon(
                icon,
                color: color,
                size: AppSizes.iconSmall,
              ),
            ),
          ),
          SizedBox(width: AppSizes.marginMedium),
          Text(
            label,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: AppSizes.fontSmall,
              fontFamily: 'Poppins',
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: AppSizes.fontLarge,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}
