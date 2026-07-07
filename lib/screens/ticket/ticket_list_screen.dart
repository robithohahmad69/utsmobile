import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../providers/ticket_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_input.dart';
import '../../../widgets/ios/ios_button.dart';
import '../../../widgets/ios/ios_badge.dart';
import '../../../widgets/ticket_card.dart';

/// iOS Minimalist Ticket List Screen
class TicketListScreen extends StatefulWidget {
  const TicketListScreen({super.key});

  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  String _getListTitle(TicketProvider ticketProvider) {
    if (ticketProvider.isUser) {
      return 'My Tickets';
    } else if (ticketProvider.isHelpdesk) {
      return 'Assigned Tickets';
    } else {
      return 'All Tickets (Admin)';
    }
  }

  final List<Map<String, dynamic>> _filters = [
    {'value': 'All', 'label': 'All', 'icon': CupertinoIcons.square_list},
    {'value': 'Open', 'label': 'Open', 'icon': CupertinoIcons.circle},
    {'value': 'In Progress', 'label': 'In Progress', 'icon': CupertinoIcons.clock},
    {'value': 'Closed', 'label': 'Closed', 'icon': CupertinoIcons.xmark_circle},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilter(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
    if (filter == 'All') {
      context.read<TicketProvider>().clearFilters();
    } else {
      context.read<TicketProvider>().filterByStatus(filter);
    }
  }

  void _showFilterSheet(bool isDark) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        padding: AppSpacing.xlPadding,
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusDialog),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filter by Status',
                    style: isDark
                        ? AppTextStyles.headlineDark
                        : AppTextStyles.headlineLight,
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() => _selectedFilter = 'All');
                      context.read<TicketProvider>().clearFilters();
                      Navigator.pop(context);
                    },
                    child: const Text('Clear'),
                  ),
                ],
              ),
              AppSpacing.vlg,
              ..._filters.map((filter) {
                return Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.md),
                  child: IosCard(
                    onTap: () {
                      _applyFilter(filter['value'] as String);
                      Navigator.pop(context);
                    },
                    child: Row(
                      children: [
                        Icon(
                          filter['icon'] as IconData,
                          size: AppSpacing.iconMedium,
                          color: _selectedFilter == filter['value']
                              ? AppColors.statusOpen
                              : (isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight),
                        ),
                        AppSpacing.hlg,
                        Text(
                          filter['label'] as String,
                          style: isDark
                              ? AppTextStyles.bodyDark
                              : AppTextStyles.bodyLight,
                        ),
                        const Spacer(),
                        if (_selectedFilter == filter['value'])
                          Icon(
                            CupertinoIcons.checkmark,
                            size: AppSpacing.iconMedium,
                            color: AppColors.statusOpen,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final ticketProvider = context.watch<TicketProvider>();
    final isDark = themeProvider.isDark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        title: Text(
          _getListTitle(ticketProvider),
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.slider_horizontal_3),
            onPressed: () => _showFilterSheet(isDark),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: AppSpacing.screenPadding,
            child: IosSearchInput(
              hint: 'Search tickets...',
              controller: _searchController,
              onChanged: (value) {
                context.read<TicketProvider>().searchTickets(value);
              },
            ),
          ),

          // Filter Chips
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((filter) {
                  final isSelected = _selectedFilter == filter['value'];
                  return Padding(
                    padding: EdgeInsets.only(right: AppSpacing.sm),
                    child: FilterChip(
                      label: Text(filter['label'] as String),
                      selected: isSelected,
                      onSelected: (_) => _applyFilter(filter['value'] as String),
                      selectedColor: AppColors.statusOpen.withValues(alpha: 0.2),
                      checkmarkColor: AppColors.statusOpen,
                      labelStyle: (isDark
                              ? AppTextStyles.bodyMediumDark
                              : AppTextStyles.bodyMediumLight)
                          .copyWith(
                        color: isSelected
                            ? AppColors.statusOpen
                            : (isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.statusOpen
                              : (isDark
                                  ? AppColors.surface3Dark
                                  : AppColors.surface3Light),
                          width: AppSpacing.borderWidth,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          AppSpacing.vmd,

          // Tickets List
          Expanded(
            child: Consumer<TicketProvider>(
              builder: (context, ticketProvider, _) {
                if (ticketProvider.isLoading &&
                    ticketProvider.tickets.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (ticketProvider.tickets.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.ticket,
                          size: 64,
                          color: isDark
                              ? AppColors.textTertiaryDark
                              : AppColors.textTertiaryLight,
                        ),
                        AppSpacing.vlg,
                        Text(
                          'No tickets found',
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

                return RefreshIndicator(
                  onRefresh: () => ticketProvider.refreshTickets(),
                  color: AppColors.statusOpen,
                  child: ListView.separated(
                    padding: AppSpacing.screenPadding,
                    itemCount: ticketProvider.tickets.length,
                    separatorBuilder: (_, __) => AppSpacing.vmd,
                    itemBuilder: (context, index) {
                      final ticket = ticketProvider.tickets[index];
                      return TicketListTile(
                        ticket: ticket,
                        onTap: () {
                          AppRouter.navigateToTicketDetail(
                            context,
                            ticketId: ticket.id,
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFab(isDark),
    );
  }

  Widget _buildFab(bool isDark) {
    return Container(
      width: AppSpacing.buttonMinHeight,
      height: AppSpacing.buttonMinHeight,
      decoration: BoxDecoration(
        color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
        shape: BoxShape.circle,
        border: Border.all(
          color: isDark
              ? AppColors.surface3Dark
              : AppColors.surface3Light,
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => AppRouter.navigateToCreateTicket(context),
          customBorder: const CircleBorder(),
          child: Icon(
            Icons.add,
            color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
            size: AppSpacing.iconMedium,
          ),
        ),
      ),
    );
  }
}
