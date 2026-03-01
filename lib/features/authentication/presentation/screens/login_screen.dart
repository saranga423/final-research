import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../injection_container.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;
  String? _errorText;

  // Remember Me state loaded from storage
  bool _rememberMe = true;
  String? _initialEmail;

  @override
  void initState() {
    super.initState();
    _loadRemembered();
  }

  Future<void> _loadRemembered() async {
    final storage = sl<StorageService>();

    final remember = await storage.read(AppConstants.rememberMeKey) as bool?;
    final email =
        await storage.read(AppConstants.rememberedEmailKey) as String?;

    if (!mounted) return;
    setState(() {
      _rememberMe = remember ?? true;
      _initialEmail = (_rememberMe) ? email : null;
    });
  }

  Future<void> _handleLogin(
      String email, String password, bool rememberMe) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _errorText = null;
      _isLoading = true;
    });

    try {
      final auth = sl<AuthController>();
      final storage = sl<StorageService>();

      await auth.login(email.trim(), password);

      if (!mounted) return;

      // If controller sets an error message:
      if (auth.errorMessage != null) {
        setState(() => _errorText = auth.errorMessage);
        return;
      }

      // Remember Me persistence
      await storage.write(AppConstants.rememberMeKey, rememberMe);
      if (rememberMe) {
        await storage.write(AppConstants.rememberedEmailKey, email.trim());
      } else {
        await storage.delete(AppConstants.rememberedEmailKey);
      }

      Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
    } catch (_) {
      setState(() => _errorText =
          "Login failed. Please check your email/password and try again.");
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
                    const SizedBox(height: 10),
                    const _Header(),
                    const SizedBox(height: 18),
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
                        mode: AuthFormMode.login,
                        isLoading: _isLoading,
                        errorText: _errorText,
                        initialEmail: _initialEmail,
                        initialRememberMe: _rememberMe,
                        onSubmit: _handleLogin,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _isLoading
                          ? null
                          : () =>
                              Navigator.pushNamed(context, AppRoutes.register),
                      icon: const Icon(Icons.person_add_alt_1_rounded),
                      label: const Text("Create new account"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white.withOpacity(0.8)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      "Tip: For best results, detect flowers early morning and verify sensor readings before pollination.",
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

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 26,
          backgroundColor: Colors.white,
          child: Icon(Icons.eco_rounded, color: Color(0xFF0E5E3A), size: 28),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Smart Pollination Assistant",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "IoT • Flower Detection • Analytics",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.80),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
