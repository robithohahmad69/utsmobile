import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/ios/ios_card.dart';
import '../../widgets/ios/ios_button.dart';
import 'edit_profile_screen.dart';
import 'change_password_screen.dart';
import '../auth/login_screen.dart'; // sesuaikan path dengan lokasi LoginScreen kamu

/// iOS Minimalist Profile Screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final user = authProvider.currentUser;
    final isDark = themeProvider.isDark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        title: Text(
          'Profile',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              // Navigate to settings
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          children: [
            // Profile Header
            IosCard(
              child: Row(
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: isDark
                        ? AppColors.surface1Dark
                        : AppColors.surface1Light,
                    child: user?.avatar != null && user!.avatar!.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(32),
                            child: Image.network(
                              user.avatar!,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Text(
                            user?.initials ?? 'U',
                            style: isDark
                                ? AppTextStyles.title2Dark
                                : AppTextStyles.title2Light,
                          ),
                  ),
                  AppSpacing.hlg,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.fullName ?? 'User',
                          style: isDark
                              ? AppTextStyles.headlineDark
                              : AppTextStyles.headlineLight,
                        ),
                        AppSpacing.vxs,
                        Text(
                          user?.email ?? '',
                          style: (isDark
                                  ? AppTextStyles.bodyDark
                                  : AppTextStyles.bodyLight)
                              .copyWith(
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                          ),
                        ),
                        AppSpacing.vxs,
                        _buildRoleBadge(user?.role ?? 'user', isDark),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ],
              ),
            ),

            AppSpacing.vlg,

            // Personal Information Section
            _buildSectionHeader('Personal Information', isDark),
            AppSpacing.vmd,
            IosCardSection(
              children: [
                _buildInfoRow(
                  Icons.phone_outlined,
                  'Phone',
                  user?.phone ?? 'Not set',
                  isDark,
                ),
                _buildInfoRow(
                  Icons.business_outlined,
                  'Department',
                  user?.department ?? 'Not set',
                  isDark,
                ),
                _buildInfoRow(
                  Icons.badge_outlined,
                  'Position',
                  user?.position ?? 'Not set',
                  isDark,
                ),
              ],
            ),

            AppSpacing.vlg,

            // Account Section
            _buildSectionHeader('Account', isDark),
            AppSpacing.vmd,
            IosCardSection(
              children: [
                _buildActionRow(
                  Icons.edit_outlined,
                  'Edit Profile',
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfileScreen(),
                      ),
                    );
                  },
                  isDark,
                ),
                _buildActionRow(
                  Icons.lock_outlined,
                  'Change Password',
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChangePasswordScreen(),
                      ),
                    );
                  },
                  isDark,
                ),
              ],
            ),

            AppSpacing.vlg,

            // App Section
            _buildSectionHeader('App', isDark),
            AppSpacing.vmd,
            IosCardSection(
              children: [
                _buildSwitchRow(
                  Icons.dark_mode_outlined,
                  'Dark Mode',
                  themeProvider.isDarkMode,
                  (value) => themeProvider.toggleTheme(),
                  isDark,
                ),
              ],
            ),

            AppSpacing.vxxl,

            // Logout Button
            IosButton(
              text: 'Sign Out',
              onPressed: () async {
                await authProvider.logout();
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false, // hapus semua route di stack
                  );
                }
              },
              type: IosButtonType.tertiary,
              fullWidth: true,
            ),

            AppSpacing.vxxl,
          ],
        ),
      ),
    );
  }

  Widget _buildRoleBadge(String role, bool isDark) {
    Color color;
    String label;
    switch (role.toLowerCase()) {
      case 'admin':
        color = AppColors.priorityHigh;
        label = 'Admin';
        break;
      case 'helpdesk':
        color = AppColors.statusInProgress;
        label = 'Helpdesk';
        break;
      default:
        color = AppColors.statusOpen;
        label = 'User';
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Text(
        label,
        style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light)
            .copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Padding(
      padding: EdgeInsets.only(left: AppSpacing.xs),
      child: Text(
        title,
        style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light)
            .copyWith(
          color: isDark
              ? AppColors.textSecondaryDark
              : AppColors.textSecondaryLight,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, bool isDark) {
    return Padding(
      padding: AppSpacing.listPadding,
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.surface1Dark
                  : AppColors.surface1Light,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark
                    ? AppColors.surface3Dark
                    : AppColors.surface3Light,
                width: AppSpacing.borderWidth,
              ),
            ),
            child: Icon(
              icon,
              size: AppSpacing.iconSmall,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          AppSpacing.hlg,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: (isDark
                          ? AppTextStyles.caption2Dark
                          : AppTextStyles.caption2Light)
                      .copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
                AppSpacing.vxs,
                Text(
                  value,
                  style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionRow(
    IconData icon,
    String label,
    VoidCallback onTap,
    bool isDark,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: AppSpacing.listPadding,
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.surface1Dark
                    : AppColors.surface1Light,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark
                      ? AppColors.surface3Dark
                      : AppColors.surface3Light,
                  width: AppSpacing.borderWidth,
                ),
              ),
              child: Icon(
                icon,
                size: AppSpacing.iconSmall,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            AppSpacing.hlg,
            Expanded(
              child: Text(
                label,
                style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: AppSpacing.iconMedium,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchRow(
    IconData icon,
    String label,
    bool value,
    ValueChanged<bool> onChanged,
    bool isDark,
  ) {
    return Padding(
      padding: AppSpacing.listPadding,
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.surface1Dark
                  : AppColors.surface1Light,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark
                    ? AppColors.surface3Dark
                    : AppColors.surface3Light,
                width: AppSpacing.borderWidth,
              ),
            ),
            child: Icon(
              icon,
              size: AppSpacing.iconSmall,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          AppSpacing.hlg,
          Expanded(
            child: Text(
              label,
              style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}