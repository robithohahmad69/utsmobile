
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../core/constants.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _showLogoutDialog(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout'),
        content: Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: Text('Keluar'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<AuthProvider>().logout();
      if (context.mounted) {
        AppRouter.navigateToLogin(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Profile Header
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primaryAccent,
                      AppColors.secondaryAccent,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Center(
                    child: Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        final user = authProvider.currentUser;
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.white,
                              child: Text(
                                user?.initials ?? 'U',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryAccent,
                                ),
                              ),
                            ),
                            SizedBox(height: AppSizes.marginMedium),
                            Text(
                              user?.fullName ?? 'User',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: AppSizes.marginSmall),
                            Text(
                              user?.email ?? '',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(AppSizes.paddingMedium),
              child: Column(
                children: [
                  // Account Info
                  _SectionHeader(title: 'Informasi Akun'),
                  _ProfileTile(
                    icon: Icons.person_outline,
                    title: 'Nama Lengkap',
                    subtitle: Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        return Text(authProvider.currentUser?.fullName ?? '-');
                      },
                    ),
                  ),
                  _ProfileTile(
                    icon: Icons.email_outlined,
                    title: 'Email',
                    subtitle: Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        return Text(authProvider.currentUser?.email ?? '-');
                      },
                    ),
                  ),
                  _ProfileTile(
                    icon: Icons.phone_outlined,
                    title: 'Telepon',
                    subtitle: Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        return Text(authProvider.currentUser?.phone ?? '-');
                      },
                    ),
                  ),
                  _ProfileTile(
                    icon: Icons.business_outlined,
                    title: 'Departemen',
                    subtitle: Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        return Text(authProvider.currentUser?.department ?? '-');
                      },
                    ),
                  ),
                  _ProfileTile(
                    icon: Icons.work_outline,
                    title: 'Posisi',
                    subtitle: Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        return Text(authProvider.currentUser?.position ?? '-');
                      },
                    ),
                  ),
                  _ProfileTile(
                    icon: Icons.admin_panel_settings_outlined,
                    title: 'Role',
                    subtitle: Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        return Text(authProvider.currentUser?.role ?? 'user');
                      },
                    ),
                  ),
                  SizedBox(height: AppSizes.marginLarge),

                  // Settings
                  _SectionHeader(title: 'Pengaturan'),
                  _SettingTile(
                    icon: Icons.dark_mode_outlined,
                    title: 'Dark Mode',
                    trailing: Consumer<ThemeProvider>(
                      builder: (context, themeProvider, _) {
                        return Switch(
                          value: themeProvider.isDarkMode,
                          onChanged: (value) {
                            themeProvider.toggleTheme();
                          },
                        );
                      },
                    ),
                  ),
                  _SettingTile(
                    icon: Icons.notifications_outlined,
                    title: 'Notifikasi',
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () {
                      // TODO: Implement notifications navigation
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Fitur notifikasi akan segera hadir')),
                      );
                    },
                  ),
                  _SettingTile(
                    icon: Icons.language_outlined,
                    title: 'Bahasa',
                    subtitle: 'Indonesia',
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () {
                      // TODO: Implement language selection
                    },
                  ),
                  SizedBox(height: AppSizes.marginLarge),

                  // Other
                  _SectionHeader(title: 'Lainnya'),
                  _SettingTile(
                    icon: Icons.help_outline,
                    title: 'Bantuan',
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () {
                      // TODO: Implement help
                    },
                  ),
                  _SettingTile(
                    icon: Icons.info_outline,
                    title: 'Tentang Aplikasi',
                    subtitle: 'Versi 1.0.0',
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () {
                      // TODO: Implement about
                    },
                  ),
                  _SettingTile(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Kebijakan Privasi',
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () {
                      // TODO: Implement privacy policy
                    },
                  ),
                  SizedBox(height: AppSizes.marginLarge),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _showLogoutDialog(context),
                      icon: Icon(Icons.logout),
                      label: Text('Logout'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          vertical: AppSizes.paddingMedium,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(
        left: AppSizes.paddingSmall,
        bottom: AppSizes.marginMedium,
      ),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget subtitle;

  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: AppSizes.marginSmall),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(
          color: theme.colorScheme.outline,
        ),
      ),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: subtitle,
        enabled: false,
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: AppSizes.marginSmall),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(
          color: theme.colorScheme.outline,
        ),
      ),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: subtitle != null ? Text(subtitle!) : null,
        trailing: trailing ??
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
        onTap: onTap,
      ),
    );
  }
}
