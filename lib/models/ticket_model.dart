class TicketModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String priority;
  final String status;
  final String createdBy;
  final String? createdByName;
  final String? assignedTo;
  final String? assignedToName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? resolvedAt;
  final DateTime? closedAt;
  final List<TicketComment> comments;
  final List<String>? attachments;
  final String? resolution;

  TicketModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.createdBy,
    this.createdByName,
    this.assignedTo,
    this.assignedToName,
    required this.createdAt,
    required this.updatedAt,
    this.resolvedAt,
    this.closedAt,
    this.comments = const [],
    this.attachments,
    this.resolution,
  });

  // From JSON
  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? 'Other',
      priority: json['priority'] ?? 'Medium',
      status: json['status'] ?? 'Open',
      createdBy: json['createdBy'] ?? json['created_by'] ?? '',
      createdByName: json['createdByName'] ?? json['created_by_name'],
      assignedTo: json['assignedTo'] ?? json['assigned_to'],
      assignedToName: json['assignedToName'] ?? json['assigned_to_name'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
      resolvedAt: json['resolvedAt'] ?? json['resolved_at'] != null
          ? DateTime.parse(json['resolvedAt'] ?? json['resolved_at'])
          : null,
      closedAt: json['closedAt'] ?? json['closed_at'] != null
          ? DateTime.parse(json['closedAt'] ?? json['closed_at'])
          : null,
      comments: (json['comments'] as List<dynamic>?)
              ?.map((e) => TicketComment.fromJson(e))
              .toList() ??
          [],
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      resolution: json['resolution'],
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'status': status,
      'createdBy': createdBy,
      'createdByName': createdByName,
      'assignedTo': assignedTo,
      'assignedToName': assignedToName,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'resolvedAt': resolvedAt?.toIso8601String(),
      'closedAt': closedAt?.toIso8601String(),
      'comments': comments.map((e) => e.toJson()).toList(),
      'attachments': attachments,
      'resolution': resolution,
    };
  }

  // Copy with
  TicketModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? priority,
    String? status,
    String? createdBy,
    String? createdByName,
    String? assignedTo,
    String? assignedToName,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
    DateTime? closedAt,
    List<TicketComment>? comments,
    List<String>? attachments,
    String? resolution,
  }) {
    return TicketModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      createdByName: createdByName ?? this.createdByName,
      assignedTo: assignedTo ?? this.assignedTo,
      assignedToName: assignedToName ?? this.assignedToName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      closedAt: closedAt ?? this.closedAt,
      comments: comments ?? this.comments,
      attachments: attachments ?? this.attachments,
      resolution: resolution ?? this.resolution,
    );
  }

  // Check if ticket is open
  bool get isOpen => status.toLowerCase() == 'open';

  // Check if ticket is assigned
  bool get isAssigned => status.toLowerCase() == 'assigned';

  // Check if ticket is on progress
  bool get isOnProgress => status.toLowerCase() == 'on progress';

  // Check if ticket is resolved (removed, use isClosed now)
  // bool get isResolved => status.toLowerCase() == 'resolved';

  // Check if ticket is closed
  bool get isClosed => status.toLowerCase() == 'closed';

  // Check if ticket is active (not closed)
  bool get isActive => isOpen || isAssigned || isOnProgress;

  // Get status color code
  String get statusColor {
    switch (status.toLowerCase()) {
      case 'open':
        return '#3B82F6'; // Blue
      case 'assigned':
        return '#8B5CF6'; // Purple
      case 'on progress':
        return '#F59E0B'; // Orange
      case 'closed':
        return '#10B981'; // Green
      default:
        return '#6B7280';
    }
  }

  // Get priority color code
  String get priorityColor {
    switch (priority.toLowerCase()) {
      case 'low':
        return '#10B981'; // Green
      case 'medium':
        return '#F59E0B'; // Orange
      case 'high':
        return '#EF4444'; // Red
      case 'urgent':
        return '#DC2626'; // Dark Red
      default:
        return '#6B7280';
    }
  }

  // Get category icon
  String get categoryIcon {
    switch (category.toLowerCase()) {
      case 'hardware':
        return '💻';
      case 'software':
        return '🔧';
      case 'network':
        return '🌐';
      default:
        return '📋';
    }
  }

  // Get time ago
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(updatedAt);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}

class TicketComment {
  final String id;
  final String ticketId;
  final String userId;
  final String userName;
  final String? userAvatar;
  final String comment;
  final bool isInternal;
  final DateTime createdAt;

  TicketComment({
    required this.id,
    required this.ticketId,
    required this.userId,
    required this.userName,
    this.userAvatar,
    required this.comment,
    this.isInternal = false,
    required this.createdAt,
  });

  // From JSON
  factory TicketComment.fromJson(Map<String, dynamic> json) {
    return TicketComment(
      id: json['id'] ?? '',
      ticketId: json['ticketId'] ?? json['ticket_id'] ?? '',
      userId: json['userId'] ?? json['user_id'] ?? '',
      userName: json['userName'] ?? json['user_name'] ?? '',
      userAvatar: json['userAvatar'] ?? json['user_avatar'],
      comment: json['comment'] ?? '',
      isInternal: json['isInternal'] ?? json['is_internal'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : json['created_at'] != null
              ? DateTime.parse(json['created_at'])
              : DateTime.now(),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ticketId': ticketId,
      'userId': userId,
      'userName': userName,
      'userAvatar': userAvatar,
      'comment': comment,
      'isInternal': isInternal,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Get time ago
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
