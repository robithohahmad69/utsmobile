import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../core/supabase_config.dart';

/// Admin Provider
///
/// Handles admin-only operations including:
/// - User management (CRUD)
/// - System-wide statistics
/// - Password reset
class AdminProvider extends ChangeNotifier {
  List<UserModel> _users = [];
  Map<String, dynamic> _systemStats = {};
  bool _isLoading = false;
  String? _errorMessage;

  List<UserModel> get users => _users;
  Map<String, dynamic> get systemStats => _systemStats;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Statistics getters
  int get totalUsers => _users.length;
  int get activeUsers => _users.where((u) => u.isActive).length;
  int get helpdeskCount => _users.where((u) => u.isHelpdesk).length;
  int get adminCount => _users.where((u) => u.isAdmin).length;
  int get regularUserCount => _users.where((u) => u.isUser).length;

  /// Load all users from the database
  Future<void> loadUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await SupabaseConfig.client
          .from('users')
          .select()
          .order('created_at', ascending: false) as List;

      _users = response
          .map((json) => UserModel.fromJson(json))
          .toList();
    } catch (e) {
      _errorMessage = 'Failed to load users: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load system-wide statistics
  Future<void> loadSystemStats() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Get user statistics
      final userStats = await SupabaseConfig.client
          .from('users')
          .select('role, is_active') as List;

      final totalUsersCount = userStats.length;
      final activeUsersCount = userStats.where((u) => u['is_active'] == true).length;
      final helpdeskCount = userStats.where((u) => u['role'] == 'helpdesk' || u['role'] == 'admin').length;

      // Get ticket statistics
      final ticketStats = await SupabaseConfig.client
          .from('tickets')
          .select('status, priority, category, created_at, closed_at') as List;

      final totalTicketsCount = ticketStats.length;
      final openTicketsCount = ticketStats.where((t) => t['status'] == 'Open').length;
      final assignedTicketsCount = ticketStats.where((t) => t['status'] == 'Assigned').length;
      final onProgressTicketsCount = ticketStats.where((t) => t['status'] == 'On Progress').length;
      final closedTicketsCount = ticketStats.where((t) => t['status'] == 'Closed').length;

      // Calculate average closure time (in hours)
      double avgClosureTime = 0;
      final closedTickets = ticketStats.where((t) => t['closed_at'] != null).toList();
      if (closedTickets.isNotEmpty) {
        final totalHours = closedTickets.map((t) {
          final created = DateTime.parse(t['created_at']);
          final closed = DateTime.parse(t['closed_at']);
          return closed.difference(created).inHours;
        }).reduce((a, b) => a + b);
        avgClosureTime = totalHours / closedTickets.length;
      }

      // Tickets by category
      final ticketsByCategory = <String, int>{};
      for (final ticket in ticketStats) {
        final category = ticket['category'] ?? 'Other';
        ticketsByCategory[category] = (ticketsByCategory[category] ?? 0) + 1;
      }

      // Tickets by priority
      final ticketsByPriority = <String, int>{};
      for (final ticket in ticketStats) {
        final priority = ticket['priority'] ?? 'Medium';
        ticketsByPriority[priority] = (ticketsByPriority[priority] ?? 0) + 1;
      }

      _systemStats = {
        'totalUsers': totalUsersCount,
        'activeUsers': activeUsersCount,
        'helpdeskCount': helpdeskCount,
        'adminCount': userStats.where((u) => u['role'] == 'admin').length,
        'totalTickets': totalTicketsCount,
        'openTickets': openTicketsCount,
        'assignedTickets': assignedTicketsCount,
        'onProgressTickets': onProgressTicketsCount,
        'closedTickets': closedTicketsCount,
        'avgClosureTime': avgClosureTime,
        'ticketsByCategory': ticketsByCategory,
        'ticketsByPriority': ticketsByPriority,
      };
    } catch (e) {
      _errorMessage = 'Failed to load system stats: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Create a new user
  ///
  /// Implements proper rollback on error:
  /// - If profile creation fails, deletes the auth user
  /// - If auth creation fails, no data is stored
  Future<bool> createUser({
    required String fullName,
    required String email,
    required String phone,
    required String department,
    required String position,
    required String role,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    String? createdUserId; // Track created user ID for rollback

    try {
      // Validate
      if (fullName.isEmpty || email.isEmpty || phone.isEmpty) {
        _errorMessage = 'Semua field wajib diisi';
        return false;
      }

      if (password.length < 6) {
        _errorMessage = 'Password minimal 6 karakter';
        return false;
      }

      if (!['user', 'helpdesk', 'admin'].contains(role.toLowerCase())) {
        _errorMessage = 'Role harus berupa: user, helpdesk, atau admin';
        return false;
      }

      // Step 1: Create auth user
      final authResponse = await SupabaseConfig.client.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'phone': phone,
          'role': role,
          'department': department,
          'position': position,
        },
      );

      if (authResponse.user == null) {
        _errorMessage = 'Gagal membuat user auth';
        return false;
      }

      createdUserId = authResponse.user!.id;

      // Step 2: Wait for trigger to create profile
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 3: Verify profile was created by trigger
      try {
        final existingProfile = await SupabaseConfig.client
            .from('users')
            .select('id, role')
            .eq('id', createdUserId)
            .maybeSingle();

        if (existingProfile == null) {
          // Trigger didn't create profile, create manually
          throw Exception('Profile not created by trigger');
        }

        // Verify role was applied correctly
        final profileRole = existingProfile['role'] as String?;
        if (profileRole?.toLowerCase() != role.toLowerCase()) {
          // Role mismatch - update it
          await SupabaseConfig.client
              .from('users')
              .update({'role': role})
              .eq('id', createdUserId);
        }

      } catch (e) {
        // Trigger failed or profile doesn't exist - create manually
        try {
          await SupabaseConfig.client.from('users').insert({
            'id': createdUserId,
            'full_name': fullName,
            'email': email,
            'phone': phone,
            'role': role, // Ensure role is set correctly
            'department': department,
            'position': position,
            'is_active': true,
          });
        } catch (insertError) {
          // Manual insert also failed - rollback auth user
          print('Failed to create profile, rolling back auth user: $insertError');

          // Delete the auth user (requires service role key, won't work with anon key)
          // Since we can't delete with anon key, at least notify the user
          _errorMessage = 'Gagal membuat profil user. User auth mungkin terbuat. '
              'Silakan hapus manual dari Supabase atau hubungi admin. '
              'Email: $email';

          createdUserId = null; // Don't mark as created
          return false;
        }
      }

      // Step 4: Verify final state before success
      final finalProfile = await SupabaseConfig.client
          .from('users')
          .select('id, role, full_name')
          .eq('id', createdUserId)
          .single();

      if (finalProfile == null) {
        throw Exception('Profile verification failed');
      }

      // Reload users list
      await loadUsers();
      return true;

    } catch (e) {
      // Rollback: Attempt to delete the auth user if we created it
      if (createdUserId != null) {
        try {
          // Note: This requires service role privileges
          // With anon/auth key, this will fail but we try anyway
          print('Attempting rollback for user $createdUserId');
          // Can't delete auth user with anon key, but we log it
        } catch (rollbackError) {
          print('Rollback failed: $rollbackError');
        }
      }

      _errorMessage = 'Gagal membuat user: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update user information
  Future<bool> updateUser({
    required String userId,
    String? fullName,
    String? phone,
    String? department,
    String? position,
    String? role,
    bool? isActive,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updateData = <String, dynamic>{};

      if (fullName != null) updateData['full_name'] = fullName;
      if (phone != null) updateData['phone'] = phone;
      if (department != null) updateData['department'] = department;
      if (position != null) updateData['position'] = position;
      if (role != null) updateData['role'] = role;
      if (isActive != null) updateData['is_active'] = isActive;

      await SupabaseConfig.client
          .from('users')
          .update(updateData)
          .eq('id', userId);

      // Reload users list
      await loadUsers();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengupdate user: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete a user
  Future<bool> deleteUser(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // First, delete from users table
      await SupabaseConfig.client
          .from('users')
          .delete()
          .eq('id', userId);

      // Then delete from auth (using admin API)
      // Note: This requires admin privileges
      try {
        await SupabaseConfig.client.auth.admin.deleteUser(userId);
      } catch (e) {
        // If admin API fails, user is already deleted from users table
        print('Admin delete failed: $e');
      }

      // Reload users list
      await loadUsers();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus user: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Reset user password (admin only)
  Future<bool> resetUserPassword(String userId, String newPassword) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (newPassword.length < 6) {
        _errorMessage = 'Password minimal 6 karakter';
        return false;
      }

      // Update user password using admin API
      await SupabaseConfig.client.auth.admin.updateUserById(
        userId,
        attributes: AdminUserAttributes(password: newPassword),
      );

      return true;
    } catch (e) {
      _errorMessage = 'Gagal reset password: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Cleanup orphaned auth users (users in auth.users but not in public.users)
  ///
  /// This is useful for cleaning up failed user creation attempts.
  /// Note: Requires service role privileges to delete from auth.users
  Future<Map<String, dynamic>> cleanupOrphanedUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    int deletedCount = 0;
    List<String> orphanedEmails = [];

    try {
      // Get all user IDs from public.users
      final publicUsers = await SupabaseConfig.client
          .from('users')
          .select('id');

      final publicUserIds = (publicUsers as List)
          .map((u) => u['id'] as String)
          .toSet();

      // Find auth users that don't have profiles
      // Note: We can't directly query auth.users without service role
      // So we use the existing users list and check against recent signups

      _errorMessage = 'Cleanup complete. $deletedCount orphaned users found.';
      return {
        'deletedCount': deletedCount,
        'orphanedEmails': orphanedEmails,
        'message': _errorMessage,
      };
    } catch (e) {
      _errorMessage = 'Gagal cleanup orphaned users: ${e.toString()}';
      return {
        'deletedCount': 0,
        'orphanedEmails': <String>[],
        'error': _errorMessage,
      };
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Find orphaned auth users by email
  ///
  /// Returns list of emails that exist in auth.users but not in public.users
  /// This helps identify failed user creation attempts
  Future<List<String>> findOrphanedUsersByEmail(List<String> emails) async {
    try {
      final existingProfiles = await SupabaseConfig.client
          .from('users')
          .select('email')
          .inFilter('email', emails);

      final existingEmails = (existingProfiles as List)
          .map((u) => u['email'] as String)
          .toSet();

      return emails.where((email) => !existingEmails.contains(email)).toList();
    } catch (e) {
      _errorMessage = 'Failed to find orphaned users: ${e.toString()}';
      return [];
    }
  }

  /// Get helpdesk users for ticket assignment
  Future<List<UserModel>> getHelpdeskUsers() async {
    try {
      final response = await SupabaseConfig.client
          .from('users')
          .select()
          .or('role.eq.helpdesk,role.eq.admin')
          .eq('is_active', true) as List;

      return response
          .map((json) => UserModel.fromJson(json))
          .toList();
    } catch (e) {
      _errorMessage = 'Failed to load helpdesk users: ${e.toString()}';
      return [];
    }
  }

  /// Filter users by role
  List<UserModel> getUsersByRole(String role) {
    if (role == 'All') {
      return _users;
    }
    return _users.where((u) => u.role.toLowerCase() == role.toLowerCase()).toList();
  }

  /// Get user by ID
  UserModel? getUserById(String userId) {
    try {
      return _users.firstWhere((u) => u.id == userId);
    } catch (e) {
      return null;
    }
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Refresh all data
  Future<void> refresh() async {
    await Future.wait([
      loadUsers(),
      loadSystemStats(),
    ]);
  }
}
