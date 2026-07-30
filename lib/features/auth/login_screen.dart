import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/common_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  bool _remember = false;
  int _tab = 0; // 0=login, 1=register

  // Register fields
  final _nameCtrl = TextEditingController();
  final _regEmail = TextEditingController();
  final _regPass = TextEditingController();
  bool _regObscure = true;
  double _strength = 0;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _nameCtrl.dispose();
    _regEmail.dispose();
    _regPass.dispose();
    super.dispose();
  }

  void _checkStrength(String val) {
    double s = 0;
    if (val.length >= 8) s += 0.25;
    if (RegExp(r'[A-Z]').hasMatch(val)) s += 0.25;
    if (RegExp(r'[0-9]').hasMatch(val)) s += 0.25;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(val)) s += 0.25;
    setState(() => _strength = s);
  }

  Future<void> _login() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _loading = false);
      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    }
  }

  Future<void> _register() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _loading = false;
        _tab = 0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppTheme.teal.withOpacity(0.9),
          content: const Text('Account created! Welcome to MediCore 🎉',
              style: TextStyle(
                  color: AppTheme.bgDeep, fontWeight: FontWeight.w600)),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  Color get _strengthColor {
    if (_strength <= 0.25) return AppTheme.error;
    if (_strength <= 0.5) return AppTheme.warning;
    return AppTheme.teal;
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: Stack(
        children: [
          // Background orbs
          _buildOrb(const Color(0x337C3AED), -80, -100, 320),
          _buildOrb(const Color(0x260FFCBE), null, -60, 280, right: 0),
          _buildOrb(const Color(0x26F472B6), h * 0.6, null, 250, right: 40),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  // Brand
                  FadeInDown(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            gradient: AppTheme.tealViolet,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: const [
                              BoxShadow(
                                  color: Color(0x590FFCBE), blurRadius: 24),
                            ],
                          ),
                          child: const Icon(Icons.favorite,
                              color: Colors.white, size: 26),
                        ),
                        const SizedBox(width: 14),
                        ShaderMask(
                          shaderCallback: (b) =>
                              AppTheme.tealViolet.createShader(b),
                          child: const Text(
                            'MediCore',
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 36),

                  // Tab switcher
                  FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    child: GlassCard(
                      padding: const EdgeInsets.all(4),
                      borderRadius: 14,
                      child: Row(
                        children: [
                          _tabBtn('Sign In', 0),
                          _tabBtn('Sign Up', 1),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Form card
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: GlassCard(
                      borderRadius: 24,
                      borderColor: AppTheme.borderTeal.withOpacity(0.2),
                      child:
                          _tab == 0 ? _buildLoginForm() : _buildRegisterForm(),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Social login
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    child: Column(
                      children: [
                        const Row(
                          children: [
                            Expanded(child: Divider(color: AppTheme.border)),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text('or continue with',
                                  style: TextStyle(
                                      color: AppTheme.textMuted, fontSize: 12)),
                            ),
                            Expanded(child: Divider(color: AppTheme.border)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                                child: _socialBtn('Google', _googleIcon())),
                            const SizedBox(width: 12),
                            Expanded(
                                child: _socialBtn(
                                    'Apple',
                                    const Icon(Icons.apple,
                                        color: AppTheme.textPrimary,
                                        size: 20))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Welcome back 👋',
            style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary)),
        const SizedBox(height: 4),
        const Text('Sign in to your MediCore account',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
        const SizedBox(height: 24),
        _inputField('Email Address', 'you@example.com', _emailCtrl,
            Icons.email_outlined),
        const SizedBox(height: 16),
        _inputField(
          'Password',
          '••••••••',
          _passCtrl,
          Icons.lock_outline,
          obscure: _obscure,
          suffixIcon: IconButton(
            icon: Icon(
                _obscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppTheme.textMuted,
                size: 20),
            onPressed: () => setState(() => _obscure = !_obscure),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => setState(() => _remember = !_remember),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: _remember ? AppTheme.teal : Colors.transparent,
                        border: Border.all(
                            color: _remember ? AppTheme.teal : AppTheme.border),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: _remember
                          ? const Icon(Icons.check,
                              color: AppTheme.bgDeep, size: 14)
                          : null,
                    ),
                    const SizedBox(width: 8),
                    const Text('Remember me',
                        style:
                            TextStyle(color: AppTheme.textMuted, fontSize: 13)),
                  ],
                ),
              ),
            ),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {},
                child: const Text('Forgot password?',
                    style: TextStyle(
                        color: AppTheme.teal,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        GradientButton(
          text: 'Sign In to MediCore',
          isLoading: _loading,
          onPressed: _loading ? null : _login,
        ),
        const SizedBox(height: 16),
        Center(
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => setState(() => _tab = 1),
              child: RichText(
                text: const TextSpan(
                  text: "Don't have an account? ",
                  style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
                  children: [
                    TextSpan(
                        text: 'Create one free',
                        style: TextStyle(
                            color: AppTheme.teal, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Create Account 🚀',
            style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary)),
        const SizedBox(height: 4),
        const Text('Start your health journey today',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
        const SizedBox(height: 24),
        _inputField('Full Name', 'John Doe', _nameCtrl, Icons.person_outline),
        const SizedBox(height: 16),
        _inputField('Email Address', 'you@example.com', _regEmail,
            Icons.email_outlined),
        const SizedBox(height: 16),
        _inputField(
          'Password',
          'Min. 8 characters',
          _regPass,
          Icons.lock_outline,
          obscure: _regObscure,
          onChanged: _checkStrength,
          suffixIcon: IconButton(
            icon: Icon(
                _regObscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppTheme.textMuted,
                size: 20),
            onPressed: () => setState(() => _regObscure = !_regObscure),
          ),
        ),
        if (_regPass.text.isNotEmpty) ...[
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _strength,
              backgroundColor: AppTheme.border,
              valueColor: AlwaysStoppedAnimation(_strengthColor),
              minHeight: 4,
            ),
          ),
        ],
        const SizedBox(height: 24),
        GradientButton(
          text: 'Create My Account',
          isLoading: _loading,
          onPressed: _loading ? null : _register,
        ),
        const SizedBox(height: 16),
        Center(
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => setState(() => _tab = 0),
              child: RichText(
                text: const TextSpan(
                  text: 'Already have an account? ',
                  style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
                  children: [
                    TextSpan(
                        text: 'Sign in',
                        style: TextStyle(
                            color: AppTheme.teal, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tabBtn(String label, int index) {
    final active = _tab == index;
    return Expanded(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => setState(() => _tab = index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              gradient: active ? AppTheme.primaryGradient : null,
              borderRadius: BorderRadius.circular(10),
              boxShadow: active
                  ? const [BoxShadow(color: Color(0x4D0FFCBE), blurRadius: 12)]
                  : null,
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: active ? AppTheme.bgDeep : AppTheme.textMuted,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputField(
    String label,
    String hint,
    TextEditingController ctrl,
    IconData icon, {
    bool obscure = false,
    Widget? suffixIcon,
    void Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(),
            style: const TextStyle(
                fontSize: 11,
                color: AppTheme.textMuted,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.7)),
        const SizedBox(height: 8),
        TextField(
          controller: ctrl,
          obscureText: obscure,
          onChanged: onChanged,
          style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: AppTheme.textMuted, size: 20),
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }

  Widget _socialBtn(String label, Widget icon) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 14),
      onTap: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 10),
          Text(label,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textPrimary)),
        ],
      ),
    );
  }

  Widget _googleIcon() {
    return const Icon(Icons.g_mobiledata, color: Color(0xFF4285F4), size: 24);
  }

  Widget _buildOrb(Color color, double? top, double? left, double size,
      {double? right, double? bottom}) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, Colors.transparent]),
        ),
      ),
    );
  }
}
