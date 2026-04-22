import 'package:flutter/material.dart';
import '../models/notification_model.dart';
import '../data/dummy_data.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationModel> _notifications = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<NotificationModel> get notifications => _notifications;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Get unread count
  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  // Get recent notifications (within 24 hours)
  List<NotificationModel> get recentNotifications =>
      _notifications.where((n) => n.isRecent).toList();

  NotificationProvider() {
    _loadNotifications();
  }

  // Load notifications for user
  Future<void> _loadNotifications() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      // In real app, get userId from auth provider
      // For demo, we'll use USR001 (Budi Santoso)
      _notifications = DummyData.getNotificationsByUserId('USR001');

      // Sort by date (newest first)
      _notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      _errorMessage = 'Failed to load notifications';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load notifications for specific user
  Future<void> loadNotificationsForUser(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      _notifications = DummyData.getNotificationsByUserId(userId);

      // Sort by date (newest first)
      _notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      _errorMessage = 'Failed to load notifications';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mark notification as read
  Future<bool> markAsRead(String notificationId) async {
    try {
      final index = _notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        _notifications[index] = _notifications[index].markAsRead();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Failed to mark notification as read';
      return false;
    }
  }

  // Mark all notifications as read
  Future<bool> markAllAsRead() async {
    try {
      _notifications = _notifications.map((n) => n.markAsRead()).toList();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to mark all notifications as read';
      return false;
    }
  }

  // Mark notification as unread
  Future<bool> markAsUnread(String notificationId) async {
    try {
      final index = _notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        _notifications[index] = _notifications[index].markAsUnread();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Failed to mark notification as unread';
      return false;
    }
  }

  // Delete notification
  Future<bool> deleteNotification(String notificationId) async {
    try {
      _notifications.removeWhere((n) => n.id == notificationId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete notification';
      return false;
    }
  }

  // Clear all notifications
  Future<bool> clearAll() async {
    try {
      _notifications.clear();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to clear notifications';
      return false;
    }
  }

  // Add new notification (for demo purposes)
  void addNotification(NotificationModel notification) {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  // Refresh notifications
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

  // Get unread notifications
  List<NotificationModel> get unreadNotifications =>
      _notifications.where((n) => !n.isRead).toList();

  // Get today's notifications
  List<NotificationModel> get todayNotifications =>
      _notifications.where((n) => n.isToday).toList();
}
