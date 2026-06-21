import 'package:flutter/material.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/medical_illustration.dart';
import '../widgets/email_field.dart';
import '../widgets/password_field.dart';
import '../widgets/login_button.dart';
import '../widgets/create_account_button.dart';
import '../widgets/guest_access.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    // Handle login logic here
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Login button pressed'),
      ),
    );
  }

  void _handleCreateAccount() {
    // Handle create account logic here
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Create account pressed'),
      ),
    );
  }

  void _handleGuestAccess() {
    // Handle guest access logic here
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Continue as Guest pressed'),
      ),
    );
  }

  void _handleForgotPassword() {
    // Handle forgot password logic here
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Forgot password pressed'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: const AppBarWidget(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Medical Illustration
              const MedicalIllustration(),
              const SizedBox(height: 24),

              // Headline
              Text(
                'Welcome back',
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Secure access to your health data',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),

              // Form
              Column(
                children: [
                  EmailField(controller: _emailController),
                  const SizedBox(height: 16),
                  PasswordField(controller: _passwordController),
                  const SizedBox(height: 24),
                  LoginButton(onPressed: _handleLogin),
                  const SizedBox(height: 8),
                  CreateAccountButton(onPressed: _handleCreateAccount),
                ],
              ),
              const SizedBox(height: 24),

              // Guest Access
              GuestAccess(onPressed: _handleGuestAccess),
            ],
          ),
        ),
      ),
    );
  }
}