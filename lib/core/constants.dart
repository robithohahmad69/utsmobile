import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart' as ios_colors;
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';

/// Re-export iOS colors for convenience
class AppColors extends ios_colors.AppColors {
  // Additional app-specific colors can be added here
}

/// App Strings - All text constants
class AppStrings {
  // App
  static const String appName = 'UTS Mobile';
  static const String appFullName = 'UTS Mobile - E-Ticketing Helpdesk';

  // Auth
  static const String login = 'Masuk';
  static const String register = 'Daftar';
  static const String logout = 'Keluar';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Konfirmasi Password';
  static const String forgotPassword = 'Lupa Password?';
  static const String noAccount = 'Belum punya akun?';
  static const String hasAccount = 'Sudah punya akun?';
  static const String signUp = 'Daftar Sekarang';
  static const String signIn = 'Masuk Sekarang';
  static const String fullName = 'Nama Lengkap';
  static const String phone = 'Nomor Telepon';
  static const String department = 'Departemen';
  static const String position = 'Posisi';

  // Dashboard & Navigation
  static const String dashboard = 'Dashboard';
  static const String home = 'Beranda';
  static const String tickets = 'Tiket';
  static const String notifications = 'Notifikasi';
  static const String profile = 'Profil';
  static const String settings = 'Pengaturan';

  // Ticket
  static const String ticket = 'Tiket';
  static const String myTickets = 'Tiket Saya';
  static const String createTicket = 'Buat Tiket';
  static const String ticketDetail = 'Detail Tiket';
  static const String ticketId = 'ID Tiket';
  static const String subject = 'Subjek';
  static const String description = 'Deskripsi';
  static const String category = 'Kategori';
  static const String priority = 'Prioritas';
  static const String status = 'Status';
  static const String createdAt = 'Dibuat pada';
  static const String updatedAt = 'Diperbarui pada';
  static const String assignee = 'Penanggung Jawab';
  static const String comment = 'Komentar';
  static const String addComment = 'Tambah Komentar';
  static const String reply = 'Balas';
  static const String attachment = 'Lampiran';
  static const String resolution = 'Solusi';

  // Status
  static const String open = 'Open';
  static const String inProgress = 'In Progress';
  static const String resolved = 'Resolved';
  static const String closed = 'Closed';

  // Priority
  static const String low = 'Low';
  static const String medium = 'Medium';
  static const String high = 'High';
  static const String urgent = 'Urgent';

  // Category
  static const String hardware = 'Hardware';
  static const String software = 'Software';
  static const String network = 'Network';
  static const String other = 'Other';

  // Messages
  static const String success = 'Berhasil';
  static const String error = 'Error';
  static const String warning = 'Peringatan';
  static const String info = 'Informasi';
  static const String loading = 'Memuat...';
  static const String noData = 'Tidak ada data';
  static const String noTickets = 'Belum ada tiket';
  static const String noNotifications = 'Belum ada notifikasi';

  // Validation
  static const String required = 'Field ini wajib diisi';
  static const String emailInvalid = 'Email tidak valid';
  static const String passwordTooShort = 'Password minimal 6 karakter';
  static const String passwordNotMatch = 'Password tidak cocok';
  static const String loginSuccess = 'Login berhasil';
  static const String loginFailed = 'Login gagal';
  static const String registerSuccess = 'Registrasi berhasil';
  static const String registerFailed = 'Registrasi gagal';
  static const String logoutSuccess = 'Logout berhasil';
  static const String ticketCreated = 'Tiket berhasil dibuat';
  static const String ticketUpdated = 'Tiket berhasil diperbarui';
  static const String commentAdded = 'Komentar berhasil ditambahkan';

  // Navigation
  static const String back = 'Kembali';
  static const String next = 'Lanjut';
  static const String submit = 'Kirim';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String delete = 'Hapus';
  static const String edit = 'Edit';
  static const String search = 'Cari';
  static const String filter = 'Filter';
  static const String sort = 'Urutkan';
  static const String close = 'Tutup';

  // Stats
  static const String totalTickets = 'Total Tiket';
  static const String openTickets = 'Tiket Open';
  static const String inProgressTickets = 'Tiket In Progress';
  static const String resolvedTickets = 'Tiket Resolved';

  // Admin
  static const String userManagement = 'Manajemen User';
  static const String createUser = 'Buat User';
  static const String editUser = 'Edit User';
  static const String deleteUser = 'Hapus User';
  static const String resetPassword = 'Reset Password';
  static const String totalUsers = 'Total Pengguna';
  static const String activeUsers = 'Pengguna Aktif';
  static const String helpdeskUsers = 'Helpdesk';
  static const String adminUsers = 'Admin';
  static const String avgResolutionTime = 'Rata-rata Waktu Resolusi';
}

/// App Sizes - Re-exports iOS spacing for convenience
class AppSizes extends AppSpacing {
  // Additional app-specific sizes can be added here
}

/// App Animations
class AppAnimations {
  static const Duration defaultDuration = Duration(milliseconds: 300);
  static const Duration fastDuration = Duration(milliseconds: 150);
  static const Duration slowDuration = Duration(milliseconds: 500);
  static const Duration tabSwitchDuration = Duration(milliseconds: 200);
}

/// Helper to get text style based on theme
class AppText {
  static TextStyle headline(bool isDark) => AppTextStyles.headline(isDark);
  static TextStyle body(bool isDark) => AppTextStyles.body(isDark);
  static TextStyle bodyMedium(bool isDark) => AppTextStyles.bodyMedium(isDark);
  static TextStyle caption(bool isDark) => AppTextStyles.caption1(isDark);
  static TextStyle button(bool isDark) => AppTextStyles.button(isDark);
}
