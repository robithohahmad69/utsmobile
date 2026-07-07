import 'package:flutter/material.dart';
import '../models/ticket_model.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../widgets/ios/ios_card.dart';
import '../widgets/ios/ios_badge.dart';
import 'status_badge.dart';

/// iOS Minimalist Ticket Card
/// Flat design with border, no shadow
class TicketCard extends StatelessWidget {
  final TicketModel ticket;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const TicketCard({
    super.key,
    required this.ticket,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return IosCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: ID and Status
          Row(
            children: [
              // ID Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: (isDark
                          ? AppColors.surface1Dark
                          : AppColors.surface1Light)
                      .withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                  border: Border.all(
                    color: isDark
                        ? AppColors.surface3Dark
                        : AppColors.surface3Light,
                    width: AppSpacing.borderWidth,
                  ),
                ),
                child: Text(
                  '#${ticket.id.substring(0, 8)}',
                  style: (isDark
                          ? AppTextStyles.caption2Dark
                          : AppTextStyles.caption2Light)
                      .copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ),
              const Spacer(),
              IosBadge.status(ticket.status),
            ],
          ),
          AppSpacing.vmd,

          // Title
          Text(
            ticket.title,
            style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.vsm,

          // Description
          Text(
            ticket.description,
            style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight)
                .copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.vmd,

          // Badges: Priority and Category
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              IosBadge.priority(ticket.priority),
              IosBadge.category(ticket.category),
            ],
          ),
          AppSpacing.vmd,

          // Footer: Created by and Time
          Row(
            children: [
              Icon(
                Icons.person_outline,
                size: AppSpacing.iconSmall,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
              AppSpacing.hsm,
              Expanded(
                child: Text(
                  ticket.createdByName ?? 'Unknown',
                  style: (isDark
                          ? AppTextStyles.caption1Dark
                          : AppTextStyles.caption1Light)
                      .copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.access_time,
                size: AppSpacing.iconSmall,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
              AppSpacing.hsm,
              Text(
                ticket.timeAgo,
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

          // Show comment count if there are comments
          if (ticket.comments.isNotEmpty) ...[
            AppSpacing.vsm,
            Row(
              children: [
                Icon(
                  Icons.comment_outlined,
                  size: AppSpacing.iconSmall,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
                AppSpacing.hsm,
                Text(
                  '${ticket.comments.length} ${ticket.comments.length == 1 ? 'comment' : 'comments'}',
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
          ],

          // Show assigned info if assigned
          if (ticket.assignedToName != null) ...[
            AppSpacing.vsm,
            Row(
              children: [
                Icon(
                  Icons.assignment_ind_outlined,
                  size: AppSpacing.iconSmall,
                  color: AppColors.statusOpen,
                ),
                AppSpacing.hsm,
                Expanded(
                  child: Text(
                    'Assigned to ${ticket.assignedToName}',
                    style: (isDark
                            ? AppTextStyles.caption1Dark
                            : AppTextStyles.caption1Light)
                        .copyWith(color: AppColors.statusOpen),
                  overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// iOS Minimalist Ticket List Tile
class TicketListTile extends StatelessWidget {
  final TicketModel ticket;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool showAssignedUser;

  const TicketListTile({
    super.key,
    required this.ticket,
    this.onTap,
    this.onLongPress,
    this.showAssignedUser = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return IosListItemCard(
      onTap: onTap,
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.surface1Dark
              : AppColors.surface1Light,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
          border: Border.all(
            color: isDark
                ? AppColors.surface3Dark
                : AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        child: Center(
          child: Text(
            ticket.categoryIcon,
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
      title: Text(
        ticket.title,
        style: isDark ? AppTextStyles.bodyMediumDark : AppTextStyles.bodyMediumLight,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ticket.description,
            style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight)
                .copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.vxs,
          Row(
            children: [
              IosBadge.priority(ticket.priority),
              AppSpacing.hsm,
              IosBadge.category(ticket.category),
            ],
          ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            ticket.timeAgo,
            style: (isDark
                    ? AppTextStyles.caption2Dark
                    : AppTextStyles.caption2Light)
                .copyWith(
              color: isDark
                  ? AppColors.textTertiaryDark
                  : AppColors.textTertiaryLight,
            ),
          ),
          if (showAssignedUser && ticket.assignedToName != null)
            Icon(
              Icons.assignment_ind,
              size: AppSpacing.iconSmall,
              color: AppColors.statusOpen,
            ),
        ],
      ),
    );
  }
}
