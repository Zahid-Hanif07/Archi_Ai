import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/common_widgets.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  bool _resetDone = false;
  int _strength = 0;

  late AnimationController _fadeCtrl;
  late Animation<double> _fade;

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

  static const List<String> _requirements = [
    'At least 8 characters',
    'One uppercase letter',
    'One number or symbol',
    'Matches confirmation',
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..forward();
    _fade = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _passCtrl.addListener(_checkStrength);
  }

  void _checkStrength() {
    final p = _passCtrl.text;
    int s = 0;
    if (p.length >= 8) s++;
    if (p.length >= 12) s++;
    if (RegExp(r'[A-Z]').hasMatch(p)) s++;
    if (RegExp(r'[0-9!@#\$%^&*]').hasMatch(p)) s++;
    setState(() => _strength = s.clamp(0, 4));
  }

  List<bool> get _requirementsMet => [
        _passCtrl.text.length >= 8,
        RegExp(r'[A-Z]').hasMatch(_passCtrl.text),
        RegExp(r'[0-9!@#\$%^&*]').hasMatch(_passCtrl.text),
        _passCtrl.text == _confirmCtrl.text && _passCtrl.text.isNotEmpty,
      ];

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _resetPassword() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() {
          _isLoading = false;
          _resetDone = true;
        });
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
                top: -100, right: -80, child: _orb(AppColors.primary, 280)),
            Positioned(
                bottom: -80, left: -60, child: _orb(AppColors.accent, 220)),
            SafeArea(
              child: FadeTransition(
                opacity: _fade,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.cardBorder),
                            color: AppColors.surfaceLight,
                          ),
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: AppColors.textPrimary, size: 16),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // ── Icon ──────────────────────────────────────────
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.primaryGradient,
                          boxShadow: AppShadows.glowButton,
                        ),
                        child: const Icon(Icons.lock_open_rounded,
                            color: Colors.white, size: 40),
                      ),

                      const SizedBox(height: 28),

                      const AiBadge(label: 'NEW PASSWORD'),
                      const SizedBox(height: 14),

                      GlowText(
                        'Create New\nPassword',
                        style: AppTextStyles.displayMedium,
                        gradient: AppColors.primaryGradient,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Your new password must be different from the previous one and meet all security requirements.',
                        style: AppTextStyles.bodyLarge.copyWith(height: 1.7),
                      ),

                      const SizedBox(height: 36),

                      if (_resetDone)
                        _buildSuccessCard(context)
                      else
                        Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ── New password ──────────────────────────
                              GlassInputField(
                                label: 'New Password',
                                hint: '••••••••',
                                controller: _passCtrl,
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
                                  if (v!.length < 8) return 'Min. 8 characters';
                                  return null;
                                },
                              ),

                              const SizedBox(height: 12),

                              // ── Strength bar ──────────────────────────
                              if (_passCtrl.text.isNotEmpty) ...[
                                Row(
                                  children: List.generate(4, (i) {
                                    final filled = i < _strength;
                                    return Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 6),
                                        height: 4,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          color: filled
                                              ? _strengthColors[_strength]
                                              : AppColors.cardBorder,
                                          boxShadow: filled
                                              ? [
                                                  BoxShadow(
                                                    color: _strengthColors[
                                                            _strength]
                                                        .withOpacity(0.5),
                                                    blurRadius: 8,
                                                  )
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
                                    '${_strengthLabels[_strength]} password',
                                    style: AppTextStyles.labelSmall.copyWith(
                                      color: _strengthColors[_strength],
                                      fontSize: 11,
                                    ),
                                  ),
                              ],

                              const SizedBox(height: 20),

                              // ── Confirm password ──────────────────────
                              GlassInputField(
                                label: 'Confirm New Password',
                                hint: '••••••••',
                                controller: _confirmCtrl,
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscureConfirm,
                                onChanged: (_) => setState(() {}),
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
                                  if (v != _passCtrl.text) {
                                    return 'Passwords do not match';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 24),

                              // ── Requirements checklist ────────────────
                              GlassCard(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Password Requirements',
                                        style: AppTextStyles.titleLarge
                                            .copyWith(fontSize: 14)),
                                    const SizedBox(height: 12),
                                    ...List.generate(_requirements.length, (i) {
                                      final met = _requirementsMet[i];
                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 8),
                                        child: Row(
                                          children: [
                                            AnimatedContainer(
                                              duration: const Duration(
                                                  milliseconds: 200),
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                gradient: met
                                                    ? AppColors.primaryGradient
                                                    : null,
                                                border: Border.all(
                                                  color: met
                                                      ? Colors.transparent
                                                      : AppColors.cardBorder,
                                                ),
                                                color: met
                                                    ? null
                                                    : AppColors.surface,
                                              ),
                                              child: met
                                                  ? const Icon(
                                                      Icons.check_rounded,
                                                      color: Colors.white,
                                                      size: 12)
                                                  : null,
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              _requirements[i],
                                              style: AppTextStyles.bodyMedium
                                                  .copyWith(
                                                fontSize: 12,
                                                color: met
                                                    ? AppColors.success
                                                    : AppColors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 28),

                              PrimaryButton(
                                label: 'Reset Password',
                                isLoading: _isLoading,
                                onPressed: _resetPassword,
                                icon: Icons.lock_reset_rounded,
                              ),

                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessCard(BuildContext context) {
    return GlassCard(
      glowColor: AppColors.success,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.success.withOpacity(0.12),
              border: Border.all(color: AppColors.success.withOpacity(0.4)),
              boxShadow: [
                BoxShadow(
                    color: AppColors.success.withOpacity(0.35), blurRadius: 24)
              ],
            ),
            child: const Icon(Icons.check_circle_outline_rounded,
                color: AppColors.success, size: 44),
          ),
          const SizedBox(height: 20),
          Text('Password Reset!',
              style: AppTextStyles.headlineLarge
                  .copyWith(color: AppColors.success)),
          const SizedBox(height: 8),
          Text(
            'Your password has been successfully updated.\nYou can now sign in with your new password.',
            style: AppTextStyles.bodyMedium.copyWith(height: 1.7),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          PrimaryButton(
            label: 'Sign In Now',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
              (_) => false,
            ),
            icon: Icons.login_rounded,
          ),
        ],
      ),
    );
  }

  Widget _orb(Color c, double s) => Container(
        width: s,
        height: s,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient:
              RadialGradient(colors: [c.withOpacity(0.13), Colors.transparent]),
        ),
      );
}
