import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_input.dart';
import '../../../widgets/ios/ios_button.dart';
import '../../../widgets/ios/ios_badge.dart';

/// iOS Minimalist Edit Profile Screen
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _departmentController = TextEditingController();
  final _positionController = TextEditingController();

  File? _avatarFile;
  final ImagePicker _imagePicker = ImagePicker();
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUserData();
    });
  }

  void _loadUserData() {
    final authProvider = context.read<AuthProvider>();
    final user = authProvider.currentUser;

    if (user != null) {
      _nameController.text = user.fullName;
      _emailController.text = user.email;
      _phoneController.text = user.phone;
      _departmentController.text = user.department;
      _positionController.text = user.position;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _departmentController.dispose();
    _positionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 512,
        maxHeight: 512,
      );

      if (pickedFile != null) {
        setState(() {
          _avatarFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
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
              e.toString(),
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
    }
  }

  void _showImagePicker() {
    final themeProvider = context.read<ThemeProvider>();
    final isDark = themeProvider.isDark;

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Pilih Foto',
                    style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.pop(context),
                    child: Icon(
                      CupertinoIcons.xmark,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              AppSpacing.vlg,

              IosCard(
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withOpacity(isDark ? 0.15 : 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        CupertinoIcons.camera_fill,
                        color: AppColors.primaryLight,
                      ),
                    ),
                    AppSpacing.hmd,
                    Expanded(
                      child: Text(
                        'Kamera',
                        style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                      ),
                    ),
                    Icon(
                      CupertinoIcons.chevron_right,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      size: 20,
                    ),
                  ],
                ),
              ),
              AppSpacing.vsm,

              IosCard(
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withOpacity(isDark ? 0.15 : 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        CupertinoIcons.photo_fill,
                        color: AppColors.primaryLight,
                      ),
                    ),
                    AppSpacing.hmd,
                    Expanded(
                      child: Text(
                        'Galeri',
                        style: isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight,
                      ),
                    ),
                    Icon(
                      CupertinoIcons.chevron_right,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      size: 20,
                    ),
                  ],
                ),
              ),

              // Remove Photo Option
              if (_avatarFile != null || context.read<AuthProvider>().currentUser?.avatar != null) ...[
                AppSpacing.vsm,
                IosCard(
                  onTap: () {
                    Navigator.pop(context);
                    setState(() {
                      _avatarFile = null;
                    });
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.statusClosed.withOpacity(isDark ? 0.15 : 0.08),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          CupertinoIcons.delete,
                          color: AppColors.statusClosed,
                        ),
                      ),
                      AppSpacing.hmd,
                      Expanded(
                        child: Text(
                          'Hapus Foto',
                          style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                            color: AppColors.statusClosed,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final themeProvider = context.read<ThemeProvider>();
    final isDark = themeProvider.isDark;

    setState(() => _isUploading = true);

    try {
      final success = await authProvider.updateProfile(
        fullName: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        department: _departmentController.text.trim(),
        position: _positionController.text.trim(),
      );

      if (mounted) {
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
              title: Icon(
                CupertinoIcons.checkmark_circle,
                color: AppColors.statusClosed,
                size: AppSpacing.iconLarge,
              ),
              content: Text(
                'Profil berhasil diperbarui',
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
              title: Icon(
                CupertinoIcons.xmark_circle,
                color: AppColors.statusClosed,
                size: AppSpacing.iconLarge,
              ),
              content: Text(
                authProvider.errorMessage ?? 'Gagal memperbarui profil',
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
      }
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();
    final isDark = themeProvider.isDark;
    final user = authProvider.currentUser;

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
          'Edit Profil',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Avatar Section
              GestureDetector(
                onTap: _showImagePicker,
                child: Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark ? AppColors.surface3Dark : AppColors.surface3Light,
                          width: AppSpacing.borderWidth,
                        ),
                      ),
                      child: _avatarFile != null
                          ? ClipOval(
                              child: Image.file(
                                _avatarFile!,
                                fit: BoxFit.cover,
                              ),
                            )
                          : (user?.avatar != null && user!.avatar!.isNotEmpty)
                              ? ClipOval(
                                  child: Image.network(
                                    user.avatar!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Center(
                                        child: Text(
                                          user.initials,
                                          style: TextStyle(
                                            fontSize: 36,
                                            fontWeight: FontWeight.bold,
                                            color: isDark ? AppColors.surfaceDark : Colors.white,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : Center(
                                  child: Text(
                                    user?.initials ?? 'U',
                                    style: TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? AppColors.surfaceDark : Colors.white,
                                    ),
                                  ),
                                ),
                    ),
                    // Edit Badge
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.surfaceDark : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primaryLight,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          CupertinoIcons.camera_fill,
                          color: AppColors.primaryLight,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.vsm,
              Text(
                'Tap untuk mengubah foto',
                style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                ),
              ),
              AppSpacing.vxl,

              // Form Card
              IosCard(
                child: Column(
                  children: [
                    IosInput(
                      controller: _nameController,
                      label: 'Nama Lengkap',
                      hint: 'Budi Santoso',
                      prefixIcon: CupertinoIcons.person_circle,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama wajib diisi';
                        }
                        if (value.length < 3) {
                          return 'Nama minimal 3 karakter';
                        }
                        return null;
                      },
                    ),
                    AppSpacing.vmd,
                    IosInput(
                      controller: _emailController,
                      label: 'Email',
                      hint: 'email@example.com',
                      prefixIcon: CupertinoIcons.mail_solid,
                      enabled: false,
                    ),
                    AppSpacing.vmd,
                    IosInput(
                      controller: _phoneController,
                      label: 'Nomor Telepon',
                      hint: '081234567890',
                      prefixIcon: CupertinoIcons.phone,
                      type: IosInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nomor telepon wajib diisi';
                        }
                        if (value.length < 10) {
                          return 'Nomor telepon minimal 10 digit';
                        }
                        return null;
                      },
                    ),
                    AppSpacing.vmd,
                    IosInput(
                      controller: _departmentController,
                      label: 'Department',
                      hint: 'IT Department',
                      prefixIcon: CupertinoIcons.building_2_fill,
                    ),
                    AppSpacing.vmd,
                    IosInput(
                      controller: _positionController,
                      label: 'Posisi / Jabatan',
                      hint: 'Software Engineer',
                      prefixIcon: CupertinoIcons.briefcase,
                    ),
                    AppSpacing.vmd,

                    // Role Display (Read-only)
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
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: _getRoleColor(user?.role).withOpacity(isDark ? 0.15 : 0.08),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              CupertinoIcons.shield_fill,
                              color: _getRoleColor(user?.role),
                              size: 18,
                            ),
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
                                  user?.role.toUpperCase() ?? 'USER',
                                  style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IosBadge(
                            label: _getRoleLabel(user?.role),
                            type: _getRoleBadgeType(user?.role),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.vlg,

              // Account Info Card
              IosCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          CupertinoIcons.info_circle_fill,
                          color: AppColors.primaryLight,
                          size: 20,
                        ),
                        AppSpacing.hsm,
                        Text(
                          'Informasi Akun',
                          style: (isDark ? AppTextStyles.bodyDark : AppTextStyles.bodyLight).copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.vmd,
                    _buildInfoRow('ID User', user?.id ?? '-', isDark),
                    _buildInfoRow(
                      'Terdaftar sejak',
                      user?.createdAt != null
                          ? '${user!.createdAt.day}/${user.createdAt.month}/${user.createdAt.year}'
                          : '-',
                      isDark,
                    ),
                    _buildInfoRow(
                      'Status',
                      user?.isActive == true ? 'Aktif' : 'Tidak Aktif',
                      isDark,
                    ),
                  ],
                ),
              ),
              AppSpacing.vlg,

              // Save Button
              IosButton(
                text: 'Simpan Perubahan',
                icon: CupertinoIcons.checkmark,
                isLoading: _isUploading || authProvider.isLoading,
                onPressed: (_isUploading || authProvider.isLoading) ? null : _handleSave,
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, bool isDark) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
          Text(
            value,
            style: (isDark ? AppTextStyles.caption1Dark : AppTextStyles.caption1Light).copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getRoleColor(String? role) {
    switch (role?.toLowerCase()) {
      case 'admin':
        return AppColors.statusClosed;
      case 'helpdesk':
        return AppColors.primaryLight;
      default:
        return AppColors.statusClosed;
    }
  }

  String _getRoleLabel(String? role) {
    switch (role?.toLowerCase()) {
      case 'admin':
        return 'ADMIN';
      case 'helpdesk':
        return 'HELPDESK';
      default:
        return 'USER';
    }
  }

  IosBadgeType _getRoleBadgeType(String? role) {
    switch (role?.toLowerCase()) {
      case 'admin':
        return IosBadgeType.admin;
      case 'helpdesk':
        return IosBadgeType.helpdesk;
      default:
        return IosBadgeType.user;
    }
  }
}
