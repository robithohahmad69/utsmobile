import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/notification_model.dart';
import '../core/supabase_config.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationModel> _notifications = [];
  bool _isLoading = false;
  String? _errorMessage;
  RealtimeChannel? _notificationsChannel;

  List<NotificationModel> get notifications => _notifications;
  List<NotificationModel> get unreadNotifications =>
      _notifications.where((n) => !n.isRead).toList();
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get unreadCount => unreadNotifications.length;

  NotificationProvider() {
    _loadNotifications();
    _subscribeToNotifications();
  }

  @override
  void dispose() {
    _notificationsChannel?.unsubscribe();
    super.dispose();
  }

  // Subscribe to realtime notification changes
  void _subscribeToNotifications() {
    final user = SupabaseConfig.client.auth.currentUser;
    if (user == null) return;

    _notificationsChannel = SupabaseConfig.client
        .channel('public:notifications:user_id=${user.id}')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'notifications',
          callback: (payload) {
            _loadNotifications(); // Refresh when there are changes
          },
        )
        .subscribe();
  }

  // Load notifications
  Future<void> _loadNotifications() async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user == null) {
        _notifications = [];
        return;
      }

      final response = await SupabaseConfig.client
          .from('notifications')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      _notifications = (response as List)
          .map((json) => NotificationModel.fromJson(json))
          .toList();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load notifications: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mark as read
  Future<void> markAsRead(String notificationId) async {
    try {
      await SupabaseConfig.client
          .from('notifications')
          .update({'is_read': true})
          .eq('id', notificationId);

      // Update local state
      final index = _notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        _notifications[index] = _notifications[index].markAsRead();
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Failed to mark as read: ${e.toString()}';
    }
  }

  // Mark all as read
  Future<void> markAllAsRead() async {
    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user == null) return;

      await SupabaseConfig.client
          .from('notifications')
          .update({'is_read': true})
          .eq('user_id', user.id);

      // Update local state
      for (var i = 0; i < _notifications.length; i++) {
        _notifications[i] = _notifications[i].markAsRead();
      }
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to mark all as read: ${e.toString()}';
    }
  }

  // Delete notification
  Future<void> deleteNotification(String notificationId) async {
    try {
      await SupabaseConfig.client
          .from('notifications')
          .delete()
          .eq('id', notificationId);

      _notifications.removeWhere((n) => n.id == notificationId);
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to delete: ${e.toString()}';
    }
  }

  // Create notification (for helpdesk/admin use)
  Future<bool> createNotification({
    required String userId,
    required String title,
    required String message,
    required String type,
    String? ticketId,
    String? ticketTitle,
    Map<String, dynamic>? data,
  }) async {
    try {
      await SupabaseConfig.client.from('notifications').insert({
        'user_id': userId,
        'title': title,
        'message': message,
        'type': type,
        'ticket_id': ticketId,
        'ticket_title': ticketTitle,
        'data': data,
      });
      return true;
    } catch (e) {
      _errorMessage = 'Failed to create notification: ${e.toString()}';
      return false;
    }
  }

  // Refresh
  Future<void> refresh() async {
    await _loadNotifications();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Get notifications by type
  List<NotificationModel> getNotificationsByType(String type) {
    return _notifications.where((n) => n.type == type).toList();
  }

  // Get ticket related notifications
  List<NotificationModel> get ticketNotifications =>
      _notifications.where((n) => n.isTicketRelated).toList();

  // Get system notifications
  List<NotificationModel> get systemNotifications =>
      _notifications.where((n) => n.isSystemRelated).toList();

  // Get today's notifications
  List<NotificationModel> get todayNotifications =>
      _notifications.where((n) => n.isToday).toList();
}
