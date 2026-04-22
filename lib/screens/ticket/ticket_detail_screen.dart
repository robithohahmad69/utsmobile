import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../core/app_router.dart';
import '../../../core/constants.dart';
import '../../../models/ticket_model.dart';
import '../../../providers/ticket_provider.dart';
import '../../../widgets/status_badge.dart';

class TicketDetailScreen extends StatefulWidget {
  final String ticketId;

  const TicketDetailScreen({
    super.key,
    required this.ticketId,
  });

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  final TextEditingController _commentController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadTicket();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadTicket() async {
    setState(() => _isLoading = true);
    context.read<TicketProvider>().selectTicket(widget.ticketId);
    setState(() => _isLoading = false);
  }

  Future<void> _addComment() async {
    if (_commentController.text.trim().isEmpty) return;

    final ticketProvider = context.read<TicketProvider>();

    setState(() => _isLoading = true);

    final success = await ticketProvider.addComment(
      widget.ticketId,
      _commentController.text.trim(),
    );

    setState(() => _isLoading = false);

    if (success && mounted) {
      _commentController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Komentar berhasil ditambahkan'),
          backgroundColor: AppColors.success,
        ),
      );
    } else if (mounted && ticketProvider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ticketProvider.errorMessage!),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _showStatusDialog() {
    final ticket = context.read<TicketProvider>().selectedTicket;
    if (ticket == null) return;

    final statuses = ['Open', 'In Progress', 'Resolved', 'Closed'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Ubah Status Tiket'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: statuses.map((status) {
            return ListTile(
              title: Text(status),
              trailing: ticket.status == status
                  ? Icon(Icons.check, color: AppColors.success)
                  : null,
              onTap: () async {
                Navigator.pop(context);
                setState(() => _isLoading = true);

                final success = await context
                    .read<TicketProvider>()
                    .updateTicketStatus(widget.ticketId, status);

                setState(() => _isLoading = false);

                if (success && mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Status berhasil diubah'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                }
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Tiket'),
        actions: [
          Consumer<TicketProvider>(
            builder: (context, ticketProvider, _) {
              final ticket = ticketProvider.selectedTicket;
              if (ticket == null) return SizedBox();

              return IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  // TODO: Implement edit ticket
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<TicketProvider>(
        builder: (context, ticketProvider, _) {
          final ticket = ticketProvider.selectedTicket;

          if (_isLoading || ticket == null) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppSizes.paddingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ticket ID and Status
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSizes.paddingSmall,
                              vertical: AppSizes.paddingExtraSmall ?? 4.0,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withOpacity(0.1),
                              borderRadius:
                                  BorderRadius.circular(AppSizes.radiusSmall),
                            ),
                            child: Text(
                              ticket.id,
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(width: AppSizes.marginSmall),
                          StatusBadge(status: ticket.status),
                        ],
                      ),
                      SizedBox(height: AppSizes.marginLarge),

                      // Title
                      Text(
                        ticket.title,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSizes.marginMedium),

                      // Description
                      Text(
                        'Deskripsi',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: AppSizes.marginSmall),
                      Text(
                        ticket.description,
                        style: theme.textTheme.bodyMedium,
                      ),
                      SizedBox(height: AppSizes.marginLarge),

                      // Ticket Details
                      _TicketDetailRow(
                        label: 'Kategori',
                        value: ticket.category,
                        icon: Icons.category,
                      ),
                      _TicketDetailRow(
                        label: 'Prioritas',
                        value: ticket.priority,
                        icon: Icons.flag,
                      ),
                      _TicketDetailRow(
                        label: 'Dibuat oleh',
                        value: ticket.createdByName ?? 'Unknown',
                        icon: Icons.person,
                      ),
                      if (ticket.assignedToName != null)
                        _TicketDetailRow(
                          label: 'Ditugaskan ke',
                          value: ticket.assignedToName!,
                          icon: Icons.assignment_ind,
                        ),
                      _TicketDetailRow(
                        label: 'Dibuat pada',
                        value: DateFormat('dd MMM yyyy, HH:mm').format(ticket.createdAt),
                        icon: Icons.access_time,
                      ),
                      _TicketDetailRow(
                        label: 'Diperbarui pada',
                        value: DateFormat('dd MMM yyyy, HH:mm').format(ticket.updatedAt),
                        icon: Icons.update,
                      ),
                      if (ticket.resolvedAt != null)
                        _TicketDetailRow(
                          label: 'Diselesaikan pada',
                          value: DateFormat('dd MMM yyyy, HH:mm').format(ticket.resolvedAt!),
                          icon: Icons.check_circle,
                        ),
                      SizedBox(height: AppSizes.marginLarge),

                      // Comments Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Komentar (${ticket.comments.length})',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.marginMedium),

                      if (ticket.comments.isEmpty)
                        Container(
                          padding: EdgeInsets.all(AppSizes.paddingLarge),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusMedium),
                            border: Border.all(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Belum ada komentar',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface.withOpacity(0.5),
                              ),
                            ),
                          ),
                        )
                      else
                        ...ticket.comments.map((comment) {
                          return _CommentTile(comment: comment);
                        }),
                    ],
                  ),
                ),
              ),

              // Bottom Section - Add Comment
              Container(
                padding: EdgeInsets.all(AppSizes.paddingMedium),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          decoration: InputDecoration(
                            hintText: 'Tulis komentar...',
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(AppSizes.radiusLarge),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: AppSizes.paddingMedium,
                              vertical: AppSizes.paddingMedium,
                            ),
                          ),
                          maxLines: null,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _addComment(),
                        ),
                      ),
                      SizedBox(width: AppSizes.marginMedium),
                      IconButton.filled(
                        onPressed: _isLoading ? null : _addComment,
                        icon: _isLoading
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(Icons.send),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showStatusDialog,
        label: Text('Ubah Status'),
        icon: Icon(Icons.swap_horiz),
      ),
    );
  }
}

class _TicketDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _TicketDetailRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.marginMedium),
      child: Row(
        children: [
          Icon(
            icon,
            size: AppSizes.iconMedium,
            color: theme.colorScheme.onSurface.withOpacity(0.5),
          ),
          SizedBox(width: AppSizes.marginMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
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

class _CommentTile extends StatelessWidget {
  final TicketComment comment;

  const _CommentTile({required this.comment});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: AppSizes.marginMedium),
      padding: EdgeInsets.all(AppSizes.paddingMedium),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(
          color: theme.colorScheme.outline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                child: Text(
                  comment.userName[0].toUpperCase(),
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: AppSizes.marginSmall),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comment.userName,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      comment.timeAgo,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSizes.marginSmall),
          Text(
            comment.comment,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
