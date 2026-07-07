import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_shadows.dart';

/// Donut Progress Chart untuk Dashboard
/// Mode 'ticket': Menampilkan distribusi tiket berdasarkan status (Open, In Progress, Closed)
/// Mode 'user': Menampilkan distribusi user berdasarkan role (Admin, Helpdesk, User, Inactive)
class DonutProgressChart extends StatelessWidget {
  final String mode; // 'ticket' or 'user'
  final int total;

  // Ticket stats
  final int? open;
  final int? assigned;
  final int? onProgress;
  final int? closed;

  // User stats
  final int? adminCount;
  final int? helpdeskCount;
  final int? regularUserCount;
  final int? inactiveUsers;

  final bool isDark;

  const DonutProgressChart({
    super.key,
    required this.mode,
    required this.total,
    this.open,
    this.assigned,
    this.onProgress,
    this.closed,
    this.adminCount,
    this.helpdeskCount,
    this.regularUserCount,
    this.inactiveUsers,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.lgPadding,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceStyle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        children: [
          // Donut Chart
          SizedBox(
            height: 180,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Donut Chart based on mode
                PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 60,
                    sections: _buildPieSections(),
                  ),
                ),
                // Center Text
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$total',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryStyle,
                      ),
                    ),
                    AppSpacing.vxs,
                    Text(
                      mode == 'ticket' ? 'Total Ticket' : 'Total User',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryStyle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppSpacing.vlg,
          // Legend based on mode
          _buildLegend(isDark),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildPieSections() {
    if (mode == 'ticket') {
      // Ticket Statistics: Open, In Progress, Closed
      final onProgressTotal = (onProgress ?? 0) + (assigned ?? 0);

      return [
        // Open - Orange
        if ((open ?? 0) > 0)
          PieChartSectionData(
            value: (open ?? 0).toDouble(),
            color: AppColors.orange,
            radius: 40,
            title: '',
          ),
        // In Progress (Assigned + On Progress) - Indigo
        if (onProgressTotal > 0)
          PieChartSectionData(
            value: onProgressTotal.toDouble(),
            color: AppColors.indigo,
            radius: 40,
            title: '',
          ),
        // Closed - Green (changed from Deep Purple)
        if ((closed ?? 0) > 0)
          PieChartSectionData(
            value: (closed ?? 0).toDouble(),
            color: AppColors.green,
            radius: 40,
            title: '',
          ),
      ];
    } else {
      // User Statistics: Admin, Helpdesk, User, Inactive
      return [
        // Admin - Indigo
        if ((adminCount ?? 0) > 0)
          PieChartSectionData(
            value: (adminCount ?? 0).toDouble(),
            color: AppColors.indigo,
            radius: 40,
            title: '',
          ),
        // Helpdesk - Orange
        if ((helpdeskCount ?? 0) > 0)
          PieChartSectionData(
            value: (helpdeskCount ?? 0).toDouble(),
            color: AppColors.orange,
            radius: 40,
            title: '',
          ),
        // Regular User - Green
        if ((regularUserCount ?? 0) > 0)
          PieChartSectionData(
            value: (regularUserCount ?? 0).toDouble(),
            color: AppColors.green,
            radius: 40,
            title: '',
          ),
        // Inactive - Gray
        if ((inactiveUsers ?? 0) > 0)
          PieChartSectionData(
            value: (inactiveUsers ?? 0).toDouble(),
            color: isDark ? AppColors.textTertiaryDark : AppColors.textSecondaryStyle,
            radius: 40,
            title: '',
          ),
      ];
    }
  }

  Widget _buildLegend(bool isDark) {
    if (mode == 'ticket') {
      // Ticket Statistics Legend
      final onProgressTotal = (onProgress ?? 0) + (assigned ?? 0);

      return Column(
        children: [
          if ((open ?? 0) > 0)
            _LegendItem(
              color: AppColors.orange,
              label: 'Open',
              value: open ?? 0,
              percentage: total > 0 ? ((open ?? 0) / total * 100).toInt() : 0,
              isDark: isDark,
            ),
          if ((open ?? 0) > 0) AppSpacing.vsm,
          if (onProgressTotal > 0)
            _LegendItem(
              color: AppColors.indigo,
              label: 'In Progress',
              value: onProgressTotal,
              percentage: total > 0 ? (onProgressTotal / total * 100).toInt() : 0,
              isDark: isDark,
            ),
          if (onProgressTotal > 0) AppSpacing.vsm,
          if ((closed ?? 0) > 0)
            _LegendItem(
              color: AppColors.green,
              label: 'Closed',
              value: closed ?? 0,
              percentage: total > 0 ? ((closed ?? 0) / total * 100).toInt() : 0,
              isDark: isDark,
            ),
        ],
      );
    } else {
      // User Statistics Legend
      return Column(
        children: [
          if ((adminCount ?? 0) > 0)
            _LegendItem(
              color: AppColors.indigo,
              label: 'Admin',
              value: adminCount ?? 0,
              percentage: total > 0 ? ((adminCount ?? 0) / total * 100).toInt() : 0,
              isDark: isDark,
            ),
          if ((adminCount ?? 0) > 0) AppSpacing.vsm,
          if ((helpdeskCount ?? 0) > 0)
            _LegendItem(
              color: AppColors.orange,
              label: 'Helpdesk',
              value: helpdeskCount ?? 0,
              percentage: total > 0 ? ((helpdeskCount ?? 0) / total * 100).toInt() : 0,
              isDark: isDark,
            ),
          if ((helpdeskCount ?? 0) > 0) AppSpacing.vsm,
          if ((regularUserCount ?? 0) > 0)
            _LegendItem(
              color: AppColors.green,
              label: 'User',
              value: regularUserCount ?? 0,
              percentage: total > 0 ? ((regularUserCount ?? 0) / total * 100).toInt() : 0,
              isDark: isDark,
            ),
          if ((regularUserCount ?? 0) > 0) AppSpacing.vsm,
          if ((inactiveUsers ?? 0) > 0)
            _LegendItem(
              color: isDark ? AppColors.textTertiaryDark : AppColors.textSecondaryStyle,
              label: 'Inactive',
              value: inactiveUsers ?? 0,
              percentage: total > 0 ? ((inactiveUsers ?? 0) / total * 100).toInt() : 0,
              isDark: isDark,
            ),
        ],
      );
    }
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final int value;
  final int percentage;
  final bool isDark;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.value,
    required this.percentage,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        AppSpacing.hsm,
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryStyle,
            ),
          ),
        ),
        Text(
          '$percentage%',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}
