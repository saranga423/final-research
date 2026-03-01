import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';

enum AuthFormMode { login, register }

class AuthForm extends StatefulWidget {
  final AuthFormMode mode;

  /// Called when user submits the form successfully.
  /// For login: (email, password, rememberMe)
  /// For register: (email, password, rememberMe) -> rememberMe can be ignored
  final Future<void> Function(String email, String password, bool rememberMe)
      onSubmit;

  /// Optional: show backend/validation error from parent screen.
  final String? errorText;

  /// Optional: initial email (e.g. from Remember Me).
  final String? initialEmail;

  /// Optional: initial remember me state (login only).
  final bool initialRememberMe;

  /// Optional: disable inputs while loading.
  final bool isLoading;

  const AuthForm({
    super.key,
    required this.mode,
    required this.onSubmit,
    this.errorText,
    this.initialEmail,
    this.initialRememberMe = true,
    this.isLoading = false,
  });

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _emailController;
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = true;

  bool get _isRegister => widget.mode == AuthFormMode.register;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail ?? "");
    _rememberMe = widget.initialRememberMe;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    if (_isRegister && _passwordController.text != _confirmController.text) {
      // Use SnackBar for mismatch feedback (user friendly)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match.")),
      );
      return;
    }

    await widget.onSubmit(
      _emailController.text.trim(),
      _passwordController.text,
      _rememberMe,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            _isRegister ? "Create Account" : "Sign in",
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0B2B1B),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _isRegister
                ? "Create an account to access sensors, detection and analytics."
                : "Login to access sensors, detection and analytics.",
            style: theme.textTheme.bodySmall?.copyWith(
              color: const Color(0xFF4A5A52),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          if (widget.errorText != null) ...[
            _ErrorBanner(message: widget.errorText!),
            const SizedBox(height: 10),
          ],
          TextFormField(
            controller: _emailController,
            enabled: !widget.isLoading,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            decoration: const InputDecoration(
              labelText: "Email",
              hintText: "example@email.com",
              prefixIcon: Icon(Icons.email_rounded),
              border: OutlineInputBorder(),
            ),
            validator: Validators.email,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _passwordController,
            enabled: !widget.isLoading,
            obscureText: _obscurePassword,
            textInputAction:
                _isRegister ? TextInputAction.next : TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            decoration: InputDecoration(
              labelText: "Password",
              hintText: "••••••••",
              prefixIcon: const Icon(Icons.lock_rounded),
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: widget.isLoading
                    ? null
                    : () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_rounded
                      : Icons.visibility_off_rounded,
                ),
                tooltip: _obscurePassword ? "Show password" : "Hide password",
              ),
            ),
            validator: (v) =>
                Validators.requiredField(v, fieldName: "Password"),
            onFieldSubmitted: _isRegister ? null : (_) => _submit(),
          ),
          if (_isRegister) ...[
            const SizedBox(height: 12),
            TextFormField(
              controller: _confirmController,
              enabled: !widget.isLoading,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: "Confirm Password",
                hintText: "••••••••",
                prefixIcon: Icon(Icons.lock_outline_rounded),
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  Validators.requiredField(v, fieldName: "Confirm password"),
              onFieldSubmitted: (_) => _submit(),
            ),
          ],
          const SizedBox(height: 10),
          if (!_isRegister)
            Row(
              children: [
                Checkbox(
                  value: _rememberMe,
                  onChanged: widget.isLoading
                      ? null
                      : (v) => setState(() => _rememberMe = v ?? true),
                ),
                const Text("Remember me"),
                const Spacer(),
                TextButton(
                  onPressed: widget.isLoading
                      ? null
                      : () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text("Forgot password not implemented yet."),
                            ),
                          );
                        },
                  child: const Text("Forgot password?"),
                ),
              ],
            ),
          const SizedBox(height: 6),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: widget.isLoading ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0E5E3A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: widget.isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      _isRegister ? "Create Account" : "Login",
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;

  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE8E8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFB3B3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: Color(0xFFB00020)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFF6B0B16),
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
