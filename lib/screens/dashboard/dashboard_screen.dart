import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../core/constants.dart';
import '../../../providers/ticket_provider.dart';
import '../../../providers/notification_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/stat_card.dart';
import '../../../widgets/ticket_card.dart';
import '../../../widgets/neu_box.dart';
import '../../../widgets/custom_text_field.dart';

/// Neumorphic Dashboard Screen
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final ticketProvider = context.read<TicketProvider>();
    final notificationProvider = context.read<NotificationProvider>();

    await Future.wait([
      ticketProvider.refreshTickets(),
      notificationProvider.refresh(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          color: AppColors.primaryAccent,
          backgroundColor: AppColors.surface,
          child: CustomScrollView(
            slivers: [
              // Neumorphic App Bar
              SliverAppBar(
                expandedHeight: 140,
                floating: false,
                pinned: true,
                backgroundColor: AppColors.background,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primaryAccent,
                          AppColors.secondaryAccent,
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(AppSizes.paddingLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Halo, ${user?.fullName?.split(' ')[0] ?? 'User'}! 👋',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: AppSizes.fontXXLarge,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          SizedBox(height: AppSizes.marginSmall),
                          Text(
                            'Apa yang bisa kami bantu hari ini?',
                            style: TextStyle(
                              color: AppColors.textPrimary.withOpacity(0.9),
                              fontSize: AppSizes.fontMedium,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                actions: [
                  // Notification icon button
                  Padding(
                    padding: EdgeInsets.only(right: AppSizes.marginMedium),
                    child: NeuIconButton(
                      icon: Icons.notifications_outlined,
                      onPressed: () {
                        // Navigate to notifications tab
                      },
                      size: 48,
                    ),
                  ),
                ],
              ),

              // Content
              SliverPadding(
                padding: EdgeInsets.all(AppSizes.marginMedium),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Quick Actions
                    _buildQuickActions(),

                    SizedBox(height: AppSizes.marginLarge),

                    // Statistics Grid
                    Consumer<TicketProvider>(
                      builder: (context, ticketProvider, _) {
                        return StatGrid(
                          title: 'Statistik Tiket',
                          items: [
                            StatCardData(
                              title: 'Total Tiket',
                              value: '${ticketProvider.totalTickets}',
                              icon: Icons.confirmation_number_rounded,
                              iconColor: AppColors.primaryAccent,
                            ),
                            StatCardData(
                              title: 'Open',
                              value: '${ticketProvider.openTickets}',
                              icon: Icons.radio_button_unchecked,
                              iconColor: AppColors.statusOpen,
                            ),
                            StatCardData(
                              title: 'In Progress',
                              value: '${ticketProvider.inProgressTickets}',
                              icon: Icons.pending,
                              iconColor: AppColors.statusInProgress,
                            ),
                            StatCardData(
                              title: 'Resolved',
                              value: '${ticketProvider.resolvedTickets}',
                              icon: Icons.check_circle,
                              iconColor: AppColors.statusResolved,
                            ),
                          ],
                        );
                      },
                    ),

                    SizedBox(height: AppSizes.marginLarge),

                    // Recent Tickets Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tiket Terbaru',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: AppSizes.fontXLarge,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Navigate to tickets tab
                          },
                          child: Text(
                            'Lihat Semua',
                            style: TextStyle(
                              color: AppColors.primaryAccent,
                              fontSize: AppSizes.fontMedium,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: AppSizes.marginMedium),

                    // Recent Tickets List
                    Consumer<TicketProvider>(
                      builder: (context, ticketProvider, _) {
                        final tickets = ticketProvider.tickets.take(3).toList();

                        if (tickets.isEmpty) {
                          return NeuBox(
                            padding: EdgeInsets.all(AppSizes.paddingXLarge),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.inbox_outlined,
                                  size: 64,
                                  color: AppColors.textMuted,
                                ),
                                SizedBox(height: AppSizes.marginMedium),
                                Text(
                                  'Belum ada tiket',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: AppSizes.fontLarge,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return Column(
                          children: tickets.map((ticket) {
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: AppSizes.marginMedium,
                              ),
                              child: TicketCard(
                                ticket: ticket,
                                onTap: () {
                                  AppRouter.navigateToTicketDetail(
                                    context,
                                    ticketId: ticket.id,
                                  );
                                },
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),

                    SizedBox(height: AppSizes.marginXLarge),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: NeuButton(
        isPrimary: true,
        width: 56,
        height: 56,
        borderRadius: BorderRadius.circular(16),
        onPressed: () {
          AppRouter.navigateToCreateTicket(context);
        },
        child: Icon(
          Icons.add,
          color: AppColors.textPrimary,
          size: 28,
        ),
      ),
    );
  }

  /// Build Quick Actions section
  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Aksi Cepat',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: AppSizes.fontXLarge,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
        ),
        SizedBox(height: AppSizes.marginMedium),
        Row(
          children: [
            Expanded(
              child: _buildQuickActionCard(
                icon: Icons.add_circle_outline,
                label: 'Buat Tiket',
                color: AppColors.primaryAccent,
                onTap: () => AppRouter.navigateToCreateTicket(context),
              ),
            ),
            SizedBox(width: AppSizes.marginMedium),
            Expanded(
              child: _buildQuickActionCard(
                icon: Icons.search,
                label: 'Cari Tiket',
                color: AppColors.statusInProgress,
                onTap: () {
                  // Navigate to search
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Build individual quick action card
  Widget _buildQuickActionCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return NeuCard(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      padding: EdgeInsets.symmetric(
        vertical: AppSizes.paddingMedium,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              boxShadow: NeuShadow.raised,
            ),
            child: Center(
              child: Icon(
                icon,
                color: color,
                size: AppSizes.iconMedium,
              ),
            ),
          ),
          SizedBox(height: AppSizes.marginSmall),
          Text(
            label,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: AppSizes.fontSmall,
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
