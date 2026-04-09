import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/common_widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();

  bool _isLoading = false;
  bool _emailSent = false;

  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..forward();
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _sendReset() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() {
          _isLoading = false;
          _emailSent = true;
        });
      }
    }
  }

  void _continueToOtp() {
    Navigator.pushNamed(context, AppRoutes.otpVerification);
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
                top: -100, right: -80, child: _orb(AppColors.accent, 280)),
            Positioned(
                bottom: -80, left: -60, child: _orb(AppColors.primary, 220)),
            SafeArea(
              child: FadeTransition(
                opacity: _fade,
                child: SlideTransition(
                  position: _slide,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),

                        // ── Back button ──────────────────────────────────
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

                        // ── Lock icon ────────────────────────────────────
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryGradient,
                            boxShadow: AppShadows.primaryGlow,
                          ),
                          child: const Icon(Icons.lock_reset_rounded,
                              color: Colors.white, size: 40),
                        ),

                        const SizedBox(height: 28),

                        const AiBadge(label: 'ACCOUNT RECOVERY'),
                        const SizedBox(height: 14),

                        GlowText(
                          'Forgot Your\nPassword?',
                          style: AppTextStyles.displayLarge,
                          gradient: AppColors.primaryGradient,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          _emailSent
                              ? 'A 6-digit OTP has been sent to your email. Check your inbox and enter the code.'
                              : 'No worries! Enter your registered email and we\'ll send you a one-time verification code.',
                          style: AppTextStyles.bodyLarge.copyWith(height: 1.7),
                        ),

                        const SizedBox(height: 40),

                        // ── Email sent state ─────────────────────────────
                        if (_emailSent)
                          _buildSuccessState()
                        else
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                GlassInputField(
                                  label: 'Registered Email',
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
                                const SizedBox(height: 32),
                                PrimaryButton(
                                  label: 'Send Reset Code',
                                  isLoading: _isLoading,
                                  onPressed: _sendReset,
                                  icon: Icons.send_rounded,
                                ),
                              ],
                            ),
                          ),

                        const Spacer(),

                        // ── Back to login ────────────────────────────────
                        Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Remembered it? ',
                                  style: AppTextStyles.bodyMedium),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Text(
                                  'Back to Sign In',
                                  style: AppTextStyles.accent
                                      .copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessState() {
    return GlassCard(
      glowColor: AppColors.success,
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.success.withOpacity(0.12),
              border: Border.all(color: AppColors.success.withOpacity(0.4)),
              boxShadow: [
                BoxShadow(
                    color: AppColors.success.withOpacity(0.3), blurRadius: 20)
              ],
            ),
            child: const Icon(Icons.mark_email_read_outlined,
                color: AppColors.success, size: 32),
          ),
          const SizedBox(height: 16),
          Text(
            'Email Sent Successfully!',
            style: AppTextStyles.titleLarge.copyWith(color: AppColors.success),
          ),
          const SizedBox(height: 8),
          Text(
            'We sent a code to\n${_emailCtrl.text}',
            style: AppTextStyles.bodyMedium.copyWith(height: 1.6),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Enter Verification Code',
            onPressed: _continueToOtp,
            icon: Icons.pin_outlined,
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: _sendReset,
            child: Text(
              'Didn\'t receive it? Resend Code',
              style: AppTextStyles.accent.copyWith(fontSize: 13),
            ),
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
