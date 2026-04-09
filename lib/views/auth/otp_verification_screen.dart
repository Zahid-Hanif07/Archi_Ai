import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/common_widgets.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen>
    with SingleTickerProviderStateMixin {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  bool _isLoading = false;
  bool _hasError = false;
  int _resendSecs = 60;
  Timer? _timer;

  late AnimationController _shakeCtrl;
  late Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeCtrl, curve: Curves.elasticIn),
    );
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() => _resendSecs = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_resendSecs > 0) {
        setState(() => _resendSecs--);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  void _onChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    }
    setState(() => _hasError = false);
  }

  void _onKeyPress(RawKeyEvent event, int index) {
    if (event is RawKeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _verify() async {
    if (_otp.length < 6) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    setState(() => _isLoading = false);

    // Simulate wrong OTP for demo (correct: 123456)
    if (_otp == '123456') {
      Navigator.pushNamed(context, AppRoutes.resetPassword);
    } else {
      setState(() => _hasError = true);
      for (final c in _controllers) {
        c.clear();
      }
      _focusNodes[0].requestFocus();
      _shakeCtrl.forward(from: 0);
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
            Positioned(top: -80, left: -60, child: _orb(AppColors.accent, 260)),
            Positioned(
                bottom: -60, right: -40, child: _orb(AppColors.primary, 200)),
            SafeArea(
              child: Padding(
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

                    // ── Header icon ────────────────────────────────────
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.accentGradient,
                        boxShadow: AppShadows.accentGlow,
                      ),
                      child: const Icon(Icons.verified_outlined,
                          color: Colors.white, size: 40),
                    ),

                    const SizedBox(height: 28),

                    const AiBadge(label: 'OTP VERIFICATION'),
                    const SizedBox(height: 14),

                    GlowText(
                      'Enter\nVerification Code',
                      style: AppTextStyles.displayMedium,
                      gradient: AppColors.accentGradient,
                    ),

                    const SizedBox(height: 12),

                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.bodyLarge,
                        children: [
                          const TextSpan(text: 'We sent a 6-digit code to '),
                          TextSpan(
                            text: 'ahmed@example.com',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 48),

                    // ── OTP Input ──────────────────────────────────────
                    AnimatedBuilder(
                      animation: _shakeAnim,
                      builder: (_, child) {
                        final offset = _shakeAnim.value > 0
                            ? 10 * (0.5 - (_shakeAnim.value % 0.2)).abs()
                            : 0.0;
                        return Transform.translate(
                          offset: Offset(offset, 0),
                          child: child,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                            6,
                            (i) => _OtpBox(
                                  controller: _controllers[i],
                                  focusNode: _focusNodes[i],
                                  hasError: _hasError,
                                  onChanged: (v) => _onChanged(v, i),
                                  onKeyPress: (e) => _onKeyPress(e, i),
                                  onTap: () {
                                    _controllers[i].selection =
                                        TextSelection.fromPosition(
                                      TextPosition(
                                          offset: _controllers[i].text.length),
                                    );
                                  },
                                )),
                      ),
                    ),

                    if (_hasError) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.error_outline,
                              color: AppColors.error, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'Incorrect code. Try again (hint: 123456)',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.error,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],

                    const SizedBox(height: 40),

                    PrimaryButton(
                      label: 'Verify Code',
                      isLoading: _isLoading,
                      onPressed: _otp.length == 6 ? _verify : null,
                      icon: Icons.check_circle_outline_rounded,
                      gradient: _otp.length == 6
                          ? AppColors.accentGradient
                          : const LinearGradient(colors: [
                              AppColors.cardBorder,
                              AppColors.cardBorder,
                            ]),
                    ),

                    const SizedBox(height: 28),

                    // ── Resend countdown ───────────────────────────────
                    Center(
                      child: _resendSecs > 0
                          ? RichText(
                              text: TextSpan(
                                style: AppTextStyles.bodyMedium,
                                children: [
                                  const TextSpan(text: 'Resend code in '),
                                  TextSpan(
                                    text:
                                        '0:${_resendSecs.toString().padLeft(2, '0')}',
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      color: AppColors.accent,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : GestureDetector(
                              onTap: _startCountdown,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.refresh_rounded,
                                      color: AppColors.accent, size: 16),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Resend Code',
                                    style: AppTextStyles.accent
                                        .copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                    ),

                    const Spacer(),

                    // ── Info card ──────────────────────────────────────
                    GlassCard(
                      glowColor: AppColors.accent,
                      borderOpacity: 0.15,
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline,
                              color: AppColors.accent, size: 18),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Check your spam folder if you don\'t see the email. The code expires in 10 minutes.',
                              style: AppTextStyles.bodyMedium
                                  .copyWith(fontSize: 12),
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
          ],
        ),
      ),
    );
  }

  Widget _orb(Color c, double s) => Container(
        width: s,
        height: s,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient:
              RadialGradient(colors: [c.withOpacity(0.14), Colors.transparent]),
        ),
      );
}

// ─── Single OTP input box ─────────────────────────────────────────────────────
class _OtpBox extends StatelessWidget {
  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.hasError,
    required this.onChanged,
    required this.onKeyPress,
    required this.onTap,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasError;
  final ValueChanged<String> onChanged;
  final ValueChanged<RawKeyEvent> onKeyPress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46,
      height: 58,
      child: RawKeyboardListener(
        focusNode: FocusNode(),
        onKey: onKeyPress,
        child: TextFormField(
          controller: controller,
          focusNode: focusNode,
          onTap: onTap,
          onChanged: onChanged,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: AppTextStyles.headlineMedium.copyWith(
            color: hasError ? AppColors.error : AppColors.textPrimary,
          ),
          cursorColor: AppColors.accent,
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: hasError
                ? AppColors.error.withOpacity(0.08)
                : focusNode.hasFocus
                    ? AppColors.primary.withOpacity(0.08)
                    : AppColors.surfaceLight,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.cardBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: hasError
                    ? AppColors.error.withOpacity(0.6)
                    : AppColors.cardBorder,
                width: hasError ? 1.5 : 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
            ),
          ),
        ),
      ),
    );
  }
}
