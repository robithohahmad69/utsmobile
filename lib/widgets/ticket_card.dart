import 'package:flutter/material.dart';
import '../models/ticket_model.dart';
import '../core/constants.dart';
import 'status_badge.dart';
import 'neu_box.dart';

/// Neumorphic Ticket Card dengan press animation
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
    // FIXED: NeuCard doesn't support onLongPress parameter, only onTap
    return NeuCard(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      padding: EdgeInsets.all(AppSizes.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: ID and Status
          Row(
            children: [
              // ID Badge
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingSmall,
                  vertical: AppSizes.paddingExtraSmall,
                ),
                decoration: BoxDecoration(
                  // FIXED: withOpacity deprecated, use withValues instead
                  color: AppColors.primaryAccent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                  border: Border.all(
                    // FIXED: withOpacity deprecated, use withValues instead
                    color: AppColors.primaryAccent.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  ticket.id,
                  style: TextStyle(
                    color: AppColors.primaryAccent,
                    fontSize: AppSizes.fontSmall,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              const Spacer(),
              StatusBadge(status: ticket.status),
            ],
          ),
          SizedBox(height: AppSizes.marginMedium),

          // Title
          Text(
            ticket.title,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: AppSizes.fontLarge,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: AppSizes.marginSmall),

          // Description
          Text(
            ticket.description,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: AppSizes.fontMedium,
              fontFamily: 'Poppins',
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: AppSizes.marginMedium),

          // Badges: Priority and Category
          Wrap(
            spacing: AppSizes.marginSmall,
            runSpacing: AppSizes.marginSmall,
            children: [
              PriorityBadge(priority: ticket.priority),
              CategoryBadge(category: ticket.category),
            ],
          ),
          SizedBox(height: AppSizes.marginMedium),

          // Footer: Created by and Time
          Row(
            children: [
              Icon(
                Icons.person_outline,
                size: AppSizes.iconSmall,
                color: AppColors.textSecondary,
              ),
              SizedBox(width: AppSizes.marginSmall),
              Expanded(
                child: Text(
                  ticket.createdByName ?? 'Unknown',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: AppSizes.fontSmall,
                    fontFamily: 'Poppins',
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.access_time,
                size: AppSizes.iconSmall,
                color: AppColors.textSecondary,
              ),
              SizedBox(width: AppSizes.marginSmall),
              Text(
                ticket.timeAgo,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: AppSizes.fontSmall,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),

          // Show comment count if there are comments
          if (ticket.comments.isNotEmpty) ...[
            SizedBox(height: AppSizes.marginSmall),
            Row(
              children: [
                Icon(
                  Icons.comment_outlined,
                  size: AppSizes.iconSmall,
                  color: AppColors.textSecondary,
                ),
                SizedBox(width: AppSizes.marginSmall),
                Text(
                  '${ticket.comments.length} ${ticket.comments.length == 1 ? 'comment' : 'comments'}',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: AppSizes.fontSmall,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ],

          // Show assigned info if assigned
          if (ticket.assignedToName != null) ...[
            SizedBox(height: AppSizes.marginSmall),
            Row(
              children: [
                Icon(
                  Icons.assignment_ind_outlined,
                  size: AppSizes.iconSmall,
                  color: AppColors.primaryAccent,
                ),
                SizedBox(width: AppSizes.marginSmall),
                Expanded(
                  child: Text(
                    'Assigned to ${ticket.assignedToName}',
                    style: TextStyle(
                      color: AppColors.primaryAccent,
                      fontSize: AppSizes.fontSmall,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Poppins',
                    ),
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

/// Compact Ticket List Tile dengan neumorphic style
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
    // FIXED: NeuCard doesn't support onLongPress parameter, only onTap
    return NeuCard(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      padding: EdgeInsets.all(AppSizes.paddingMedium),
      child: Row(
        children: [
          // Category Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
              boxShadow: NeuShadow.raised,
            ),
            child: Center(
              child: Text(
                ticket.categoryIcon,
                style: TextStyle(fontSize: AppSizes.fontLarge),
              ),
            ),
          ),
          SizedBox(width: AppSizes.marginMedium),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Status row
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        ticket.title,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: AppSizes.fontMedium,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: AppSizes.marginSmall),
                    StatusBadge(
                      status: ticket.status,
                      fontSize: AppSizes.fontSmall - 2,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingSmall,
                        vertical: 2,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.marginSmall),

                // Description
                Text(
                  ticket.description,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: AppSizes.fontSmall,
                    fontFamily: 'Poppins',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSizes.marginSmall),

                // Priority and Category badges
                Row(
                  children: [
                    PriorityBadge(
                      priority: ticket.priority,
                      fontSize: AppSizes.fontSmall - 2,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingSmall,
                        vertical: 2,
                      ),
                    ),
                    SizedBox(width: AppSizes.marginSmall),
                    CategoryBadge(
                      category: ticket.category,
                      fontSize: AppSizes.fontSmall - 2,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingSmall,
                        vertical: 2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Trailing info
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                ticket.timeAgo,
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: AppSizes.fontSmall,
                  fontFamily: 'Poppins',
                ),
              ),
              if (showAssignedUser && ticket.assignedToName != null)
                Icon(
                  Icons.assignment_ind,
                  size: AppSizes.iconSmall,
                  color: AppColors.primaryAccent,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Priority Badge Widget
class PriorityBadge extends StatelessWidget {
  final String priority;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;

  const PriorityBadge({
    super.key,
    required this.priority,
    this.fontSize,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final priorityLower = priority.toLowerCase();
    Color textColor;
    IconData? icon;

    switch (priorityLower) {
      case 'low':
        textColor = AppColors.priorityLow;
        icon = Icons.arrow_downward;
        break;
      case 'medium':
        textColor = AppColors.priorityMedium;
        icon = Icons.remove;
        break;
      case 'high':
        textColor = AppColors.priorityHigh;
        icon = Icons.arrow_upward;
        break;
      case 'urgent':
        textColor = AppColors.priorityUrgent;
        icon = Icons.priority_high;
        break;
      default:
        textColor = AppColors.textSecondary;
        icon = Icons.help_outline;
    }

    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMedium,
            vertical: AppSizes.paddingSmall,
          ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        boxShadow: NeuShadow.raised,
      ),
      // FIXED: icon is never null (always assigned), remove unnecessary null check
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: fontSize != null ? fontSize! + 4 : AppSizes.iconSmall,
            color: textColor,
          ),
          SizedBox(width: AppSizes.marginSmall),
          Text(
            priority,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize ?? AppSizes.fontSmall,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

/// Category Badge Widget
class CategoryBadge extends StatelessWidget {
  final String category;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;

  const CategoryBadge({
    super.key,
    required this.category,
    this.fontSize,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final categoryLower = category.toLowerCase();
    String emoji;
    Color categoryColor;

    switch (categoryLower) {
      case 'hardware':
        emoji = '💻';
        categoryColor = AppColors.categoryHardware;
        break;
      case 'software':
        emoji = '🔧';
        categoryColor = AppColors.categorySoftware;
        break;
      case 'network':
        emoji = '🌐';
        categoryColor = AppColors.categoryNetwork;
        break;
      default:
        emoji = '📋';
        categoryColor = AppColors.categoryOther;
    }

    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMedium,
            vertical: AppSizes.paddingSmall,
          ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        boxShadow: NeuShadow.raised,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            emoji,
            style: TextStyle(fontSize: fontSize ?? AppSizes.fontMedium),
          ),
          SizedBox(width: AppSizes.marginSmall),
          Text(
            category,
            style: TextStyle(
              color: categoryColor,
              fontSize: fontSize ?? AppSizes.fontSmall,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}
