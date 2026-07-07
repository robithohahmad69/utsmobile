import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/admin_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_input.dart';
import '../../../widgets/ios/ios_button.dart';

/// iOS Minimalist Create User Screen
class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({super.key});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _departmentController = TextEditingController();
  final _positionController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _selectedRole = 'user';
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final List<Map<String, dynamic>> _roles = [
    {'value': 'user', 'label': 'User', 'icon': CupertinoIcons.person},
    {'value': 'helpdesk', 'label': 'Helpdesk', 'icon': CupertinoIcons.headphones},
    {'value': 'admin', 'label': 'Admin', 'icon': CupertinoIcons.shield},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _departmentController.dispose();
    _positionController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final adminProvider = context.read<AdminProvider>();

    final success = await adminProvider.createUser(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      department: _departmentController.text.trim(),
      position: _positionController.text.trim(),
      role: _selectedRole,
      password: _passwordController.text,
    );

    setState(() => _isLoading = false);

    if (success && mounted) {
      _showSuccessDialog();
    } else if (mounted) {
      _showErrorDialog(adminProvider.errorMessage ?? 'Terjadi kesalahan');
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
          'User baru telah berhasil ditambahkan',
          style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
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
    final isDark = themeProvider.isDark;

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
          'Buat User Baru',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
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
                    IosInput(
                      controller: _emailController,
                      label: 'Email',
                      hint: 'email@example.com',
                      prefixIcon: CupertinoIcons.mail,
                      type: IosInputType.email,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Email wajib diisi';
                        }
                        if (!value.contains('@')) {
                          return 'Email tidak valid';
                        }
                        return null;
                      },
                    ),
                    AppSpacing.vmd,
                    IosInput(
                      controller: _phoneController,
                      label: 'No. Telepon',
                      hint: '628123456789',
                      prefixIcon: CupertinoIcons.phone,
                      type: IosInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'No. telepon wajib diisi';
                        }
                        return null;
                      },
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

              // Security Section
              _buildSectionTitle('Keamanan', isDark),
              AppSpacing.vsm,
              IosCard(
                child: Column(
                  children: [
                    _buildPasswordField(
                      isDark,
                      controller: _passwordController,
                      label: 'Password',
                      hint: 'Minimal 6 karakter',
                      obscure: _obscurePassword,
                      onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password wajib diisi';
                        }
                        if (value.length < 6) {
                          return 'Password minimal 6 karakter';
                        }
                        return null;
                      },
                    ),
                    AppSpacing.vmd,
                    _buildPasswordField(
                      isDark,
                      controller: _confirmPasswordController,
                      label: 'Konfirmasi Password',
                      hint: 'Ulangi password',
                      obscure: _obscureConfirmPassword,
                      onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Konfirmasi password wajib diisi';
                        }
                        if (value != _passwordController.text) {
                          return 'Password tidak cocok';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),

              AppSpacing.vxl,

              // Submit Button
              IosButton(
                text: 'Buat User',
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

  Widget _buildPasswordField(
    bool isDark, {
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
    String? Function(String?)? validator,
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
                  validator: validator,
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
