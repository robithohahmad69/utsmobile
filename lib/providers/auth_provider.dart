import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../data/dummy_data.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Check if user is logged in
  bool get isHelpdesk => _currentUser?.isHelpdesk ?? false;
  bool get isAdmin => _currentUser?.isAdmin ?? false;
  bool get isUser => _currentUser?.isUser ?? true;

  AuthProvider() {
    _loadUserSession();
  }

  // Load user session from shared preferences
  Future<void> _loadUserSession() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');

      if (userId != null) {
        final user = DummyData.getUserById(userId);
        if (user != null) {
          _currentUser = user;
          _isLoggedIn = true;
        }
      }
    } catch (e) {
      _errorMessage = 'Failed to load user session';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Check demo users
      final demoUsers = DummyData.getDemoUsers();
      final user = demoUsers.firstWhere(
        (u) => u['email'] == email && u['password'] == password,
        orElse: () => {},
      );

      if (user.isNotEmpty) {
        final userModel = DummyData.getUserByEmail(email);
        if (userModel != null) {
          _currentUser = userModel;
          _isLoggedIn = true;

          // Save session
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('userId', userModel.id);
          await prefs.setString('userEmail', userModel.email);
          await prefs.setBool('isLoggedIn', true);

          return true;
        }
      }

      _errorMessage = 'Email atau password salah';
      return false;
    } catch (e) {
      _errorMessage = 'Login gagal. Silakan coba lagi.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Register
  Future<bool> register(
    String fullName,
    String email,
    String phone,
    String password,
    String confirmPassword,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Validate
      if (fullName.isEmpty || email.isEmpty || phone.isEmpty) {
        _errorMessage = 'Semua field harus diisi';
        return false;
      }

      if (password.length < 6) {
        _errorMessage = 'Password minimal 6 karakter';
        return false;
      }

      if (password != confirmPassword) {
        _errorMessage = 'Password tidak cocok';
        return false;
      }

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Check if email already exists
      final existingUser = DummyData.getUserByEmail(email);
      if (existingUser != null) {
        _errorMessage = 'Email sudah terdaftar';
        return false;
      }

      // Create new user (in real app, this would be saved to backend)
      final newUser = UserModel(
        id: 'USR${DateTime.now().millisecondsSinceEpoch}',
        fullName: fullName,
        email: email,
        phone: phone,
        role: 'user',
        department: 'General',
        position: 'Staff',
        createdAt: DateTime.now(),
      );

      _currentUser = newUser;
      _isLoggedIn = true;

      // Save session
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', newUser.id);
      await prefs.setString('userEmail', newUser.email);
      await prefs.setBool('isLoggedIn', true);

      return true;
    } catch (e) {
      _errorMessage = 'Registrasi gagal. Silakan coba lagi.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Logout
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('userId');
      await prefs.remove('userEmail');
      await prefs.remove('isLoggedIn');

      _currentUser = null;
      _isLoggedIn = false;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Logout gagal';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? fullName,
    String? phone,
    String? department,
    String? position,
  }) async {
    if (_currentUser == null) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Update user
      _currentUser = _currentUser!.copyWith(
        fullName: fullName ?? _currentUser!.fullName,
        phone: phone ?? _currentUser!.phone,
        department: department ?? _currentUser!.department,
        position: position ?? _currentUser!.position,
      );

      // Save to shared preferences (in real app, update to backend)
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userName', _currentUser!.fullName);

      return true;
    } catch (e) {
      _errorMessage = 'Update profil gagal';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Change password
  Future<bool> changePassword(
    String currentPassword,
    String newPassword,
    String confirmNewPassword,
  ) async {
    if (_currentUser == null) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Validate
      if (newPassword.length < 6) {
        _errorMessage = 'Password baru minimal 6 karakter';
        return false;
      }

      if (newPassword != confirmNewPassword) {
        _errorMessage = 'Password baru tidak cocok';
        return false;
      }

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // In real app, verify current password with backend
      // For demo, we'll just accept it

      return true;
    } catch (e) {
      _errorMessage = 'Ganti password gagal';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
