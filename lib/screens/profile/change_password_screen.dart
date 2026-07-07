import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_button.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleChangePassword() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final themeProvider = context.read<ThemeProvider>();
    final isDark = themeProvider.isDark;

    setState(() => _isSubmitting = true);

    try {
      final success = await authProvider.changePassword(
        _currentPasswordController.text,
        _newPasswordController.text,
        _confirmPasswordController.text,
      );

      if (!mounted) return;

      if (success) {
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
            title: const Icon(
              CupertinoIcons.checkmark_circle,
              color: AppColors.statusClosed,
              size: AppSpacing.iconLarge,
            ),
            content: Text(
              'Password berhasil diubah',
              style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // tutup dialog
                  Navigator.pop(context); // kembali ke ProfileScreen
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      } else {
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
            title: const Icon(
              CupertinoIcons.xmark_circle,
              color: AppColors.statusClosed,
              size: AppSpacing.iconLarge,
            ),
            content: Text(
              authProvider.errorMessage ?? 'Gagal mengubah password',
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
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  /// Widget field password custom karena IosInput hanya menerima
  /// IconData? untuk suffixIcon (tidak bisa menerima widget IconButton).
  /// Field ini meniru style IosInput dengan label + toggle show/hide.
  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData prefixIcon,
    required bool obscure,
    required VoidCallback onToggle,
    required String? Function(String?) validator,
    required bool isDark,
  }) {
    final fillColor = isDark ? AppColors.surface1Dark : AppColors.surface1Light;
    final borderColor = isDark ? AppColors.surface3Dark : AppColors.surface3Light;
    final hintColor = isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight;
    final iconColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final textStyle = isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight;
    final labelStyle = (isDark ? AppTextStyles.caption2Dark : AppTextStyles.caption2Light)
        .copyWith(
      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: labelStyle),
        AppSpacing.vxs,
        TextFormField(
          controller: controller,
          obscureText: obscure,
          validator: validator,
          style: textStyle,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: textStyle.copyWith(color: hintColor),
            filled: true,
            fillColor: fillColor,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(color: borderColor, width: AppSpacing.borderWidth),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(color: borderColor, width: AppSpacing.borderWidth),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(color: AppColors.primaryLight, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: const BorderSide(color: AppColors.statusClosed, width: 1.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: const BorderSide(color: AppColors.statusClosed, width: 1.5),
            ),
            prefixIcon: Icon(prefixIcon, size: AppSpacing.iconSmall, color: iconColor),
            suffixIcon: GestureDetector(
              onTap: onToggle,
              child: Icon(
                obscure ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
                size: AppSpacing.iconSmall,
                color: iconColor,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();
    final isDark = themeProvider.isDark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        leading: IconButton(
          icon: Icon(
            CupertinoIcons.back,
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Ganti Password',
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
              AppSpacing.vmd,

              // Info banner
              Container(
                padding: AppSpacing.mdPadding,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withValues(alpha: isDark ? 0.15 : 0.08),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      CupertinoIcons.info_circle_fill,
                      color: AppColors.primaryLight,
                      size: 20,
                    ),
                    AppSpacing.hsm,
                    Expanded(
                      child: Text(
                        'Password baru minimal 6 karakter dan harus berbeda dari password lama.',
                        style: (isDark
                                ? AppTextStyles.caption1Dark
                                : AppTextStyles.caption1Light)
                            .copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.vlg,

              // Form Card
              IosCard(
                child: Column(
                  children: [
                    _buildPasswordField(
                      controller: _currentPasswordController,
                      label: 'Password Saat Ini',
                      hint: 'Masukkan password saat ini',
                      prefixIcon: CupertinoIcons.lock,
                      obscure: _obscureCurrent,
                      onToggle: () => setState(() => _obscureCurrent = !_obscureCurrent),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password saat ini wajib diisi';
                        }
                        return null;
                      },
                      isDark: isDark,
                    ),
                    AppSpacing.vmd,
                    _buildPasswordField(
                      controller: _newPasswordController,
                      label: 'Password Baru',
                      hint: 'Masukkan password baru',
                      prefixIcon: CupertinoIcons.lock_fill,
                      obscure: _obscureNew,
                      onToggle: () => setState(() => _obscureNew = !_obscureNew),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password baru wajib diisi';
                        }
                        if (value.length < 6) {
                          return 'Password baru minimal 6 karakter';
                        }
                        if (value == _currentPasswordController.text) {
                          return 'Password baru harus berbeda dari password lama';
                        }
                        return null;
                      },
                      isDark: isDark,
                    ),
                    AppSpacing.vmd,
                    _buildPasswordField(
                      controller: _confirmPasswordController,
                      label: 'Konfirmasi Password Baru',
                      hint: 'Ulangi password baru',
                      prefixIcon: CupertinoIcons.lock_fill,
                      obscure: _obscureConfirm,
                      onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Konfirmasi password wajib diisi';
                        }
                        if (value != _newPasswordController.text) {
                          return 'Konfirmasi password tidak cocok';
                        }
                        return null;
                      },
                      isDark: isDark,
                    ),
                  ],
                ),
              ),
              AppSpacing.vxl,

              // Save Button
              IosButton(
                text: 'Simpan Password Baru',
                icon: CupertinoIcons.checkmark,
                isLoading: _isSubmitting || authProvider.isLoading,
                onPressed: (_isSubmitting || authProvider.isLoading)
                    ? null
                    : _handleChangePassword,
                fullWidth: true,
              ),
              AppSpacing.vxxl,
            ],
          ),
        ),
      ),
    );
  }
}