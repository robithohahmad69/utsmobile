import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../core/supabase_config.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Role checks
  bool get isHelpdesk => _currentUser?.isHelpdesk ?? false;
  bool get isAdmin => _currentUser?.isAdmin ?? false;
  bool get isUser => _currentUser?.isUser ?? true;

  AuthProvider() {
    _loadUserSession();
    _listenToAuthChanges();
  }

  // Listen to auth changes dari Supabase
  void _listenToAuthChanges() {
    SupabaseConfig.auth.onAuthStateChange.listen((data) {
      if (data.session == null) {
        _currentUser = null;
        _isLoggedIn = false;
        notifyListeners();
      }
    });
  }

  // Load user session
  Future<void> _loadUserSession() async {
    _isLoading = true;
    notifyListeners();

    try {
      final session = SupabaseConfig.auth.currentSession;
      if (session != null) {
        await _fetchUserProfile(session.user.id);
      }
    } catch (e) {
      _errorMessage = 'Failed to load user session';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch user profile dari tabel users
  Future<void> _fetchUserProfile(String userId) async {
    try {
      final response = await SupabaseConfig.client
          .from('users')
          .select()
          .eq('id', userId)
          .single();

      // Debug: Log raw response from Supabase
      print('DEBUG: Raw user profile from Supabase: $response');
      print('DEBUG: Role field value: ${response['role']}');
      print('DEBUG: Role type: ${response['role'].runtimeType}');

      _currentUser = UserModel.fromJson(response);

      // Debug: Log parsed user model
      print('DEBUG: Parsed user role: ${_currentUser?.role}');
      print('DEBUG: isAdmin getter: ${_currentUser?.isAdmin}');
      print('DEBUG: isUser getter: ${_currentUser?.isUser}');

      _isLoggedIn = true;
      notifyListeners();
    } catch (e) {
      print('Error fetching user profile: $e');
    }
  }

  // Login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await SupabaseConfig.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        await _fetchUserProfile(response.user!.id);
        return true;
      }

      _errorMessage = 'Email atau password salah';
      return false;
    } catch (e) {
      _errorMessage = 'Login gagal: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Register
  Future<bool> register({
    required String fullName,
    required String email,
    required String phone,
    String? department,
    String? position,
    String role = 'user',
    required String password,
    required String confirmPassword,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Validate
      if (fullName.isEmpty || email.isEmpty || phone.isEmpty) {
        _errorMessage = 'Semua field wajib harus diisi';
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

      // Sign up di Supabase Auth
      final response = await SupabaseConfig.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'phone': phone,
          'role': role,
          'department': department ?? '',
          'position': position ?? '',
        },
      );

      if (response.user != null) {
        // Cek apakah email confirmation diperlukan
        final session = SupabaseConfig.auth.currentSession;

        if (session == null && response.user!.emailConfirmedAt == null) {
          // Email confirmation required
          _errorMessage = 'Registrasi berhasil! Silakan cek email untuk konfirmasi.';
          return false;
        }

        // Tunggu sebentar untuk trigger berjalan
        await Future.delayed(const Duration(milliseconds: 500));

        // Check if trigger created the profile
        bool profileExists = false;
        try {
          final existingProfile = await SupabaseConfig.client
              .from('users')
              .select('role')
              .eq('id', response.user!.id)
              .maybeSingle();
          profileExists = existingProfile != null;
        } catch (e) {
          print('Error checking profile: $e');
        }

        // Create user profile manually if trigger didn't create it
        if (!profileExists) {
          try {
            await SupabaseConfig.client.from('users').insert({
              'id': response.user!.id,
              'full_name': fullName,
              'email': email,
              'phone': phone,
              'role': role,
              'department': department ?? '',
              'position': position ?? '',
              'is_active': true,
            });
            print('✅ User profile created manually with role: $role');
          } catch (e) {
            print('❌ Failed to create user profile: $e');
            _errorMessage = 'Gagal membuat profil user: ${e.toString()}';
            return false;
          }
        } else {
          print('✅ Profile already created by trigger');
        }

        // Auto login - fetch user profile
        await _fetchUserProfile(response.user!.id);

        // Verify login was successful and role is correct
        if (_currentUser != null && _isLoggedIn) {
          print('✅ User logged in successfully with role: ${_currentUser!.role}');
          return true;
        }

        // If profile fetch failed, still return true since user is created
        _currentUser = UserModel(
          id: response.user!.id,
          fullName: fullName,
          email: email,
          phone: phone,
          role: role,
          department: department ?? '',
          position: position ?? '',
          createdAt: DateTime.now(),
        );
        _isLoggedIn = true;
        print('⚠️ Using local user model with role: $role');
        return true;
      }

      _errorMessage = 'Registrasi gagal: User tidak dapat dibuat';
      return false;
    } on AuthException catch (e) {
      _errorMessage = 'Registrasi gagal: ${e.message}';
      return false;
    } catch (e) {
      _errorMessage = 'Registrasi gagal: ${e.toString()}';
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
      await SupabaseConfig.auth.signOut();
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

  // Update profile
  Future<bool> updateProfile({
    String? fullName,
    String? phone,
    String? department,
    String? position,
    String? avatar,
  }) async {
    if (_currentUser == null) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updateData = <String, dynamic>{};
      if (fullName != null) updateData['full_name'] = fullName;
      if (phone != null) updateData['phone'] = phone;
      if (department != null) updateData['department'] = department;
      if (position != null) updateData['position'] = position;
      if (avatar != null) updateData['avatar'] = avatar;

      await SupabaseConfig.client
          .from('users')
          .update(updateData)
          .eq('id', _currentUser!.id);

      // Refresh user data
      await _fetchUserProfile(_currentUser!.id);
      return true;
    } catch (e) {
      _errorMessage = 'Update profil gagal: ${e.toString()}';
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
      if (newPassword.length < 6) {
        _errorMessage = 'Password baru minimal 6 karakter';
        return false;
      }

      if (newPassword != confirmNewPassword) {
        _errorMessage = 'Password baru tidak cocok';
        return false;
      }

      await SupabaseConfig.auth.updateUser(
        UserAttributes(password: newPassword),
      );

      return true;
    } catch (e) {
      _errorMessage = 'Ganti password gagal: ${e.toString()}';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}