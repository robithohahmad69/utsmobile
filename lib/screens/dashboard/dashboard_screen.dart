import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/ticket_provider.dart';
import '../../../providers/notification_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/admin_provider.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_button.dart';
import '../../../widgets/dashboard/donut_progress_chart.dart';
import '../../../widgets/dashboard/pending_project_card.dart';

/// iOS Minimalist Dashboard Screen
/// Clean, flat design with iOS aesthetics
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _chartMode = 'ticket'; // 'ticket' or 'user'

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    final ticketProvider = context.read<TicketProvider>();
    final notificationProvider = context.read<NotificationProvider>();
    final adminProvider = context.read<AdminProvider>();

    await Future.wait([
      ticketProvider.refreshTickets(),
      notificationProvider.refresh(),
      adminProvider.loadUsers(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.backgroundLight,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          color: AppColors.statusOpen,
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                floating: false,
                pinned: true,
                elevation: 0,
                backgroundColor: isDark
                    ? AppColors.surfaceDark
                    : AppColors.surfaceLight,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, ${user?.fullName.split(' ')[0] ?? 'User'}! 👋',
                      style: isDark
                          ? AppTextStyles.headlineDark
                          : AppTextStyles.headlineLight,
                    ),
                    Text(
                      'How can we help you today?',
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
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () {
                      // Navigate to notifications tab
                    },
                  ),
                ],
              ),

              // Content
              SliverPadding(
                padding: AppSpacing.screenPadding,
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Quick Actions
                    _buildQuickActions(isDark),

                    AppSpacing.vlg,

                    // Donut Chart Section
                    Column(
                      children: [
                        // Header with (Dropdown for Admin only)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Statistics',
                              style: isDark
                                  ? AppTextStyles.headlineDark
                                  : AppTextStyles.headlineLight,
                            ),
                            // Dropdown Menu - ONLY FOR ADMIN
                            if (authProvider.isAdmin)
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
                        _buildChart(isDark, authProvider),
                      ],
                    ),

                    AppSpacing.vlg,

                    // Statistics Grid
                    Consumer<TicketProvider>(
                      builder: (context, ticketProvider, _) {
                        return _buildStatsGrid(ticketProvider, isDark);
                      },
                    ),

                    AppSpacing.vlg,

                    // Recent Tickets Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Tickets',
                          style: isDark
                              ? AppTextStyles.headlineDark
                              : AppTextStyles.headlineLight,
                        ),
                        TextButton(
                          onPressed: () {
                            // Navigate to tickets tab
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),

                    AppSpacing.vmd,

                    // Recent Tickets List
                    Consumer<TicketProvider>(
                      builder: (context, ticketProvider, _) {
                        final tickets = ticketProvider.tickets.take(3).toList();

                        if (tickets.isEmpty) {
                          return IosCard(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.inbox_outlined,
                                  size: 48,
                                  color: isDark
                                      ? AppColors.textTertiaryDark
                                      : AppColors.textTertiaryLight,
                                ),
                                AppSpacing.vmd,
                                Text(
                                  'No tickets yet',
                                  style: (isDark
                                          ? AppTextStyles.bodyDark
                                          : AppTextStyles.bodyLight)
                                      .copyWith(
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return Column(
                          children: tickets.map((ticket) {
                            return Padding(
                              padding:
                                  EdgeInsets.only(bottom: AppSpacing.md),
                              child: _buildPendingTicketCard(ticket, isDark),
                            );
                          }).toList(),
                        );
                      },
                    ),

                    AppSpacing.vxxl,
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
     
    );
  }

  Widget _buildQuickActions(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        AppSpacing.vmd,
        Row(
          children: [
            Expanded(
              child: _buildQuickActionCard(
                icon: Icons.add_circle_outline,
                label: 'Create Ticket',
                color: AppColors.statusOpen,
                onTap: () => AppRouter.navigateToCreateTicket(context),
                isDark: isDark,
              ),
            ),
            AppSpacing.hmd,
            Expanded(
              child: _buildQuickActionCard(
                icon: Icons.search,
                label: 'Search',
                color: AppColors.statusInProgress,
                onTap: () {
                  // Navigate to search
                },
                isDark: isDark,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return IosCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: color.withValues(alpha: 0.3),
                width: AppSpacing.borderWidth,
              ),
            ),
            child: Icon(
              icon,
              color: color,
              size: AppSpacing.iconMedium,
            ),
          ),
          AppSpacing.vsm,
          Text(
            label,
            style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light)
                .copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(TicketProvider ticketProvider, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statistics',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        AppSpacing.vmd,
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: AppSpacing.md,
          crossAxisSpacing: AppSpacing.md,
          childAspectRatio: 1.5,
          children: [
            _buildStatCard(
              'Total',
              '${ticketProvider.totalTickets}',
              Icons.confirmation_number_rounded,
              AppColors.statusOpen,
              isDark,
            ),
            _buildStatCard(
              'Open',
              '${ticketProvider.openTickets}',
              Icons.radio_button_unchecked,
              AppColors.statusOpen,
              isDark,
            ),
            _buildStatCard(
              'Assigned',
              '${ticketProvider.assignedTickets}',
              CupertinoIcons.person_circle,
              AppColors.statusAssigned,
              isDark,
            ),
            _buildStatCard(
              'On Progress',
              '${ticketProvider.onProgressTickets}',
              Icons.pending,
              AppColors.statusInProgress,
              isDark,
            ),
            _buildStatCard(
              'Closed',
              '${ticketProvider.closedTickets}',
              Icons.check_circle,
              AppColors.statusClosed,
              isDark,
            ),
          ],
        ),
      ],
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
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: AppSpacing.iconMedium,
          ),
          AppSpacing.vsm,
          Text(
            value,
            style: (isDark ? AppTextStyles.title2Dark : AppTextStyles.title2Light)
                .copyWith(color: color),
          ),
          AppSpacing.vxs,
          Text(
            label,
            style: (isDark
                    ? AppTextStyles.caption2Dark
                    : AppTextStyles.caption2Light)
                .copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingTicketCard(dynamic ticket, bool isDark) {
    return GestureDetector(
      onTap: () {
        AppRouter.navigateToTicketDetail(context, ticketId: ticket.id);
      },
      child: PendingProjectCard(
        id: ticket.id,
        title: ticket.title,
        description: ticket.description,
        category: ticket.category,
        priority: ticket.priority,
        status: ticket.status,
        daysLeft: ticket.timeAgo,
        isDark: isDark,
      ),
    );
  }

  Widget _buildStatusBadge(String status, bool isDark) {
    final color = AppColors.getStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Text(
        status,
        style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light)
            .copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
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

  Widget _buildChart(bool isDark, AuthProvider authProvider) {
    // Non-admin (Helpdesk/User) - HANYA ticket stats mereka sendiri
    if (!authProvider.isAdmin) {
      return Consumer<TicketProvider>(
        builder: (context, ticketProvider, _) {
          return DonutProgressChart(
            mode: 'ticket',
            total: ticketProvider.totalTickets,
            open: ticketProvider.openTickets,
            assigned: ticketProvider.assignedTickets,
            onProgress: ticketProvider.onProgressTickets,
            closed: ticketProvider.closedTickets,
            isDark: isDark,
          );
        },
      );
    }

    // Admin - Bisa switch antara ticket stats dan user stats
    if (_chartMode == 'ticket') {
      // Ticket Statistics (ALL tickets untuk admin)
      return Consumer<TicketProvider>(
        builder: (context, ticketProvider, _) {
          return DonutProgressChart(
            mode: 'ticket',
            total: ticketProvider.totalTickets,
            open: ticketProvider.openTickets,
            assigned: ticketProvider.assignedTickets,
            onProgress: ticketProvider.onProgressTickets,
            closed: ticketProvider.closedTickets,
            isDark: isDark,
          );
        },
      );
    } else {
      // User Statistics (ONLY for Admin)
      return Consumer<AdminProvider>(
        builder: (context, adminProvider, _) {
          return DonutProgressChart(
            mode: 'user',
            total: adminProvider.totalUsers,
            adminCount: adminProvider.adminCount,
            helpdeskCount: adminProvider.helpdeskCount,
            regularUserCount: adminProvider.regularUserCount,
            inactiveUsers: adminProvider.totalUsers - adminProvider.activeUsers,
            isDark: isDark,
          );
        },
      );
    }
  }
}
