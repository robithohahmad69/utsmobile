import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/admin_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/dashboard/donut_progress_chart.dart';

/// iOS Minimalist Admin Dashboard Screen
/// System-wide statistics and analytics for administrators
class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  String _chartMode = 'ticket'; // 'ticket' or 'user'

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    final adminProvider = context.read<AdminProvider>();
    await adminProvider.loadSystemStats();
  }

  String _formatDuration(double hours) {
    if (hours < 1) {
      final minutes = (hours * 60).round();
      return '$minutes min';
    } else if (hours < 24) {
      return '${hours.round()} hr';
    } else {
      final days = (hours / 24).round();
      return '$days day${days > 1 ? 's' : ''}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();
    final adminProvider = context.watch<AdminProvider>();
    final isDark = themeProvider.isDark;

    if (!authProvider.isAdmin) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final stats = adminProvider.systemStats;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        title: Text(
          'Admin Dashboard',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.refresh),
            onPressed: _loadData,
          ),
        ],
      ),
      body: adminProvider.isLoading && stats.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: AppSpacing.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome Section
                  IosCard(
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.statusInProgress,
                                AppColors.priorityHigh,
                              ],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            CupertinoIcons.chart_bar,
                            color: AppColors.surfaceLight,
                            size: 24,
                          ),
                        ),
                        AppSpacing.hlg,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome, Admin!',
                                style: isDark
                                    ? AppTextStyles.headlineDark
                                    : AppTextStyles.headlineLight,
                              ),
                              AppSpacing.vxs,
                              Text(
                                'System statistics overview',
                                style: (isDark
                                        ? AppTextStyles.caption1Dark
                                        : AppTextStyles.caption1Light)
                                    .copyWith(
                                  color: isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.vlg,

                  // Donut Chart Section with Dropdown
                  Column(
                    children: [
                      // Header with Dropdown Menu
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Statistics',
                            style: isDark
                                ? AppTextStyles.headlineDark
                                : AppTextStyles.headlineLight,
                          ),
                          GestureDetector(
                            onTap: _showChartModeMenu,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: AppSpacing.xs,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.surface1Dark
                                    : AppColors.surfaceAltStyle,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.surface3Dark
                                      : AppColors.borderStyle,
                                  width: AppSpacing.borderWidth,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _chartMode == 'ticket' ? 'Ticket Stats' : 'User Stats',
                                    style: AppTextStyles.caption1Light.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: isDark
                                          ? AppColors.textPrimaryDark
                                          : AppColors.textPrimaryStyle,
                                    ),
                                  ),
                                  AppSpacing.hxs,
                                  Icon(
                                    CupertinoIcons.chevron_down,
                                    size: 14,
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryStyle,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.vmd,
                      // Donut Chart
                      _buildChart(isDark, adminProvider),
                    ],
                  ),

                  AppSpacing.vlg,

                  // Performance Metrics Section
                  _buildSectionHeader('Performance Metrics', isDark),
                  AppSpacing.vmd,
                  _buildMetricCard(
                    'Avg Closure Time',
                    _formatDuration(stats['avgClosureTime'] ?? 0.0),
                    CupertinoIcons.clock_fill,
                    AppColors.statusOpen,
                    isDark,
                  ),
                  AppSpacing.vmd,
                  Row(
                    children: [
                      Expanded(
                        child: _buildMetricCard(
                          'Closed',
                          '${stats['closedTickets'] ?? 0}/${stats['totalTickets'] ?? 0}',
                          CupertinoIcons.checkmark_circle,
                          AppColors.statusClosed,
                          isDark,
                        ),
                      ),
                      AppSpacing.hmd,
                      Expanded(
                        child: _buildMetricCard(
                          'Open',
                          '${stats['openTickets'] ?? 0}/${stats['totalTickets'] ?? 0}',
                          CupertinoIcons.circle,
                          AppColors.statusOpen,
                          isDark,
                        ),
                      ),
                    ],
                  ),

                  AppSpacing.vlg,

                  // Quick Actions
                  _buildSectionHeader('Quick Actions', isDark),
                  AppSpacing.vmd,
                  IosCard(
                    onTap: () => AppRouter.navigateToCreateUser(context),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.statusOpen.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                            border: Border.all(
                              color: AppColors.statusOpen.withValues(alpha: 0.3),
                              width: AppSpacing.borderWidth,
                            ),
                          ),
                          child: Icon(
                            CupertinoIcons.person_badge_plus,
                            color: AppColors.statusOpen,
                            size: AppSpacing.iconMedium,
                          ),
                        ),
                        AppSpacing.hlg,
                        Expanded(
                          child: Text(
                            'Add New User',
                            style: isDark
                                ? AppTextStyles.bodyMediumDark
                                : AppTextStyles.bodyMediumLight,
                          ),
                        ),
                        Icon(
                          CupertinoIcons.chevron_right,
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                          size: AppSpacing.iconMedium,
                        ),
                      ],
                    ),
                  ),
                  AppSpacing.vmd,
                  IosCard(
                    onTap: () => AppRouter.navigateToAdminSettings(context),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.statusInProgress
                                .withValues(alpha: 0.1),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSmall),
                            border: Border.all(
                              color: AppColors.statusInProgress
                                  .withValues(alpha: 0.3),
                              width: AppSpacing.borderWidth,
                            ),
                          ),
                          child: Icon(
                            CupertinoIcons.settings,
                            color: AppColors.statusInProgress,
                            size: AppSpacing.iconMedium,
                          ),
                        ),
                        AppSpacing.hlg,
                        Expanded(
                          child: Text(
                            'Admin Settings',
                            style: isDark
                                ? AppTextStyles.bodyMediumDark
                                : AppTextStyles.bodyMediumLight,
                          ),
                        ),
                        Icon(
                          CupertinoIcons.chevron_right,
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                          size: AppSpacing.iconMedium,
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.vxxl,
                ],
              ),
            ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Text(
      title,
      style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return IosCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
                size: AppSpacing.iconMedium,
              ),
              AppSpacing.hxs,
              Expanded(
                child: Text(
                  label,
                  style: (isDark
                          ? AppTextStyles.caption2Dark
                          : AppTextStyles.caption2Light)
                      .copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          AppSpacing.vmd,
          Text(
            value,
            style: (isDark ? AppTextStyles.title2Dark : AppTextStyles.title2Light)
                .copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(
    String label,
    String value,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return IosCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: isDark ? 0.15 : 0.1),
              borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
              border: Border.all(
                color: color.withValues(alpha: isDark ? 0.3 : 0.2),
                width: AppSpacing.borderWidth,
              ),
            ),
            child: Icon(
              icon,
              color: color,
              size: AppSpacing.iconMedium,
            ),
          ),
          AppSpacing.hlg,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: (isDark
                          ? AppTextStyles.caption1Dark
                          : AppTextStyles.caption1Light)
                      .copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSpacing.vxs,
                Text(
                  value,
                  style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight)
                      .copyWith(
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showChartModeMenu() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        padding: AppSpacing.lgPadding,
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceStyle,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusDialog),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Option: Ticket Stats
              GestureDetector(
                onTap: () {
                  setState(() => _chartMode = 'ticket');
                  Navigator.pop(context);
                },
                child: Container(
                  padding: AppSpacing.mdPadding,
                  decoration: BoxDecoration(
                    color: _chartMode == 'ticket'
                        ? (isDark
                            ? AppColors.textPrimaryDark.withOpacity(0.1)
                            : AppColors.textPrimaryStyle.withOpacity(0.05))
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.chart_pie,
                        color: _chartMode == 'ticket'
                            ? AppColors.orange
                            : (isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryStyle),
                      ),
                      AppSpacing.hmd,
                      Expanded(
                        child: Text(
                          'Ticket Statistics',
                          style: AppTextStyles.bodyLight.copyWith(
                            fontWeight: _chartMode == 'ticket'
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryStyle,
                          ),
                        ),
                      ),
                      if (_chartMode == 'ticket')
                        Icon(
                          CupertinoIcons.checkmark_circle_fill,
                          color: AppColors.orange,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
              AppSpacing.vsm,
              // Option: User Stats
              GestureDetector(
                onTap: () {
                  setState(() => _chartMode = 'user');
                  Navigator.pop(context);
                },
                child: Container(
                  padding: AppSpacing.mdPadding,
                  decoration: BoxDecoration(
                    color: _chartMode == 'user'
                        ? (isDark
                            ? AppColors.textPrimaryDark.withOpacity(0.1)
                            : AppColors.textPrimaryStyle.withOpacity(0.05))
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.person_2,
                        color: _chartMode == 'user'
                            ? AppColors.indigo
                            : (isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryStyle),
                      ),
                      AppSpacing.hmd,
                      Expanded(
                        child: Text(
                          'User Statistics',
                          style: AppTextStyles.bodyLight.copyWith(
                            fontWeight: _chartMode == 'user'
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryStyle,
                          ),
                        ),
                      ),
                      if (_chartMode == 'user')
                        Icon(
                          CupertinoIcons.checkmark_circle_fill,
                          color: AppColors.indigo,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChart(bool isDark, AdminProvider adminProvider) {
    final stats = adminProvider.systemStats;

    if (_chartMode == 'ticket') {
      // Ticket Statistics
      final openTickets = stats['openTickets'] ?? 0;
      final assignedTickets = stats['assignedTickets'] ?? 0;
      final onProgressTickets = stats['onProgressTickets'] ?? 0;
      final closedTickets = stats['closedTickets'] ?? 0;
      final totalTickets = stats['totalTickets'] ?? 0;

      return DonutProgressChart(
        mode: 'ticket',
        total: totalTickets,
        open: openTickets,
        assigned: assignedTickets,
        onProgress: onProgressTickets,
        closed: closedTickets,
        isDark: isDark,
      );
    } else {
      // User Statistics
      final totalUsers = stats['totalUsers'] ?? 0;
      final adminCount = stats['adminCount'] ?? 0;
      final helpdeskCount = stats['helpdeskCount'] ?? 0;
      final activeUsers = stats['activeUsers'] ?? 0;
      final inactiveUsers = totalUsers - activeUsers;
      final regularUserCount = activeUsers - adminCount - helpdeskCount;

      return DonutProgressChart(
        mode: 'user',
        total: totalUsers,
        adminCount: adminCount,
        helpdeskCount: helpdeskCount,
        regularUserCount: regularUserCount > 0 ? regularUserCount : 0,
        inactiveUsers: inactiveUsers > 0 ? inactiveUsers : 0,
        isDark: isDark,
      );
    }
  }
}