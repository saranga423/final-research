import 'package:flutter/material.dart';
import '../../../../injection_container.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_form.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isLoading = false;
  String? _errorText;

  Future<void> _handleRegister(String email, String password, bool _) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _errorText = null;
      _isLoading = true;
    });

    try {
      final auth = sl<AuthController>();
      await auth.register(email.trim(), password);

      if (!mounted) return;

      if (auth.errorMessage != null) {
        setState(() => _errorText = auth.errorMessage);
        return;
      }

      // If your controller auto-logins, go dashboard:
      // Navigator.pushReplacementNamed(context, AppRoutes.dashboard);

      // Better UX: go back to login and show success:
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Account created successfully. Please login.")),
      );
      Navigator.popUntil(context, ModalRoute.withName(AppRoutes.login));
    } catch (_) {
      setState(() => _errorText = "Registration failed. Please try again.");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0E5E3A), Color(0xFF1B8A5A), Color(0xFFF4F7F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed:
                              _isLoading ? null : () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back_rounded,
                              color: Colors.white),
                          tooltip: "Back",
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "Create Account",
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.94),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 18,
                            offset: const Offset(0, 10),
                            color: Colors.black.withOpacity(0.10),
                          ),
                        ],
                      ),
                      child: AuthForm(
                        mode: AuthFormMode.register,
                        isLoading: _isLoading,
                        errorText: _errorText,
                        onSubmit: _handleRegister,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed:
                          _isLoading ? null : () => Navigator.pop(context),
                      child: Text(
                        "Already have an account? Login",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Tip: Use early morning images for highest detection accuracy.",
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withOpacity(0.82),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
