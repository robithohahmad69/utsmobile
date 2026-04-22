import 'package:flutter/material.dart';

class AppColors {
  // === NEUMORPHIC COLOR PALETTE ===

  // Primary Background Colors
  static const Color background = Color(0xFF1E1E1E);      // Dark grey utama
  static const Color surface = Color(0xFF252525);         // Dark grey untuk cards

  // Accent Colors (Orange Theme)
  static const Color primaryAccent = Color(0xFFD4520A);   // Dark Orange
  static const Color secondaryAccent = Color(0xFFE8671A); // Light Orange (hover/active)
  static const Color accentGlow = Color(0x26D4520A);      // Orange with 15% opacity

  // Text Colors
  static const Color textPrimary = Color(0xFFF0F0F0);     // White-ish
  static const Color textSecondary = Color(0xFF9E9E9E);   // Grey
  static const Color textMuted = Color(0xFF6B6B6B);       // Darker grey

  // Neumorphic Shadow Colors
  static const Color shadowDark = Color(0xFF141414);      // Dark shadow (kanan-bawah)
  static const Color shadowLight = Color(0xFF2C2C2C);     // Light shadow (kiri-atas)

  // Status Colors (Neumorphic Style)
  static const Color statusOpen = Color(0xFFD4520A);              // Orange
  static const Color statusInProgress = Color(0xFFF59E0B);        // Amber
  static const Color statusResolved = Color(0xFF6B7280);          // Grey muted
  static const Color statusClosed = Color(0xFF4B5563);            // Dark grey

  // Priority Colors
  static const Color priorityLow = Color(0xFF10B981);             // Green
  static const Color priorityMedium = Color(0xFFF59E0B);          // Amber
  static const Color priorityHigh = Color(0xFFEF4444);            // Red
  static const Color priorityUrgent = Color(0xFFDC2626);          // Dark Red

  // Semantic Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Category Colors
  static const Color categoryHardware = Color(0xFF8B5CF6);        // Purple
  static const Color categorySoftware = Color(0xFF06B6D4);        // Cyan
  static const Color categoryNetwork = Color(0xFF10B981);         // Green
  static const Color categoryOther = Color(0xFF6B7280);           // Grey

  // Legacy Colors (untuk compatibility)
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;
}

class AppStrings {
  // App
  static const String appName = 'HelpDesk';
  static const String appFullName = 'E-Ticketing Helpdesk';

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

  // Stats
  static const String totalTickets = 'Total Tiket';
  static const String openTickets = 'Tiket Open';
  static const String inProgressTickets = 'Tiket In Progress';
  static const String resolvedTickets = 'Tiket Resolved';
}

class AppSizes {
  // Margins
  static const double marginSmall = 8.0;
  static const double marginMedium = 16.0;
  static const double marginLarge = 24.0;
  static const double marginXLarge = 32.0;

  // Paddings
  static const double paddingExtraSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius (Neumorphic style - lebih rounded)
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 20.0;
  static const double radiusPill = 50.0; // Untuk badge

  // Font Sizes
  static const double fontSmall = 12.0;
  static const double fontMedium = 14.0;
  static const double fontLarge = 16.0;
  static const double fontXLarge = 18.0;
  static const double fontXXLarge = 20.0;
  static const double fontXXXLarge = 24.0;
  static const double fontXXXXLarge = 32.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  // Neumorphic Shadow Values
  static const double shadowOffset = 4.0;
  static const double shadowBlur = 8.0;
  static const double shadowSpread = 0.0;
  static const double insetShadowOffset = 3.0;
  static const double insetShadowBlur = 6.0;
  static const double insetShadowSpread = 1.0;

  // Bottom Navigation
  static const double bottomNavHeight = 65.0;
  static const double bottomNavIconSize = 24.0;
}

class AppAnimations {
  static const Duration defaultDuration = Duration(milliseconds: 300);
  static const Duration fastDuration = Duration(milliseconds: 150);
  static const Duration slowDuration = Duration(milliseconds: 500);
  static const Duration tabSwitchDuration = Duration(milliseconds: 200);
}

// === NEUMORPHIC SHADOW HELPERS ===

class NeuShadow {
  // Raised shadow (untuk elemen yang timbul)
  static List<BoxShadow> get raised => [
    BoxShadow(
      color: AppColors.shadowDark,
      offset: const Offset(AppSizes.shadowOffset, AppSizes.shadowOffset),
      blurRadius: AppSizes.shadowBlur,
      spreadRadius: AppSizes.shadowSpread,
    ),
    BoxShadow(
      color: AppColors.shadowLight,
      offset: const Offset(-AppSizes.shadowOffset, -AppSizes.shadowOffset),
      blurRadius: AppSizes.shadowBlur,
      spreadRadius: AppSizes.shadowSpread,
    ),
  ];

  // Pressed shadow (untuk elemen yang tertekan)
  // FIXED: Flutter BoxShadow tidak punya parameter 'inset', gunakan gradient/border untuk inset effect
  static List<BoxShadow> get pressed => [
    // Simulasi pressed effect dengan shadow yang lebih kecil
    BoxShadow(
      color: AppColors.shadowDark,
      offset: const Offset(1, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  // Inset shadow (untuk text field)
  // FIXED: Flutter BoxShadow tidak punya parameter 'inset', gunakan border decoration untuk inset effect
  static List<BoxShadow> get inset => [
    // Simulasi inset effect dengan shadow yang lebih halus
    BoxShadow(
      color: AppColors.shadowDark.withOpacity(0.5),
      offset: const Offset(1, 1),
      blurRadius: 3,
      spreadRadius: 0,
    ),
  ];

  // Subtle shadow (untuk elemen yang tidak terlalu menonjol)
  static List<BoxShadow> get subtle => [
    BoxShadow(
      color: AppColors.shadowDark.withOpacity(0.5),
      offset: const Offset(2, 2),
      blurRadius: 4,
    ),
    BoxShadow(
      color: AppColors.shadowLight.withOpacity(0.5),
      offset: const Offset(-2, -2),
      blurRadius: 4,
    ),
  ];
}
