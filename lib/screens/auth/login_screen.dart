import 'package:flutter/cupertino.dart';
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

/// iOS Minimalist Login Screen
/// Clean, flat design with iOS aesthetics
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.login(
      _emailController.text.trim(),
      _passwordController.text,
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

    showCupertinoDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Login Gagal',
          style: isDark ? AppTextStyles.headlineDark : AppTextStyles.headlineLight,
        ),
        content: Text(
          'Email atau password salah',
          style: isDark
              ? AppTextStyles.bodyDark
              : AppTextStyles.bodyLight,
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
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: AppSpacing.screenPadding,
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo/Title
                  Icon(
                    CupertinoIcons.ticket,
                    size: 80,
                    color: isDark
                        ? AppColors.primaryDark
                        : AppColors.primaryLight,
                  ),
                  AppSpacing.vxxl,

                  Text(
                    'Selamat Datang',
                    style: isDark
                        ? AppTextStyles.largeTitleDark
                        : AppTextStyles.largeTitleLight,
                    textAlign: TextAlign.center,
                  ),
                  AppSpacing.vsm,
                  Text(
                    'Sign in to continue',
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

                  // Email Input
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

                  // Password Input
                  IosInput(
                    label: 'Password',
                    hint: 'Enter your password',
                    controller: _passwordController,
                    type: IosInputType.password,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _handleLogin(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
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
                        color: AppColors.priorityHigh.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
                        border: Border.all(
                          color: AppColors.priorityHigh,
                          width: AppSpacing.borderWidth,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            CupertinoIcons.exclamationmark_triangle,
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

                  // Login Button
                  IosButton(
                    text: 'Sign In',
                    onPressed: _handleLogin,
                    type: IosButtonType.primary,
                    fullWidth: true,
                    isLoading: _isLoading,
                    enabled: !_isLoading,
                  ),
                  AppSpacing.vlg,

                  // Register Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t have an account? ',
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
                        onTap: () => AppRouter.navigateToRegister(context),
                        child: Text(
                          'Sign Up',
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
