class NotificationModel {
  final String id;
  final String userId;
  final String title;
  final String message;
  final String type;
  final String? ticketId;
  final String? ticketTitle;
  final bool isRead;
  final DateTime createdAt;
  final Map<String, dynamic>? data;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.type,
    this.ticketId,
    this.ticketTitle,
    this.isRead = false,
    required this.createdAt,
    this.data,
  });

  // From JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? json['user_id'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? 'info',
      ticketId: json['ticketId'] ?? json['ticket_id'],
      ticketTitle: json['ticketTitle'] ?? json['ticket_title'],
      isRead: json['isRead'] ?? json['is_read'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      data: json['data'],
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'message': message,
      'type': type,
      'ticketId': ticketId,
      'ticketTitle': ticketTitle,
      'isRead': isRead,
      'createdAt': createdAt.toIso8601String(),
      'data': data,
    };
  }

  // Copy with
  NotificationModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? message,
    String? type,
    String? ticketId,
    String? ticketTitle,
    bool? isRead,
    DateTime? createdAt,
    Map<String, dynamic>? data,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      ticketId: ticketId ?? this.ticketId,
      ticketTitle: ticketTitle ?? this.ticketTitle,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      data: data ?? this.data,
    );
  }

  // Mark as read
  NotificationModel markAsRead() {
    return copyWith(isRead: true);
  }

  // Mark as unread
  NotificationModel markAsUnread() {
    return copyWith(isRead: false);
  }

  // Check if notification type is ticket related
  bool get isTicketRelated =>
      type == 'ticket_created' ||
      type == 'ticket_updated' ||
      type == 'ticket_assigned' ||
      type == 'ticket_progress' ||
      type == 'ticket_comment' ||
      type == 'comment_added' ||
      type == 'ticket_closed';

  // Check if notification type is system related
  bool get isSystemRelated =>
      type == 'system' || type == 'maintenance' || type == 'announcement';

  // Get icon based on type
  String get icon {
    switch (type) {
      case 'ticket_created':
        return '🎫';
      case 'ticket_updated':
      case 'ticket_progress':
        return '📝';
      case 'ticket_assigned':
        return '👤';
      case 'ticket_comment':
      case 'comment_added':
        return '💬';
      case 'ticket_resolved':
        return '✅';
      case 'ticket_closed':
        return '🔒';
      case 'system':
        return '⚙️';
      case 'maintenance':
        return '🔧';
      case 'announcement':
        return '📢';
      default:
        return '🔔';
    }
  }

  // Get color based on type
  String get color {
    switch (type) {
      case 'ticket_created':
        return '#3B82F6'; // Blue
      case 'ticket_updated':
      case 'ticket_progress':
        return '#F59E0B'; // Orange
      case 'ticket_assigned':
        return '#8B5CF6'; // Purple
      case 'ticket_comment':
      case 'comment_added':
        return '#10B981'; // Green
      case 'ticket_resolved':
        return '#10B981'; // Green
      case 'ticket_closed':
        return '#34C759'; // Green
      case 'system':
        return '#6B7280'; // Gray
      case 'maintenance':
        return '#EF4444'; // Red
      case 'announcement':
        return '#3B82F6'; // Blue
      default:
        return '#6B7280'; // Gray
    }
  }

  // Get time ago
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inDays > 0) {
      if (difference.inDays == 1) {
        return '1d ago';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}d ago';
      } else if (difference.inDays < 30) {
        final weeks = (difference.inDays / 7).floor();
        return '${weeks}w ago';
      } else {
        final months = (difference.inDays / 30).floor();
        return '${months}mo ago';
      }
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  // Check if notification is recent (within 24 hours)
  bool get isRecent {
    final now = DateTime.now();
    final difference = now.difference(createdAt);
    return difference.inHours < 24;
  }

  // Check if notification is today
  bool get isToday {
    final now = DateTime.now();
    return createdAt.day == now.day &&
        createdAt.month == now.month &&
        createdAt.year == now.year;
  }
}
