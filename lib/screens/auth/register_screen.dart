import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/theme_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/ios/ios_card.dart';
import '../../../widgets/ios/ios_button.dart';
import '../../../widgets/ios/ios_input.dart';

/// iOS Minimalist Register Screen
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _departmentController = TextEditingController();
  final _positionController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _departmentController.dispose();
    _positionController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.register(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      department: _departmentController.text.trim(),
      position: _positionController.text.trim(),
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
    );

    setState(() => _isLoading = false);

    if (success && mounted) {
      AppRouter.navigateToMain(context);
    } else if (mounted) {
      _showErrorDialog();
    }
  }

  void _showErrorDialog() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final authProvider = context.read<AuthProvider>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Registration Failed',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        content: Text(
          authProvider.errorMessage ?? 'An error occurred',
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
    final isDark = themeProvider.isDark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : AppColors.backgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        title: Text(
          'Create Account',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: AppSpacing.screenPadding,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Icon
                  Icon(
                    Icons.person_add_rounded,
                    size: 64,
                    color: isDark
                        ? AppColors.primaryDark
                        : AppColors.primaryLight,
                  ),
                  AppSpacing.vxxl,

                  Text(
                    'Sign Up',
                    style: isDark
                        ? AppTextStyles.largeTitleDark
                        : AppTextStyles.largeTitleLight,
                    textAlign: TextAlign.center,
                  ),
                  AppSpacing.vsm,
                  Text(
                    'Create your account to get started',
                    style: (isDark
                            ? AppTextStyles.bodyDark
                            : AppTextStyles.bodyLight)
                        .copyWith(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  AppSpacing.vxxl,

                  // Form Fields
                  IosInput(
                    label: 'Full Name',
                    hint: 'Enter your full name',
                    controller: _fullNameController,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Full name is required';
                      }
                      return null;
                    },
                  ),
                  AppSpacing.vmd,

                  IosInput(
                    label: 'Email',
                    hint: 'Enter your email',
                    controller: _emailController,
                    type: IosInputType.email,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      }
                      if (!value.contains('@')) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  AppSpacing.vmd,

                  IosInput(
                    label: 'Phone',
                    hint: 'Enter your phone number',
                    controller: _phoneController,
                    type: IosInputType.phone,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Phone number is required';
                      }
                      return null;
                    },
                  ),
                  AppSpacing.vmd,

                  Row(
                    children: [
                      Expanded(
                        child: IosInput(
                          label: 'Department',
                          hint: 'Department',
                          controller: _departmentController,
                          textInputAction: TextInputAction.next,
                        ),
                      ),
                      AppSpacing.hmd,
                      Expanded(
                        child: IosInput(
                          label: 'Position',
                          hint: 'Position',
                          controller: _positionController,
                          textInputAction: TextInputAction.next,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.vmd,

                  IosInput(
                    label: 'Password',
                    hint: 'Create a password',
                    controller: _passwordController,
                    type: IosInputType.password,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  AppSpacing.vmd,

                  IosInput(
                    label: 'Confirm Password',
                    hint: 'Confirm your password',
                    controller: _confirmPasswordController,
                    type: IosInputType.password,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _handleRegister(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  AppSpacing.vlg,

                  // Error Message
                  if (authProvider.errorMessage != null) ...[
                    Container(
                      padding: AppSpacing.inputPadding,
                      decoration: BoxDecoration(
                        color: AppColors.priorityHigh.withValues(alpha: 0.1),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusInput),
                        border: Border.all(
                          color: AppColors.priorityHigh,
                          width: AppSpacing.borderWidth,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: AppSpacing.iconMedium,
                            color: AppColors.priorityHigh,
                          ),
                          AppSpacing.hsm,
                          Expanded(
                            child: Text(
                              authProvider.errorMessage!,
                              style: (isDark
                                      ? AppTextStyles.bodyDark
                                      : AppTextStyles.bodyLight)
                                  .copyWith(color: AppColors.priorityHigh),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.vlg,
                  ],

                  // Register Button
                  IosButton(
                    text: 'Create Account',
                    onPressed: _handleRegister,
                    type: IosButtonType.primary,
                    fullWidth: true,
                    isLoading: _isLoading,
                    enabled: !_isLoading,
                  ),
                  AppSpacing.vlg,

                  // Login Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: (isDark
                                ? AppTextStyles.bodyDark
                                : AppTextStyles.bodyLight)
                            .copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => AppRouter.navigateToLogin(context),
                        child: Text(
                          'Sign In',
                          style: (isDark
                                  ? AppTextStyles.bodyMediumDark
                                  : AppTextStyles.bodyMediumLight)
                              .copyWith(color: AppColors.statusOpen),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
