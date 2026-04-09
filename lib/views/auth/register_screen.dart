import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/common_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _agreeTerms = false;
  bool _isLoading = false;

  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  // Password strength
  int _strength = 0;
  static const List<String> _strengthLabels = [
    '',
    'Weak',
    'Fair',
    'Good',
    'Strong'
  ];
  static const List<Color> _strengthColors = [
    Colors.transparent,
    AppColors.error,
    Colors.orange,
    Colors.yellow,
    AppColors.success,
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..forward();
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _passwordCtrl.addListener(_checkStrength);
  }

  void _checkStrength() {
    final p = _passwordCtrl.text;
    int score = 0;
    if (p.length >= 6) score++;
    if (p.length >= 10) score++;
    if (RegExp(r'[A-Z]').hasMatch(p)) score++;
    if (RegExp(r'[0-9!@#\$%^&*]').hasMatch(p)) score++;
    setState(() => _strength = score);
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  void _register() async {
    if (!_agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please accept the terms & conditions'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.pushNamed(context, AppRoutes.otpVerification);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          children: [
            Positioned(
                top: -80, right: -60, child: _orb(AppColors.accent, 280)),
            Positioned(
                bottom: -60, left: -40, child: _orb(AppColors.neonPurple, 200)),
            CustomPaint(painter: _FaintGridPainter(), size: Size.infinite),
            SafeArea(
              child: FadeTransition(
                opacity: _fadeAnim,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),

                              // ── Back + title ──────────────────────────────
                              _buildTopBar(context),

                              const SizedBox(height: 28),

                              const AiBadge(label: 'CREATE ACCOUNT'),
                              const SizedBox(height: 14),
                              GlowText(
                                'Join\nArchi·AI',
                                style: AppTextStyles.displayLarge,
                                gradient: AppColors.primaryGradient,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Start designing stunning homes powered by artificial intelligence.',
                                style: AppTextStyles.bodyLarge,
                              ),

                              const SizedBox(height: 36),

                              // ── Full name ─────────────────────────────────
                              GlassInputField(
                                label: 'Full Name',
                                hint: 'Ahmed Hassan',
                                controller: _nameCtrl,
                                prefixIcon: Icons.person_outline_rounded,
                                validator: (v) => (v?.isEmpty ?? true)
                                    ? 'Name is required'
                                    : null,
                              ),

                              const SizedBox(height: 18),

                              // ── Email ─────────────────────────────────────
                              GlassInputField(
                                label: 'Email Address',
                                hint: 'ahmed@example.com',
                                controller: _emailCtrl,
                                prefixIcon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) {
                                  if (v?.isEmpty ?? true) {
                                    return 'Email is required';
                                  }
                                  if (!v!.contains('@')) {
                                    return 'Enter a valid email';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 18),

                              // ── Phone ─────────────────────────────────────
                              GlassInputField(
                                label: 'Phone Number',
                                hint: '+92 300 0000000',
                                controller: _phoneCtrl,
                                prefixIcon: Icons.phone_outlined,
                                keyboardType: TextInputType.phone,
                                validator: (v) => (v?.isEmpty ?? true)
                                    ? 'Phone is required'
                                    : null,
                              ),

                              const SizedBox(height: 18),

                              // ── Password ──────────────────────────────────
                              GlassInputField(
                                label: 'Password',
                                hint: '••••••••',
                                controller: _passwordCtrl,
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscurePass,
                                suffixIcon: GestureDetector(
                                  onTap: () => setState(
                                      () => _obscurePass = !_obscurePass),
                                  child: Icon(
                                    _obscurePass
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: AppColors.textMuted,
                                    size: 20,
                                  ),
                                ),
                                validator: (v) {
                                  if (v?.isEmpty ?? true) {
                                    return 'Password is required';
                                  }
                                  if (v!.length < 6) return 'Min. 6 characters';
                                  return null;
                                },
                              ),

                              const SizedBox(height: 10),

                              // ── Strength bar ──────────────────────────────
                              if (_passwordCtrl.text.isNotEmpty)
                                _buildStrengthBar(),

                              const SizedBox(height: 18),

                              // ── Confirm password ──────────────────────────
                              GlassInputField(
                                label: 'Confirm Password',
                                hint: '••••••••',
                                controller: _confirmPassCtrl,
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscureConfirm,
                                suffixIcon: GestureDetector(
                                  onTap: () => setState(
                                      () => _obscureConfirm = !_obscureConfirm),
                                  child: Icon(
                                    _obscureConfirm
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: AppColors.textMuted,
                                    size: 20,
                                  ),
                                ),
                                validator: (v) {
                                  if (v?.isEmpty ?? true) {
                                    return 'Please confirm password';
                                  }
                                  if (v != _passwordCtrl.text) {
                                    return 'Passwords do not match';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 24),

                              // ── Terms ─────────────────────────────────────
                              _buildTermsRow(),

                              const SizedBox(height: 28),

                              // ── Register button ───────────────────────────
                              PrimaryButton(
                                label: 'Create Account',
                                isLoading: _isLoading,
                                onPressed: _register,
                                icon: Icons.person_add_rounded,
                              ),

                              const SizedBox(height: 20),

                              // ── Login link ────────────────────────────────
                              Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text('Already have an account? ',
                                        style: AppTextStyles.bodyMedium),
                                    GestureDetector(
                                      onTap: () => Navigator.pop(context),
                                      child: Text('Sign In',
                                          style: AppTextStyles.accent.copyWith(
                                              fontWeight: FontWeight.w700)),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.cardBorder),
              color: AppColors.surfaceLight,
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: AppColors.textPrimary, size: 16),
          ),
        ),
        const SizedBox(width: 14),
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.primaryGradient,
                boxShadow: AppShadows.primaryGlow,
              ),
              child:
                  const Icon(Icons.architecture, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 8),
            GlowText(
              'ARCHI·AI',
              style: AppTextStyles.titleLarge.copyWith(letterSpacing: 3),
              gradient: AppColors.primaryGradient,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStrengthBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (i) {
            final filled = i < _strength;
            return Expanded(
              child: Container(
                margin: const EdgeInsets.only(right: 6),
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: filled
                      ? _strengthColors[_strength]
                      : AppColors.cardBorder,
                  boxShadow: filled
                      ? [
                          BoxShadow(
                              color:
                                  _strengthColors[_strength].withOpacity(0.5),
                              blurRadius: 8)
                        ]
                      : null,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        if (_strength > 0)
          Text(
            'Password strength: ${_strengthLabels[_strength]}',
            style: AppTextStyles.labelSmall.copyWith(
              color: _strengthColors[_strength],
              fontSize: 11,
            ),
          ),
      ],
    );
  }

  Widget _buildTermsRow() {
    return GestureDetector(
      onTap: () => setState(() => _agreeTerms = !_agreeTerms),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(top: 1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              gradient: _agreeTerms ? AppColors.primaryGradient : null,
              border: Border.all(
                color: _agreeTerms ? Colors.transparent : AppColors.cardBorder,
              ),
              color: _agreeTerms ? null : AppColors.surfaceLight,
            ),
            child: _agreeTerms
                ? const Icon(Icons.check_rounded, color: Colors.white, size: 14)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTextStyles.bodyMedium.copyWith(fontSize: 13),
                children: [
                  const TextSpan(text: 'I agree to the '),
                  TextSpan(
                    text: 'Terms of Service',
                    style: AppTextStyles.accent.copyWith(fontSize: 13),
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: AppTextStyles.accent.copyWith(fontSize: 13),
                  ),
                  const TextSpan(text: ' of Archi·AI'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orb(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
            colors: [color.withOpacity(0.14), Colors.transparent]),
      ),
    );
  }
}

class _FaintGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = AppColors.primary.withOpacity(0.03)
      ..strokeWidth = 0.5;
    const step = 36.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
