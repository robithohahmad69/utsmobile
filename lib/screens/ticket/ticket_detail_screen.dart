import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../providers/ticket_provider.dart';
import '../../../providers/admin_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_button.dart';
import '../../../widgets/ios/ios_badge.dart';
import '../../../widgets/ticket/segmented_tab.dart';
import '../../../widgets/ticket/section_header.dart';
import '../../../widgets/ticket/member_progress_tile.dart';

/// iOS Minimalist Ticket Detail Screen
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
  List<Map<String, dynamic>> _attachments = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadTicket();
    });
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadTicket() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    final ticketProvider = context.read<TicketProvider>();
    ticketProvider.selectTicket(widget.ticketId);
    _attachments = await ticketProvider.loadTicketAttachments(widget.ticketId);

    if (!mounted) return;

    // Auto: Open → Assigned when admin views ticket
    final authProvider = context.read<AuthProvider>();
    final ticket = ticketProvider.selectedTicket;
    if (authProvider.isAdmin && ticket?.isOpen == true) {
      await ticketProvider.acceptTicket(widget.ticketId);
    }

    if (!mounted) return;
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
      final isDark = Theme.of(context).brightness == Brightness.dark;
      showCupertinoDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
            side: BorderSide(
              color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
              width: AppSpacing.borderWidth,
            ),
          ),
          title: Icon(
            CupertinoIcons.checkmark_circle,
            color: AppColors.statusClosed,
            size: AppSpacing.iconLarge,
          ),
          content: Text(
            'Komentar berhasil ditambahkan',
            style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } else if (mounted && ticketProvider.errorMessage != null) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      showCupertinoDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
            side: BorderSide(
              color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
              width: AppSpacing.borderWidth,
            ),
          ),
          title: Icon(
            CupertinoIcons.xmark_circle,
            color: AppColors.statusClosed,
            size: AppSpacing.iconLarge,
          ),
          content: Text(
            ticketProvider.errorMessage ?? 'Terjadi kesalahan',
            style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _showAttachmentDialog(Map<String, dynamic> attachment, String url, bool isDark) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                color: Colors.black54,
                child: Center(
                  child: Container(
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.9),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                      child: Image.network(
                        url,
                        errorBuilder: (c, e, s) => Container(
                          width: 200,
                          height: 200,
                          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(CupertinoIcons.xmark_circle, color: AppColors.statusClosed),
                                AppSpacing.vsm,
                                Text('Gagal memuat gambar'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                color: Colors.black26,
                borderRadius: BorderRadius.circular(20),
                onPressed: () => Navigator.pop(context),
                child: Icon(CupertinoIcons.xmark, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAssignmentDialog(dynamic ticket, bool isDark) async {
    setState(() => _isLoading = true);

    final adminProvider = context.read<AdminProvider>();
    final helpdeskUsers = await adminProvider.getHelpdeskUsers();

    setState(() => _isLoading = false);

    if (!mounted) return;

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
                    'Tugaskan Tiket',
                    style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.pop(context),
                    child: Icon(
                      CupertinoIcons.xmark,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              AppSpacing.vlg,

              if (helpdeskUsers.isEmpty)
                Padding(
                  padding: AppSpacing.xlPadding,
                  child: Column(
                    children: [
                      Icon(
                        CupertinoIcons.person_2,
                        size: 48,
                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                      ),
                      AppSpacing.vmd,
                      Text(
                        'Tidak ada helpdesk tersedia',
                        style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                      ),
                    ],
                  ),
                )
              else
                ...helpdeskUsers.map((user) {
                  final isAssigned = ticket?.assignedTo == user.id;
                  return Padding(
                    padding: EdgeInsets.only(bottom: AppSpacing.sm),
                    child: IosCard(
                      onTap: () async {
                        Navigator.pop(context);
                        setState(() => _isLoading = true);

                        final success = await context.read<TicketProvider>().assignTicket(
                          widget.ticketId,
                          user.id,
                          user.fullName,
                        );

                        if (!mounted) return;
                        setState(() => _isLoading = false);

                        if (success) {
                          showCupertinoDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
                                side: BorderSide(
                                  color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
                                  width: AppSpacing.borderWidth,
                                ),
                              ),
                              title: Icon(
                                CupertinoIcons.checkmark_circle,
                                color: AppColors.statusClosed,
                                size: AppSpacing.iconLarge,
                              ),
                              content: Text(
                                'Tiket telah ditugaskan ke ${user.fullName}',
                                style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('OK'),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight.withOpacity(isDark ? 0.15 : 0.08),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                user.initials,
                                style: TextStyle(
                                  color: AppColors.primaryLight,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          AppSpacing.hlg,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.fullName,
                                  style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  user.role.toUpperCase(),
                                  style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
                                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isAssigned)
                            Icon(
                              CupertinoIcons.checkmark_circle_fill,
                              color: AppColors.primaryLight,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),

              // Unassign option
              if (ticket?.assignedTo != null) ...[
                AppSpacing.vsm,
                IosCard(
                  onTap: () async {
                    Navigator.pop(context);
                    setState(() => _isLoading = true);

                    final success = await context.read<TicketProvider>().assignTicket(
                      widget.ticketId,
                      '',
                      '',
                    );

                    setState(() => _isLoading = false);

                    if (success && mounted) {
                      showCupertinoDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
                            side: BorderSide(
                              color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
                              width: AppSpacing.borderWidth,
                            ),
                          ),
                          title: Icon(
                            CupertinoIcons.checkmark_circle,
                            color: AppColors.statusClosed,
                            size: AppSpacing.iconLarge,
                          ),
                          content: Text(
                            'Penugasan dihapus',
                            style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.xmark_circle,
                        color: AppColors.statusClosed,
                        size: 20,
                      ),
                      AppSpacing.hlg,
                      Text(
                        'Hapus Penugasan',
                        style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                          color: AppColors.statusClosed,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();
    final ticketProvider = context.watch<TicketProvider>();
    final isDark = themeProvider.isDark;

    final canAssign = authProvider.isAdmin;
    final canCloseTicket = authProvider.isHelpdesk;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        leading: IconButton(
          icon: Icon(CupertinoIcons.back, color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Detail Tiket',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
      ),
      body: Consumer<TicketProvider>(
        builder: (context, ticketProvider, _) {
          final ticket = ticketProvider.selectedTicket;

          if (_isLoading || ticket == null) {
            return Center(
              child: CupertinoActivityIndicator(
                color: AppColors.primaryLight,
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: AppSpacing.screenPadding,
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ticket ID and Status
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xs,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight.withOpacity(isDark ? 0.15 : 0.08),
                              borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
                              border: Border.all(
                                color: AppColors.primaryLight.withOpacity(isDark ? 0.3 : 0.2),
                                width: AppSpacing.borderWidth,
                              ),
                            ),
                            child: Text(
                              '#${ticket.id}',
                              style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
                                color: AppColors.primaryLight,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          AppSpacing.hmd,
                          _buildStatusBadge(ticket.status, isDark),
                        ],
                      ),
                      AppSpacing.vlg,

                      // Ticket Progress
                      _buildTicketProgressStepper(ticket, isDark),
                      AppSpacing.vlg,

                      // Title Card
                      IosCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Judul Tiket',
                              style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
                            ),
                            AppSpacing.vxs,
                            Text(
                              ticket.title,
                              style: isDark ? AppTextStyles.title2Dark : AppTextStyles.title2Light,
                            ),
                            AppSpacing.vmd,
                            Text(
                              'Deskripsi',
                              style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
                            ),
                            AppSpacing.vxs,
                            Text(
                              ticket.description,
                              style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                              ),
                            ),
                            // Attachments
                            if (_attachments.isNotEmpty) ...[
                              AppSpacing.vmd,
                              Text(
                                'Lampiran (${_attachments.length})',
                                style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
                              ),
                              AppSpacing.vsm,
                              Wrap(
                                spacing: AppSpacing.sm,
                                runSpacing: AppSpacing.sm,
                                children: _attachments.map((att) {
                                  final url = ticketProvider.getAttachmentUrl(att['file_path']);
                                  return GestureDetector(
                                    onTap: () => _showAttachmentDialog(att, url, isDark),
                                    child: Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                                        border: Border.all(
                                          color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
                                          width: AppSpacing.borderWidth,
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                                        child: Image.network(
                                          url,
                                          width: 80,
                                          height: 80,
                                          fit: BoxFit.cover,
                                          errorBuilder: (c, e, s) => Center(
                                            child: Icon(
                                              CupertinoIcons.doc_text,
                                              color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                      AppSpacing.vlg,

                      // Ticket Details
                      IosCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Detail Tiket',
                              style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
                            ),
                            AppSpacing.vmd,
                            _TicketDetailRow(
                              label: 'Kategori',
                              value: ticket.category,
                              icon: CupertinoIcons.square_list,
                              isDark: isDark,
                            ),
                            _TicketDetailRow(
                              label: 'Prioritas',
                              value: ticket.priority,
                              icon: CupertinoIcons.flag,
                              isDark: isDark,
                              badge: _buildPriorityBadge(ticket.priority, isDark),
                            ),
                            _TicketDetailRow(
                              label: 'Dibuat oleh',
                              value: ticket.createdByName ?? 'Unknown',
                              icon: CupertinoIcons.person,
                              isDark: isDark,
                            ),
                            if (ticket.assignedToName != null)
                              _TicketDetailRow(
                                label: 'Ditugaskan ke',
                                value: ticket.assignedToName!,
                                icon: CupertinoIcons.person_2,
                                isDark: isDark,
                              ),
                            _TicketDetailRow(
                              label: 'Dibuat pada',
                              value: DateFormat('dd MMM yyyy, HH:mm').format(ticket.createdAt),
                              icon: CupertinoIcons.clock,
                              isDark: isDark,
                            ),
                          ],
                        ),
                      ),
                      AppSpacing.vlg,

                      // Member Progress Section (NEW from Style Guide)
                      // TODO: Implement backend progress tracking per assignee
                      // For now showing example implementation with dummy data
                      IosCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SectionHeader(
                              title: 'Progress',
                              count: 1,
                              suffix: 'Member',
                              isDark: isDark,
                            ),
                            AppSpacing.vmd,
                            // Example member progress tile
                            // TODO: Replace with real data from backend when progress tracking is implemented
                            if (ticket.assignedToName != null)
                              MemberProgressTile(
                                name: ticket.assignedToName!,
                                subtitle: DateFormat('dd MMM yyyy, HH:mm').format(ticket.createdAt),
                                percent: 0.65, // TODO: Get real progress from backend
                                isDark: isDark,
                                // avatarUrl: ticket.assignedToAvatar, // TODO: Add avatar field to model
                              )
                            else
                              Padding(
                                padding: AppSpacing.lgPadding,
                                child: Column(
                                  children: [
                                    Icon(
                                      CupertinoIcons.person_2,
                                      size: 48,
                                      color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                    ),
                                    AppSpacing.vsm,
                                    Text(
                                      'Belum ada assignee',
                                      style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      AppSpacing.vlg,

                      // Comments Section
                      IosCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Komentar (${ticket.comments.length})',
                              style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
                            ),
                            AppSpacing.vmd,
                            if (ticket.comments.isEmpty)
                              Padding(
                                padding: AppSpacing.lgPadding,
                                child: Column(
                                  children: [
                                    Icon(
                                      CupertinoIcons.chat_bubble,
                                      size: 48,
                                      color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                    ),
                                    AppSpacing.vsm,
                                    Text(
                                      'Belum ada komentar',
                                      style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                                    ),
                                  ],
                                ),
                              )
                            else
                              ...ticket.comments.map((comment) {
                                return Padding(
                                  padding: EdgeInsets.only(bottom: AppSpacing.md),
                                  child: _CommentTile(comment: comment, isDark: isDark),
                                );
                              }).toList(),
                          ],
                        ),
                      ),
                      AppSpacing.vxl,
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Builder(
        builder: (context) {
          final ticket = ticketProvider.selectedTicket;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (canCloseTicket && (ticket?.isOnProgress == true))
                Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.sm),
                  child: FloatingActionButton(
                    heroTag: 'close',
                    backgroundColor: AppColors.statusClosed,
                    elevation: 0,
                    onPressed: () => _showCloseTicketDialog(isDark),
                    child: Icon(CupertinoIcons.checkmark, color: Colors.white),
                  ),
                ),
              if (canAssign)
                Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.sm),
                  child: FloatingActionButton(
                    heroTag: 'assign',
                    backgroundColor: AppColors.primaryLight,
                    elevation: 0,
                    onPressed: () {
                      _showAssignmentDialog(ticket, isDark);
                    },
                    child: Icon(CupertinoIcons.person_2, color: isDark ? AppColors.surfaceDark : Colors.white),
                  ),
                ),
              FloatingActionButton(
                heroTag: 'comment',
                backgroundColor: AppColors.primaryLight,
                elevation: 0,
                onPressed: () => _showCommentSheet(isDark),
                child: Icon(CupertinoIcons.chat_bubble_text, color: isDark ? AppColors.surfaceDark : Colors.white),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTicketProgressStepper(dynamic ticket, bool isDark) {
    final steps = [
      {'status': 'Open', 'label': 'Dibuat', 'icon': CupertinoIcons.circle},
      {'status': 'Assigned', 'label': 'Diterima Admin', 'icon': CupertinoIcons.person_circle},
      {'status': 'On Progress', 'label': 'Diproses', 'icon': CupertinoIcons.clock},
      {'status': 'Closed', 'label': 'Selesai', 'icon': CupertinoIcons.checkmark_circle},
    ];

    int currentStepIndex = 0;
    for (int i = 0; i < steps.length; i++) {
      if (steps[i]['status'] == ticket.status) {
        currentStepIndex = i;
        break;
      }
    }

    return IosCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                CupertinoIcons.time,
                color: AppColors.primaryLight,
                size: 20,
              ),
              AppSpacing.hsm,
              Text(
                'Progress Tiket',
                style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          AppSpacing.vmd,
          ...steps.asMap().entries.map((entry) {
            final index = entry.key;
            final step = entry.value;
            final isCompleted = index < currentStepIndex;
            final isCurrent = index == currentStepIndex;

            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 32,
                      child: Column(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCompleted || isCurrent
                                  ? AppColors.primaryLight
                                  : (isDark ? AppColors.surface2Dark : AppColors.surface2Light),
                              border: Border.all(
                                color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
                                width: AppSpacing.borderWidth,
                              ),
                            ),
                            child: Center(
                              child: isCompleted
                                  ? Icon(
                                      CupertinoIcons.checkmark,
                                      color: isDark ? AppColors.surfaceDark : Colors.white,
                                      size: 14,
                                    )
                                  : isCurrent
                                      ? Container(
                                          width: 10,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: isDark ? AppColors.surfaceDark : Colors.white,
                                          ),
                                        )
                                      : Icon(
                                          step['icon'] as IconData,
                                          color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                          size: 14,
                                        ),
                            ),
                          ),
                          if (index < steps.length - 1)
                            Container(
                              width: 2,
                              height: 32,
                              decoration: BoxDecoration(
                                color: isCompleted
                                    ? AppColors.primaryLight
                                    : (isDark ? AppColors.surface3Dark : AppColors.surface3Light),
                              ),
                            ),
                        ],
                      ),
                    ),
                    AppSpacing.hsm,
                    Expanded(
                      child: Text(
                        step['label'] as String,
                        style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                          fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w500,
                          color: (isCompleted || isCurrent)
                              ? AppColors.primaryLight
                              : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                        ),
                      ),
                    ),
                  ],
                ),
                if (index < steps.length - 1) AppSpacing.vxs,
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  void _showCommentSheet(bool isDark) {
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
                    'Tambah Komentar',
                    style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.pop(context),
                    child: Icon(
                      CupertinoIcons.xmark,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              AppSpacing.vlg,

              IosCard(
                child: Material(
                  color: Colors.transparent,
                  child: TextField(
                    controller: _commentController,
                    maxLines: 4,
                    minLines: 3,
                    style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                    decoration: InputDecoration(
                      hintText: 'Tulis komentar...',
                      hintStyle: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              AppSpacing.vlg,
              AppSpacing.vlg,

              IosButton(
                text: 'Kirim',
                icon: CupertinoIcons.arrow_up_circle_fill,
                isLoading: _isLoading,
                onPressed: _isLoading ? null : _addComment,
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCloseTicketDialog(bool isDark) async {
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
          side: BorderSide(
            color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        title: Icon(
          CupertinoIcons.checkmark_circle,
          color: AppColors.statusClosed,
          size: AppSpacing.iconLarge,
        ),
        content: Text(
          'Tandai tiket sebagai selesai?',
          style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Selesai', style: TextStyle(color: AppColors.statusClosed)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isLoading = true);
      final success = await context.read<TicketProvider>().closeTicket(widget.ticketId);
      setState(() => _isLoading = false);

      if (success && mounted) {
        showCupertinoDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
              side: BorderSide(
                color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
                width: AppSpacing.borderWidth,
              ),
            ),
            title: Icon(
              CupertinoIcons.checkmark_circle,
              color: AppColors.statusClosed,
              size: AppSpacing.iconLarge,
            ),
            content: Text(
              'Tiket telah diselesaikan',
              style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    }
  }

  Widget _buildStatusBadge(String status, bool isDark) {
    return IosBadge(
      label: status,
      type: _getStatusBadgeType(status),
    );
  }

  IosBadgeType _getStatusBadgeType(String status) {
    // All 3 statuses use the same badge type
    return IosBadgeType.status;
  }

  Widget _buildPriorityBadge(String priority, bool isDark) {
    Color color;
    String label;

    switch (priority.toLowerCase()) {
      case 'urgent':
        color = AppColors.statusClosed;
        label = 'Urgent';
        break;
      case 'high':
        color = AppColors.statusOpen;
        label = 'High';
        break;
      case 'medium':
        color = AppColors.statusInProgress;
        label = 'Medium';
        break;
      case 'low':
        color = AppColors.statusClosed;
        label = 'Low';
        break;
      default:
        color = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
        label = priority;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(isDark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: color.withOpacity(isDark ? 0.3 : 0.2),
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Text(
        label,
        style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return AppColors.statusOpen;
      case 'assigned':
        return const Color(0xFF8B5CF6); // Purple
      case 'on progress':
        return AppColors.statusInProgress;
      case 'closed':
        return AppColors.statusClosed;
      default:
        return AppColors.textSecondaryLight;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return CupertinoIcons.circle;
      case 'assigned':
        return CupertinoIcons.person_circle;
      case 'on progress':
        return CupertinoIcons.clock;
      case 'closed':
        return CupertinoIcons.checkmark_circle;
      default:
        return CupertinoIcons.circle;
    }
  }
}

class _TicketDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool isDark;
  final Widget? badge;

  const _TicketDetailRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.isDark,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(isDark ? 0.15 : 0.08),
              borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
            ),
            child: Icon(
              icon,
              size: 18,
              color: AppColors.primaryLight,
            ),
          ),
          AppSpacing.hmd,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light).copyWith(
                    color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                  ),
                ),
                Text(
                  value,
                  style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (badge != null) badge!,
        ],
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  final dynamic comment;
  final bool isDark;

  const _CommentTile({
    required this.comment,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return IosCard(
      padding: AppSpacing.mdPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    comment.userName[0].toUpperCase(),
                    style: TextStyle(
                      color: isDark ? AppColors.surfaceDark : Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              AppSpacing.hsm,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comment.userName,
                      style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      comment.timeAgo,
                      style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light).copyWith(
                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppSpacing.vsm,
          Text(
            comment.comment,
            style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}
