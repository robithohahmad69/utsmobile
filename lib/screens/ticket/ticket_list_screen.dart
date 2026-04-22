import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../core/constants.dart';
import '../../../providers/ticket_provider.dart';
import '../../../widgets/ticket_card.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/status_badge.dart';

class TicketListScreen extends StatefulWidget {
  const TicketListScreen({super.key});

  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => _FilterDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.myTickets),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(AppSizes.paddingMedium),
            child: SearchTextField(
              controller: _searchController,
              hint: 'Cari tiket...',
              onChanged: (query) {
                context.read<TicketProvider>().searchTickets(query);
              },
            ),
          ),

          // Filter Chips
          Consumer<TicketProvider>(
            builder: (context, ticketProvider, _) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingMedium),
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _FilterChip(
                      label: 'All',
                      isSelected: ticketProvider.tickets.length ==
                          ticketProvider.allTickets.length,
                      onTap: () => ticketProvider.clearFilters(),
                    ),
                    SizedBox(width: AppSizes.marginSmall),
                    _FilterChip(
                      label: AppStrings.open,
                      isSelected: false, // You can track selected filter in provider
                      onTap: () => ticketProvider.filterByStatus('Open'),
                    ),
                    SizedBox(width: AppSizes.marginSmall),
                    _FilterChip(
                      label: 'In Progress',
                      isSelected: false,
                      onTap: () => ticketProvider.filterByStatus('In Progress'),
                    ),
                    SizedBox(width: AppSizes.marginSmall),
                    _FilterChip(
                      label: AppStrings.resolved,
                      isSelected: false,
                      onTap: () => ticketProvider.filterByStatus('Resolved'),
                    ),
                  ],
                ),
              );
            },
          ),

          // Tickets List
          Expanded(
            child: Consumer<TicketProvider>(
              builder: (context, ticketProvider, _) {
                if (ticketProvider.isLoading) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (ticketProvider.tickets.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: theme.colorScheme.onSurface.withOpacity(0.3),
                        ),
                        SizedBox(height: AppSizes.marginMedium),
                        Text(
                          'Tidak ada tiket ditemukan',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: ticketProvider.refreshTickets,
                  child: ListView.builder(
                    padding: EdgeInsets.all(AppSizes.paddingMedium),
                    itemCount: ticketProvider.tickets.length,
                    itemBuilder: (context, index) {
                      final ticket = ticketProvider.tickets[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: AppSizes.marginMedium),
                        child: TicketCard(
                          ticket: ticket,
                          onTap: () => AppRouter.navigateToTicketDetail(
                            context,
                            ticketId: ticket.id,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => AppRouter.navigateToCreateTicket(context),
        child: Icon(Icons.add),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      backgroundColor: theme.colorScheme.surface,
      selectedColor: theme.colorScheme.primary.withOpacity(0.2),
      checkmarkColor: theme.colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurface.withOpacity(0.7),
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }
}

class _FilterDialog extends StatefulWidget {
  @override
  State<_FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<_FilterDialog> {
  String _selectedStatus = 'All';
  String _selectedPriority = 'All';
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text('Filter Tiket'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Filter
          Text(
            'Status',
            style: theme.textTheme.titleSmall,
          ),
          SizedBox(height: AppSizes.marginSmall),
          Wrap(
            spacing: AppSizes.marginSmall,
            runSpacing: AppSizes.marginSmall,
            children: [
              'All', 'Open', 'In Progress', 'Resolved', 'Closed'
            ].map((status) {
              return ChoiceChip(
                label: Text(status),
                selected: _selectedStatus == status,
                onSelected: (selected) {
                  setState(() {
                    _selectedStatus = status;
                  });
                },
              );
            }).toList(),
          ),
          SizedBox(height: AppSizes.marginMedium),

          // Priority Filter
          Text(
            'Prioritas',
            style: theme.textTheme.titleSmall,
          ),
          SizedBox(height: AppSizes.marginSmall),
          Wrap(
            spacing: AppSizes.marginSmall,
            runSpacing: AppSizes.marginSmall,
            children: [
              'All', 'Low', 'Medium', 'High', 'Urgent'
            ].map((priority) {
              return ChoiceChip(
                label: Text(priority),
                selected: _selectedPriority == priority,
                onSelected: (selected) {
                  setState(() {
                    _selectedPriority = priority;
                  });
                },
              );
            }).toList(),
          ),
          SizedBox(height: AppSizes.marginMedium),

          // Category Filter
          Text(
            'Kategori',
            style: theme.textTheme.titleSmall,
          ),
          SizedBox(height: AppSizes.marginSmall),
          Wrap(
            spacing: AppSizes.marginSmall,
            runSpacing: AppSizes.marginSmall,
            children: [
              'All', 'Hardware', 'Software', 'Network', 'Other'
            ].map((category) {
              return ChoiceChip(
                label: Text(category),
                selected: _selectedCategory == category,
                onSelected: (selected) {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            context.read<TicketProvider>().clearFilters();
            Navigator.pop(context);
          },
          child: Text('Reset'),
        ),
        ElevatedButton(
          onPressed: () {
            final ticketProvider = context.read<TicketProvider>();
            if (_selectedStatus != 'All') {
              ticketProvider.filterByStatus(_selectedStatus);
            }
            if (_selectedPriority != 'All') {
              ticketProvider.filterByPriority(_selectedPriority);
            }
            if (_selectedCategory != 'All') {
              ticketProvider.filterByCategory(_selectedCategory);
            }
            Navigator.pop(context);
          },
          child: Text('Terapkan'),
        ),
      ],
    );
  }
}
