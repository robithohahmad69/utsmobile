import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/notification_model.dart';
import '../../../providers/notification_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';

/// iOS Minimalist Notification Screen
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadNotifications();
    });
  }

  Future<void> _loadNotifications() async {
    await context.read<NotificationProvider>().refresh();
  }

  Future<void> _markAsRead(NotificationModel notification) async {
    if (!notification.isRead) {
      await context.read<NotificationProvider>().markAsRead(notification.id);
    }
  }

  Future<void> _markAllAsRead() async {
    await context.read<NotificationProvider>().markAllAsRead();
    if (mounted) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      showCupertinoDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
            side: BorderSide(
              color: isDark
                  ? AppColors.surface3Dark
                  : AppColors.surface3Light,
              width: AppSpacing.borderWidth,
            ),
          ),
          title: Row(
            children: [
              Icon(
                CupertinoIcons.checkmark_circle,
                color: AppColors.statusClosed,
                size: AppSpacing.iconLarge,
              ),
              AppSpacing.hmd,
              Text(
                'Done',
                style: isDark
                    ? AppTextStyles.headlineDark
                    : AppTextStyles.headlineLight,
              ),
            ],
          ),
          content: Text(
            'All notifications marked as read',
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

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final notificationProvider = context.watch<NotificationProvider>();
    final isDark = themeProvider.isDark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        title: Text(
          'Notifications',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        actions: [
          if (notificationProvider.unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: Consumer<NotificationProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.notifications.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.bell,
                    size: 64,
                    color: isDark
                        ? AppColors.textTertiaryDark
                        : AppColors.textTertiaryLight,
                  ),
                  AppSpacing.vlg,
                  Text(
                    'No notifications',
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
            onRefresh: () => provider.refresh(),
            color: AppColors.statusOpen,
            child: ListView.separated(
              padding: AppSpacing.screenPadding,
              itemCount: provider.notifications.length,
              separatorBuilder: (_, __) => AppSpacing.vmd,
              itemBuilder: (context, index) {
                final notification = provider.notifications[index];
                return _buildNotificationTile(notification, isDark);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildNotificationTile(NotificationModel notification, bool isDark) {
    final isUnread = !notification.isRead;

    return IosCard(
      onTap: () => _markAsRead(notification),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon container dengan emoji presisi
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isUnread
                  ? _getNotificationColor(notification.type).withValues(alpha: 0.1)
                  : (isDark
                      ? AppColors.surface1Dark
                      : AppColors.surface1Light),
              shape: BoxShape.circle,
              border: Border.all(
                color: isUnread
                    ? _getNotificationColor(notification.type).withValues(alpha: 0.3)
                    : (isDark
                        ? AppColors.surface3Dark
                        : AppColors.surface3Light),
                width: AppSpacing.borderWidth,
              ),
            ),
            child: Center(
              child: Text(
                notification.icon,
                style: TextStyle(
                  fontSize: 22,
                ),
              ),
            ),
          ),
          AppSpacing.hlg,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title dengan badge untuk ticket notifications
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: (isUnread
                                ? AppTextStyles.bodyMediumDark
                                : AppTextStyles.bodyMediumDark)
                            .copyWith(
                          color: isUnread
                              ? _getNotificationColor(notification.type)
                              : (isDark
                                  ? AppColors.textPrimaryDark
                                  : AppColors.textPrimaryLight),
                          fontWeight: isUnread ? FontWeight.w600 : FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (notification.isTicketRelated)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _getNotificationColor(notification.type).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                          border: Border.all(
                            color: _getNotificationColor(notification.type).withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'Tiket',
                          style: AppTextStyles.caption2Light.copyWith(
                            color: _getNotificationColor(notification.type),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
                AppSpacing.vxs,
                // Message
                Text(
                  notification.message,
                  style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight)
                      .copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                    fontSize: 13,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSpacing.vsm,
                // Time dengan lebih presisi
                Row(
                  children: [
                    Icon(
                      CupertinoIcons.clock,
                      size: 12,
                      color: isDark
                          ? AppColors.textTertiaryDark
                          : AppColors.textTertiaryLight,
                    ),
                    AppSpacing.hxs,
                    Text(
                      notification.timeAgo,
                      style: (isDark
                              ? AppTextStyles.caption2Dark
                              : AppTextStyles.caption2Light)
                          .copyWith(
                        color: isDark
                            ? AppColors.textTertiaryDark
                            : AppColors.textTertiaryLight,
                        fontSize: 11,
                      ),
                    ),
                    if (notification.isToday) ...[
                      AppSpacing.hsm,
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.statusOpen.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                        ),
                        child: Text(
                          'Today',
                          style: AppTextStyles.caption2Light.copyWith(
                            color: AppColors.statusOpen,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          AppSpacing.hsm,
          // Unread indicator lebih presisi
          if (isUnread)
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: _getNotificationColor(notification.type),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark
                      ? AppColors.surfaceDark
                      : AppColors.surfaceLight,
                  width: 2,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getNotificationColor(String type) {
    switch (type.toLowerCase()) {
      case 'ticket_created':
        return AppColors.statusOpen; // Blue
      case 'ticket_assigned':
        return const Color(0xFF8B5CF6); // Purple
      case 'ticket_progress':
      case 'ticket_updated':
        return AppColors.statusInProgress; // Orange
      case 'comment_added':
      case 'ticket_comment':
        return AppColors.statusClosed; // Green
      case 'ticket_closed':
      case 'ticket_resolved': // Legacy support, maps to closed
        return const Color(0xFF34C759); // Green
      case 'system':
        return const Color(0xFF6B7280); // Gray
      case 'maintenance':
        return AppColors.priorityHigh; // Red
      case 'announcement':
        return AppColors.statusOpen; // Blue
      default:
        return const Color(0xFF6B7280); // Gray
    }
  }
}
