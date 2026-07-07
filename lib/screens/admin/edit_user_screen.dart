import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/admin_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_input.dart';
import '../../../widgets/ios/ios_button.dart';

/// iOS Minimalist Edit User Screen
class EditUserScreen extends StatefulWidget {
  final String userId;

  const EditUserScreen({super.key, required this.userId});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _departmentController = TextEditingController();
  final _positionController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _selectedRole = 'user';
  bool _isActive = true;
  bool _isLoading = false;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  bool _showPasswordReset = false;

  final List<Map<String, dynamic>> _roles = [
    {'value': 'user', 'label': 'User', 'icon': CupertinoIcons.person},
    {'value': 'helpdesk', 'label': 'Helpdesk', 'icon': CupertinoIcons.headphones},
    {'value': 'admin', 'label': 'Admin', 'icon': CupertinoIcons.shield},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUserData();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _departmentController.dispose();
    _positionController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    final adminProvider = context.read<AdminProvider>();
    final user = adminProvider.getUserById(widget.userId);

    if (user != null && mounted) {
      setState(() {
        _nameController.text = user.fullName;
        _phoneController.text = user.phone;
        _departmentController.text = user.department;
        _positionController.text = user.position;
        _selectedRole = user.role;
        _isActive = user.isActive;
      });
    }
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final adminProvider = context.read<AdminProvider>();

    final success = await adminProvider.updateUser(
      userId: widget.userId,
      fullName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      department: _departmentController.text.trim(),
      position: _positionController.text.trim(),
      role: _selectedRole,
      isActive: _isActive,
    );

    setState(() => _isLoading = false);

    if (success && mounted) {
      _showSuccessDialog();
    } else if (mounted) {
      _showErrorDialog(adminProvider.errorMessage ?? 'Terjadi kesalahan');
    }
  }

  Future<void> _handlePasswordReset() async {
    if (_newPasswordController.text.isEmpty) {
      _showErrorDialog('Password baru wajib diisi');
      return;
    }

    if (_newPasswordController.text != _confirmPasswordController.text) {
      _showErrorDialog('Password tidak cocok');
      return;
    }

    if (_newPasswordController.text.length < 6) {
      _showErrorDialog('Password minimal 6 karakter');
      return;
    }

    setState(() => _isLoading = true);

    final adminProvider = context.read<AdminProvider>();

    final success = await adminProvider.resetUserPassword(
      widget.userId,
      _newPasswordController.text,
    );

    setState(() => _isLoading = false);

    if (success && mounted) {
      _showPasswordSuccessDialog();
      _newPasswordController.clear();
      _confirmPasswordController.clear();
      setState(() => _showPasswordReset = false);
    } else if (mounted) {
      _showErrorDialog(adminProvider.errorMessage ?? 'Gagal reset password');
    }
  }

  void _showSuccessDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
        title: Icon(
          CupertinoIcons.checkmark_circle,
          color: AppColors.statusClosed,
          size: AppSpacing.iconLarge,
        ),
        content: Text(
          'Perubahan telah disimpan',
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

  void _showPasswordSuccessDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
        title: Icon(
          CupertinoIcons.checkmark_circle,
          color: AppColors.statusClosed,
          size: AppSpacing.iconLarge,
        ),
        content: Text(
          'User dapat login dengan password baru',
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

  void _showErrorDialog(String message) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
        title: Icon(
          CupertinoIcons.xmark_circle,
          color: AppColors.statusClosed,
          size: AppSpacing.iconLarge,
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

  void _showRolePicker() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
              Text(
                'Pilih Role',
                style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
              ),
              AppSpacing.vlg,
              ..._roles.map((role) {
                final isSelected = _selectedRole == role['value'];
                return Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.sm),
                  child: IosCard(
                    onTap: () {
                      setState(() => _selectedRole = role['value']);
                      Navigator.pop(context);
                    },
                    child: Row(
                      children: [
                        Icon(
                          role['icon'],
                          color: isSelected ? AppColors.primaryLight : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                          size: 20,
                        ),
                        AppSpacing.hlg,
                        Expanded(
                          child: Text(
                            role['label'],
                            style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            CupertinoIcons.checkmark_circle_fill,
                            color: AppColors.primaryLight,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();
    final isDark = themeProvider.isDark;

    if (!authProvider.isAdmin) {
      return const Scaffold(
        body: Center(child: CupertinoActivityIndicator()),
      );
    }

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
          'Edit User',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        actions: [
          IconButton(
            icon: Icon(
              CupertinoIcons.lock_fill,
              color: _showPasswordReset ? AppColors.primaryLight : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
            ),
            onPressed: () => setState(() => _showPasswordReset = !_showPasswordReset),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Personal Info Section
              _buildSectionTitle('Informasi Pribadi', isDark),
              AppSpacing.vsm,
              IosCard(
                child: Column(
                  children: [
                    IosInput(
                      controller: _nameController,
                      label: 'Nama Lengkap',
                      hint: 'Masukkan nama lengkap',
                      prefixIcon: CupertinoIcons.person,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama wajib diisi';
                        }
                        return null;
                      },
                    ),
                    AppSpacing.vmd,
                    _buildReadOnlyField(
                      isDark: isDark,
                      label: 'Email',
                      value: context.read<AdminProvider>().getUserById(widget.userId)?.email ?? '',
                      prefixIcon: CupertinoIcons.mail,
                    ),
                    AppSpacing.vmd,
                    IosInput(
                      controller: _phoneController,
                      label: 'No. Telepon',
                      hint: '628123456789',
                      prefixIcon: CupertinoIcons.phone,
                      type: IosInputType.phone,
                    ),
                  ],
                ),
              ),

              AppSpacing.vlg,

              // Work Info Section
              _buildSectionTitle('Informasi Pekerjaan', isDark),
              AppSpacing.vsm,
              IosCard(
                child: Column(
                  children: [
                    IosInput(
                      controller: _departmentController,
                      label: 'Departemen',
                      hint: 'IT, HR, Finance, dll',
                      prefixIcon: CupertinoIcons.building_2_fill,
                    ),
                    AppSpacing.vmd,
                    IosInput(
                      controller: _positionController,
                      label: 'Jabatan',
                      hint: 'Staff, Manager, dll',
                      prefixIcon: CupertinoIcons.briefcase,
                    ),
                    AppSpacing.vmd,
                    // Role Selector
                    GestureDetector(
                      onTap: _showRolePicker,
                      child: IosCard(
                        padding: AppSpacing.mdPadding,
                        child: Row(
                          children: [
                            Icon(
                              CupertinoIcons.shield,
                              color: AppColors.primaryLight,
                              size: 20,
                            ),
                            AppSpacing.hmd,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Role',
                                    style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light).copyWith(
                                      color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                                    ),
                                  ),
                                  AppSpacing.vxs,
                                  Text(
                                    _roles.firstWhere((r) => r['value'] == _selectedRole)['label'],
                                    style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              CupertinoIcons.chevron_right,
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AppSpacing.vlg,

              // Account Status Section
              _buildSectionTitle('Status Akun', isDark),
              AppSpacing.vsm,
              IosCard(
                child: Row(
                  children: [
                    Icon(
                      _isActive ? CupertinoIcons.checkmark_circle_fill : CupertinoIcons.xmark_circle_fill,
                      color: _isActive ? AppColors.statusClosed : AppColors.statusClosed,
                      size: 20,
                    ),
                    AppSpacing.hmd,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status',
                            style: (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light).copyWith(
                              color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                            ),
                          ),
                          AppSpacing.vxs,
                          Text(
                            _isActive ? 'Aktif' : 'Non-Aktif',
                            style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                              fontWeight: FontWeight.w500,
                              color: _isActive ? AppColors.statusClosed : AppColors.statusClosed,
                            ),
                          ),
                        ],
                      ),
                    ),
                    CupertinoSwitch(
                      value: _isActive,
                      onChanged: (value) => setState(() => _isActive = value),
                      activeColor: AppColors.primaryLight,
                    ),
                  ],
                ),
              ),

              // Password Reset Section
              if (_showPasswordReset) ...[
                AppSpacing.vlg,
                _buildSectionTitle('Reset Password', isDark),
                AppSpacing.vsm,
                IosCard(
                  child: Column(
                    children: [
                      _buildPasswordField(
                        isDark,
                        controller: _newPasswordController,
                        label: 'Password Baru',
                        hint: 'Minimal 6 karakter',
                        obscure: _obscureNewPassword,
                        onToggle: () => setState(() => _obscureNewPassword = !_obscureNewPassword),
                      ),
                      AppSpacing.vmd,
                      _buildPasswordField(
                        isDark,
                        controller: _confirmPasswordController,
                        label: 'Konfirmasi Password',
                        hint: 'Ulangi password',
                        obscure: _obscureConfirmPassword,
                        onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                      ),
                      AppSpacing.vmd,
                      IosButton(
                        text: 'Reset Password',
                        icon: CupertinoIcons.lock_fill,
                        type: IosButtonType.destructive,
                        onPressed: _isLoading ? null : _handlePasswordReset,
                        fullWidth: true,
                      ),
                    ],
                  ),
                ),
              ],

              AppSpacing.vxl,

              // Submit Button
              IosButton(
                text: 'Simpan Perubahan',
                icon: CupertinoIcons.checkmark,
                isLoading: _isLoading,
                onPressed: _isLoading ? null : _handleSubmit,
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
      ),
    );
  }

  Widget _buildReadOnlyField({
    required bool isDark,
    required String label,
    required String value,
    required IconData prefixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
        ),
        AppSpacing.vxs,
        Container(
          padding: AppSpacing.mdPadding,
          decoration: BoxDecoration(
            color: isDark ? AppColors.surface1Dark : AppColors.surface1Light,
            borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
            border: Border.all(
              color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Row(
            children: [
              Icon(
                prefixIcon,
                color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                size: 20,
              ),
              AppSpacing.hmd,
              Expanded(
                child: Text(
                  value,
                  style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(
    bool isDark, {
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light,
        ),
        AppSpacing.vxs,
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.surface1Dark : AppColors.surface1Light,
            borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
            border: Border.all(
              color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Row(
            children: [
              AppSpacing.hmd,
              Icon(
                CupertinoIcons.lock,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                size: 20,
              ),
              AppSpacing.hsm,
              Expanded(
                child: TextFormField(
                  controller: controller,
                  obscureText: obscure,
                  style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                      color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: AppSpacing.md,
                    ),
                  ),
                ),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: onToggle,
                child: Icon(
                  obscure ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  size: 20,
                ),
              ),
              AppSpacing.hsm,
            ],
          ),
        ),
      ],
    );
  }
}
