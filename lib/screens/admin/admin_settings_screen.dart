import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../providers/admin_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_input.dart';
import '../../../widgets/ios/ios_button.dart';
import '../../../widgets/ios/ios_badge.dart';

/// iOS Minimalist Admin Settings Screen
class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedRoleFilter = 'All';

  final List<Map<String, dynamic>> _roleFilters = [
    {'value': 'All', 'label': 'Semua', 'icon': CupertinoIcons.person_3},
    {'value': 'user', 'label': 'User', 'icon': CupertinoIcons.person},
    {'value': 'helpdesk', 'label': 'Helpdesk', 'icon': CupertinoIcons.headphones},
    {'value': 'admin', 'label': 'Admin', 'icon': CupertinoIcons.shield},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final adminProvider = context.read<AdminProvider>();
    await adminProvider.loadUsers();
  }

  void _applyRoleFilter(String role) {
    setState(() {
      _selectedRoleFilter = role;
    });
  }

  List<dynamic> _getFilteredUsers(AdminProvider adminProvider) {
    var users = adminProvider.getUsersByRole(_selectedRoleFilter);

    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      users = users.where((u) =>
          u.fullName.toLowerCase().contains(query) ||
          u.email.toLowerCase().contains(query) ||
          u.department.toLowerCase().contains(query)
      ).toList();
    }

    return users;
  }

  void _showDeleteConfirmation(dynamic user, bool isDark) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        padding: AppSpacing.xlPadding,
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusDialog),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                CupertinoIcons.delete,
                size: 48,
                color: AppColors.statusClosed,
              ),
              AppSpacing.vlg,
              Text(
                'Hapus User',
                style: isDark ? AppTextStyles.title2Dark : AppTextStyles.title2Light,
              ),
              AppSpacing.vsm,
              Text(
                'Apakah Anda yakin ingin menghapus ${user.fullName}?',
                style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
                textAlign: TextAlign.center,
              ),
              AppSpacing.vlg,
              Row(
                children: [
                  Expanded(
                    child: IosButton(
                      text: 'Batal',
                      type: IosButtonType.secondary,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  AppSpacing.hmd,
                  Expanded(
                    child: IosButton(
                      text: 'Hapus',
                      type: IosButtonType.destructive,
                      onPressed: () async {
                        Navigator.pop(context);
                        final adminProvider = context.read<AdminProvider>();
                        final success = await adminProvider.deleteUser(user.id);

                        if (mounted) {
                          _showResultDialog(
                            success,
                            success ? 'User berhasil dihapus' : adminProvider.errorMessage ?? 'Gagal menghapus user',
                            isDark,
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResultDialog(bool success, String message, bool isDark) {
    showCupertinoDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusDialog),
          side: BorderSide(
            color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
            width: AppSpacing.borderWidth,
          ),
        ),
        title: Row(
          children: [
            Icon(
              success ? CupertinoIcons.checkmark_circle : CupertinoIcons.xmark_circle,
              color: success ? AppColors.statusClosed : AppColors.statusClosed,
              size: AppSpacing.iconLarge,
            ),
            AppSpacing.hsm,
            Text(
              success ? 'Berhasil' : 'Gagal',
              style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
            ),
          ],
        ),
        content: Text(
          message,
          style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();
    final adminProvider = context.watch<AdminProvider>();
    final isDark = themeProvider.isDark;

    if (!authProvider.isAdmin) {
      return const Scaffold(
        body: Center(child: CupertinoActivityIndicator()),
      );
    }

    final filteredUsers = _getFilteredUsers(adminProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        leading: IconButton(
          icon: Icon(CupertinoIcons.back, color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Pengaturan Admin',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: IosInput(
              controller: _searchController,
              hint: 'Cari user...',
              prefixIcon: CupertinoIcons.search,
              onChanged: (query) => setState(() {}),
            ),
          ),

          // Role Filter Chips
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: _roleFilters.length,
              itemBuilder: (context, index) {
                final filter = _roleFilters[index];
                final isSelected = _selectedRoleFilter == filter['value'];
                return Padding(
                  padding: EdgeInsets.only(right: AppSpacing.sm),
                  child: FilterChip(
                    label: Text(filter['label']),
                    selected: isSelected,
                    onSelected: (_) => _applyRoleFilter(filter['value']),
                    selectedColor: AppColors.primaryLight.withValues(alpha: 0.15),
                    checkmarkColor: AppColors.primaryLight,
                    labelStyle: (isDark
                            ? AppTextStyles.bodyMediumDark
                            : AppTextStyles.bodyMediumLight)
                        .copyWith(
                      color: isSelected
                          ? AppColors.primaryLight
                          : (isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusBadge),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primaryLight
                            : (isDark
                                ? AppColors.surface3Dark
                                : AppColors.surface3Light),
                        width: AppSpacing.borderWidth,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          AppSpacing.vmd,

          // Statistics Row
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    isDark,
                    'Total',
                    '${adminProvider.totalUsers}',
                    CupertinoIcons.person_3,
                    AppColors.primaryLight,
                  ),
                ),
                AppSpacing.hsm,
                Expanded(
                  child: _buildStatCard(
                    isDark,
                    'Aktif',
                    '${adminProvider.activeUsers}',
                    CupertinoIcons.checkmark_circle,
                    AppColors.statusClosed,
                  ),
                ),
                AppSpacing.hsm,
                Expanded(
                  child: _buildStatCard(
                    isDark,
                    'Helpdesk',
                    '${adminProvider.helpdeskCount}',
                    CupertinoIcons.headphones,
                    AppColors.statusOpen,
                  ),
                ),
              ],
            ),
          ),

          AppSpacing.vlg,

          // Users List
          Expanded(
            child: adminProvider.isLoading
                ? const Center(child: CupertinoActivityIndicator())
                : filteredUsers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              CupertinoIcons.person_3,
                              size: 64,
                              color: isDark
                                  ? AppColors.textTertiaryDark
                                  : AppColors.textTertiaryLight,
                            ),
                            AppSpacing.vlg,
                            Text(
                              'Tidak Ada User',
                              style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
                            ),
                            AppSpacing.vxs,
                            Text(
                              _searchController.text.isNotEmpty
                                  ? 'Tidak ditemukan user yang cocok'
                                  : 'Belum ada user terdaftar',
                              style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () => adminProvider.loadUsers(),
                        color: AppColors.primaryLight,
                        child: ListView.separated(
                          padding: AppSpacing.screenPadding,
                          itemCount: filteredUsers.length,
                          separatorBuilder: (_, __) => AppSpacing.vmd,
                          itemBuilder: (context, index) {
                            final user = filteredUsers[index];
                            return _UserListTile(
                              user: user,
                              isDark: isDark,
                              onTap: () => AppRouter.navigateToEditUser(
                                context,
                                userId: user.id,
                              ),
                              onDelete: () => _showDeleteConfirmation(user, isDark),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryLight,
        elevation: 0,
        onPressed: () => AppRouter.navigateToCreateUser(context),
        child: Icon(CupertinoIcons.add, color: isDark ? AppColors.surfaceDark : Colors.white),
      ),
    );
  }

  Widget _buildStatCard(bool isDark, String label, String value, IconData icon, Color color) {
    return IosCard(
      padding: AppSpacing.mdPadding,
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
          AppSpacing.vxs,
          Text(
            value,
            style: (isDark ? AppTextStyles.title3Dark : AppTextStyles.title3Light).copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light).copyWith(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _UserListTile extends StatelessWidget {
  final dynamic user;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _UserListTile({
    required this.user,
    required this.isDark,
    required this.onTap,
    required this.onDelete,
  });

  Color _getRoleColor(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return AppColors.statusClosed;
      case 'helpdesk':
        return AppColors.primaryLight;
      default:
        return AppColors.statusClosed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return IosCard(
      onTap: onTap,
      child: Row(
        children: [
          // Avatar
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                user.initials,
                style: TextStyle(
                  color: isDark ? AppColors.surfaceDark : Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          AppSpacing.hmd,

          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        user.fullName,
                        style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AppSpacing.hsm,
                    IosBadge(
                      label: user.role.toUpperCase(),
                      type: _getRoleBadgeType(user.role),
                    ),
                  ],
                ),
                AppSpacing.vxs,
                Text(
                  user.email,
                  style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSpacing.vxs,
                Row(
                  children: [
                    Icon(
                      CupertinoIcons.building_2_fill,
                      size: 12,
                      color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                    ),
                    AppSpacing.hxs,
                    Text(
                      user.department,
                      style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light).copyWith(
                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                      ),
                    ),
                    AppSpacing.hmd,
                    Icon(
                      CupertinoIcons.location,
                      size: 12,
                      color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                    ),
                    AppSpacing.hxs,
                    Text(
                      user.position,
                      style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light).copyWith(
                        color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Status & Actions
          Row(
            children: [
              // Status Icon
              Icon(
                user.isActive ? CupertinoIcons.checkmark_circle_fill : CupertinoIcons.xmark_circle_fill,
                color: user.isActive ? AppColors.statusClosed : AppColors.statusClosed,
                size: 20,
              ),
              AppSpacing.hsm,
              // Delete Button
              GestureDetector(
                onTap: onDelete,
                child: Container(
                  padding: EdgeInsets.all(AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: AppColors.statusClosed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                    border: Border.all(
                      color: AppColors.statusClosed.withValues(alpha: 0.3),
                      width: AppSpacing.borderWidth,
                    ),
                  ),
                  child: Icon(
                    CupertinoIcons.delete,
                    color: AppColors.statusClosed,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IosBadgeType _getRoleBadgeType(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return IosBadgeType.admin;
      case 'helpdesk':
        return IosBadgeType.helpdesk;
      default:
        return IosBadgeType.user;
    }
  }
}
