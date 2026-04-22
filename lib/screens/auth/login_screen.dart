import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_router.dart';
import '../../../core/constants.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/neu_box.dart';
import '../../../widgets/custom_text_field.dart';

/// Neumorphic Login Screen dengan full redesign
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

  // Demo accounts untuk quick login
  final Map<String, String> _demoAccounts = {
    'budi@company.com': 'password123',
    'ahmad@company.com': 'helpdesk123',
    'diana@company.com': 'admin123',
  };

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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Email atau password salah',
            style: TextStyle(color: AppColors.textPrimary),
          ),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _fillDemoAccount(String email, String password) {
    _emailController.text = email;
    _passwordController.text = password;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSizes.paddingLarge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo dan Title
                _buildHeader(),

                SizedBox(height: AppSizes.marginXLarge * 2),

                // Login Form
                _buildLoginForm(),

                SizedBox(height: AppSizes.marginLarge),

                // Divider dengan "atau"
                _buildDivider(),

                SizedBox(height: AppSizes.marginLarge),

                // Demo Accounts Section
                _buildDemoAccounts(),

                SizedBox(height: AppSizes.marginLarge),

                // Register Link
                _buildRegisterLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build header dengan logo dan title
  Widget _buildHeader() {
    return Column(
      children: [
        // Logo container dengan neumorphic style
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            boxShadow: NeuShadow.raised,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryAccent,
                AppColors.secondaryAccent,
              ],
            ),
          ),
          child: Center(
            child: Icon(
              Icons.support_agent_rounded,
              size: 50,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(height: AppSizes.marginLarge),
        Text(
          AppStrings.appFullName,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: AppSizes.fontXXXLarge,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
          ),
        ),
        SizedBox(height: AppSizes.marginSmall),
        Text(
          'Masuk ke akun Anda',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: AppSizes.fontMedium,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }

  /// Build login form dengan neumorphic style
  Widget _buildLoginForm() {
    return NeuBox(
      padding: EdgeInsets.all(AppSizes.paddingLarge),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Email Field
            CustomTextField(
              label: 'Email',
              hint: 'Masukkan email Anda',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.email_outlined,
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
            SizedBox(height: AppSizes.marginMedium),

            // Password Field
            CustomTextField(
              label: 'Password',
              hint: 'Masukkan password Anda',
              controller: _passwordController,
              obscureText: true,
              prefixIcon: Icons.lock_outline,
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
            SizedBox(height: AppSizes.marginMedium),

            // Forgot Password
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  // TODO: Implement forgot password
                },
                child: Text(
                  'Lupa Password?',
                  style: TextStyle(
                    color: AppColors.primaryAccent,
                    fontSize: AppSizes.fontSmall,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSizes.marginMedium),

            // Login Button
            NeuButton(
              isPrimary: true,
              onPressed: _isLoading ? null : _handleLogin,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppSizes.paddingMedium),
                child: _isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.textPrimary,
                        ),
                      )
                    : Text(
                        'Masuk',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: AppSizes.fontLarge,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                        textAlign: TextAlign.center,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build divider dengan teks "atau"
  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: AppColors.textMuted,
            thickness: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.marginMedium),
          child: Text(
            'atau gunakan akun demo',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: AppSizes.fontSmall,
              fontFamily: 'Poppins',
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: AppColors.textMuted,
            thickness: 1,
          ),
        ),
      ],
    );
  }

  /// Build demo accounts section
  Widget _buildDemoAccounts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Akun Demo',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: AppSizes.fontMedium,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
        ),
        SizedBox(height: AppSizes.marginMedium),
        ..._demoAccounts.entries.map((entry) {
          final email = entry.key;
          final password = entry.value;
          String role;
          String displayName;

          if (email.contains('budi')) {
            role = 'User';
            displayName = 'Budi Santoso';
          } else if (email.contains('ahmad')) {
            role = 'Helpdesk';
            displayName = 'Ahmad Wijaya';
          } else {
            role = 'Admin';
            displayName = 'Diana Putri';
          }

          return Padding(
            padding: EdgeInsets.only(bottom: AppSizes.marginSmall),
            child: NeuCard(
              onTap: () => _fillDemoAccount(email, password),
              borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
              padding: EdgeInsets.all(AppSizes.paddingMedium),
              child: Row(
                children: [
                  // Avatar
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      boxShadow: NeuShadow.raised,
                    ),
                    child: Center(
                      child: Text(
                        _getInitials(displayName),
                        style: TextStyle(
                          color: AppColors.primaryAccent,
                          fontSize: AppSizes.fontMedium,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSizes.marginMedium),
                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: AppSizes.fontMedium,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        Text(
                          role,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: AppSizes.fontSmall,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Chevron icon
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  /// Build register link
  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Belum punya akun? ',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: AppSizes.fontMedium,
            fontFamily: 'Poppins',
          ),
        ),
        TextButton(
          onPressed: () {
            AppRouter.navigateToRegister(context);
          },
          child: Text(
            'Daftar Sekarang',
            style: TextStyle(
              color: AppColors.primaryAccent,
              fontSize: AppSizes.fontMedium,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }

  /// Helper untuk dapat initials dari nama
  String _getInitials(String name) {
    final names = name.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    } else if (names.length == 1) {
      return names[0][0].toUpperCase();
    }
    return 'U';
  }
}
