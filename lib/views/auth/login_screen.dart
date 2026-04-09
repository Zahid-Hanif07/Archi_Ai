// import 'package:flutter/material.dart';
// import '../../utils/constants.dart';
// import '../../widgets/custom_button.dart';
// import '../../widgets/common_widgets.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen>
//     with SingleTickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   final _emailCtrl = TextEditingController();
//   final _passwordCtrl = TextEditingController();

//   bool _obscure = true;
//   bool _isLoading = false;
//   bool _rememberMe = false;

//   late AnimationController _fadeCtrl;
//   late Animation<double> _fadeAnim;
//   late Animation<Offset> _slideAnim;

//   @override
//   void initState() {
//     super.initState();
//     _fadeCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 900),
//     )..forward();

//     _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
//     _slideAnim = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
//         .animate(
//             CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOutCubic));
//   }

//   @override
//   void dispose() {
//     _fadeCtrl.dispose();
//     _emailCtrl.dispose();
//     _passwordCtrl.dispose();
//     super.dispose();
//   }

//   void _login() async {
//     if (_formKey.currentState?.validate() ?? false) {
//       setState(() => _isLoading = true);
//       await Future.delayed(const Duration(seconds: 2));
//       if (mounted) {
//         setState(() => _isLoading = false);
//         Navigator.pushReplacementNamed(context, AppRoutes.home);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: Container(
//         decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
//         child: Stack(
//           children: [
//             // ── Decorative orbs ─────────────────────────────────────────
//             const Positioned(
//               top: -100,
//               left: -80,
//               child: _Orb(AppColors.primary, 300),
//             ),
//             const Positioned(
//               bottom: -80,
//               right: -60,
//               child: _Orb(AppColors.accent, 240),
//             ),

//             // ── Grid ────────────────────────────────────────────────────
//             CustomPaint(painter: _FaintGridPainter(), size: Size.infinite),

//             SafeArea(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 24),
//                 child: FadeTransition(
//                   opacity: _fadeAnim,
//                   child: SlideTransition(
//                     position: _slideAnim,
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const SizedBox(height: 40),

//                           // ── Logo ───────────────────────────────────────
//                           _buildLogo(),

//                           const SizedBox(height: 36),

//                           // ── Headline ───────────────────────────────────
//                           const AiBadge(label: 'SECURE LOGIN'),
//                           const SizedBox(height: 14),
//                           GlowText(
//                             'Welcome\nBack',
//                             style: AppTextStyles.displayLarge,
//                             gradient: AppColors.primaryGradient,
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             'Sign in to continue designing your dream home.',
//                             style: AppTextStyles.bodyLarge,
//                           ),

//                           const SizedBox(height: 40),

//                           // ── Email ──────────────────────────────────────
//                           GlassInputField(
//                             label: 'Email Address',
//                             hint: 'you@example.com',
//                             controller: _emailCtrl,
//                             prefixIcon: Icons.email_outlined,
//                             keyboardType: TextInputType.emailAddress,
//                             validator: (v) {
//                               if (v == null || v.isEmpty) {
//                                 return 'Email is required';
//                               }
//                               if (!v.contains('@')) {
//                                 return 'Enter a valid email';
//                               }
//                               return null;
//                             },
//                           ),

//                           const SizedBox(height: 20),

//                           // ── Password ───────────────────────────────────
//                           GlassInputField(
//                             label: 'Password',
//                             hint: '••••••••',
//                             controller: _passwordCtrl,
//                             prefixIcon: Icons.lock_outline_rounded,
//                             obscureText: _obscure,
//                             suffixIcon: GestureDetector(
//                               onTap: () => setState(() => _obscure = !_obscure),
//                               child: Icon(
//                                 _obscure
//                                     ? Icons.visibility_off_outlined
//                                     : Icons.visibility_outlined,
//                                 color: AppColors.textMuted,
//                                 size: 20,
//                               ),
//                             ),
//                             validator: (v) {
//                               if (v == null || v.isEmpty) {
//                                 return 'Password is required';
//                               }
//                               if (v.length < 6) return 'Min. 6 characters';
//                               return null;
//                             },
//                           ),

//                           const SizedBox(height: 14),

//                           // ── Remember me + Forgot ───────────────────────
//                           Row(
//                             children: [
//                               GestureDetector(
//                                 onTap: () =>
//                                     setState(() => _rememberMe = !_rememberMe),
//                                 child: Row(
//                                   children: [
//                                     AnimatedContainer(
//                                       duration:
//                                           const Duration(milliseconds: 200),
//                                       width: 22,
//                                       height: 22,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(6),
//                                         gradient: _rememberMe
//                                             ? AppColors.primaryGradient
//                                             : null,
//                                         border: Border.all(
//                                           color: _rememberMe
//                                               ? Colors.transparent
//                                               : AppColors.cardBorder,
//                                         ),
//                                         color: _rememberMe
//                                             ? null
//                                             : AppColors.surfaceLight,
//                                       ),
//                                       child: _rememberMe
//                                           ? const Icon(Icons.check_rounded,
//                                               color: Colors.white, size: 14)
//                                           : null,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Text('Remember me',
//                                         style: AppTextStyles.bodyMedium
//                                             .copyWith(fontSize: 13)),
//                                   ],
//                                 ),
//                               ),
//                               const Spacer(),
//                               GestureDetector(
//                                 onTap: () => Navigator.pushNamed(
//                                     context, AppRoutes.forgotPassword),
//                                 child: Text(
//                                   'Forgot Password?',
//                                   style: AppTextStyles.accent
//                                       .copyWith(fontSize: 13),
//                                 ),
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 32),

//                           // ── Login button ───────────────────────────────
//                           PrimaryButton(
//                             label: 'Sign In',
//                             isLoading: _isLoading,
//                             onPressed: _login,
//                             icon: Icons.login_rounded,
//                           ),

//                           const SizedBox(height: 24),

//                           // ── Divider ────────────────────────────────────
//                           _buildDivider(),

//                           const SizedBox(height: 24),

//                           // ── Social login ───────────────────────────────
//                           _buildSocialButtons(),

//                           const SizedBox(height: 36),

//                           // ── Register link ──────────────────────────────
//                           Center(
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Text(
//                                   "Don't have an account? ",
//                                   style: AppTextStyles.bodyMedium,
//                                 ),
//                                 GestureDetector(
//                                   onTap: () => Navigator.pushNamed(
//                                       context, AppRoutes.register),
//                                   child: Text(
//                                     'Create Account',
//                                     style: AppTextStyles.accent.copyWith(
//                                       fontWeight: FontWeight.w700,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           const SizedBox(height: 32),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLogo() {
//     return Row(
//       children: [
//         Container(
//           width: 48,
//           height: 48,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             gradient: AppColors.primaryGradient,
//             boxShadow: AppShadows.primaryGlow,
//           ),
//           child: const Icon(Icons.architecture, color: Colors.white, size: 26),
//         ),
//         const SizedBox(width: 12),
//         GlowText(
//           'ARCHI·AI',
//           style: AppTextStyles.headlineLarge.copyWith(letterSpacing: 3),
//           gradient: AppColors.primaryGradient,
//         ),
//       ],
//     );
//   }

//   Widget _buildDivider() {
//     return Row(
//       children: [
//         const Expanded(
//             child: Divider(color: AppColors.cardBorder, thickness: 1)),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Text(
//             'OR CONTINUE WITH',
//             style: AppTextStyles.labelSmall.copyWith(fontSize: 10),
//           ),
//         ),
//         const Expanded(
//             child: Divider(color: AppColors.cardBorder, thickness: 1)),
//       ],
//     );
//   }

//   Widget _buildSocialButtons() {
//     return Row(
//       children: [
//         Expanded(
//             child: _SocialButton(
//                 label: 'Google',
//                 icon: Icons.g_mobiledata_rounded,
//                 onTap: () {})),
//         const SizedBox(width: 12),
//         Expanded(
//             child: _SocialButton(
//                 label: 'Apple', icon: Icons.apple_rounded, onTap: () {})),
//         const SizedBox(width: 12),
//         Expanded(
//             child: _SocialButton(
//                 label: 'Facebook', icon: Icons.facebook_rounded, onTap: () {})),
//       ],
//     );
//   }
// }

// // ─── Social login button ───────────────────────────────────────────────────────
// class _SocialButton extends StatelessWidget {
//   const _SocialButton({
//     required this.label,
//     required this.icon,
//     required this.onTap,
//   });
//   final String label;
//   final IconData icon;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 52,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppRadius.md),
//           border: Border.all(color: AppColors.cardBorder),
//           color: AppColors.surfaceLight,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: AppColors.textSecondary, size: 22),
//             const SizedBox(height: 2),
//             Text(label, style: AppTextStyles.labelSmall.copyWith(fontSize: 9)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── Orb ──────────────────────────────────────────────────────────────────────
// class _Orb extends StatelessWidget {
//   const _Orb(this.color, this.size);
//   final Color color;
//   final double size;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: RadialGradient(
//           colors: [color.withOpacity(0.15), Colors.transparent],
//         ),
//       ),
//     );
//   }
// }

// // ─── Faint grid painter ───────────────────────────────────────────────────────
// class _FaintGridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = AppColors.primary.withOpacity(0.03)
//       ..strokeWidth = 0.5;
//     const step = 36.0;
//     for (double x = 0; x <= size.width; x += step) {
//       canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
//     }
//     for (double y = 0; y <= size.height; y += step) {
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
//     }
//   }

//   @override
//   bool shouldRepaint(_) => false;
// }

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/common_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  // Controllers — StatelessWidget mein ValueNotifier use
  static final _emailCtrl = TextEditingController();
  static final _passwordCtrl = TextEditingController();
  static final _obscure = ValueNotifier<bool>(true);
  static final _remember = ValueNotifier<bool>(false);
  static final _isLoading = ValueNotifier<bool>(false);

  void _login(BuildContext context) async {
    _isLoading.value = true;
    await Future.delayed(2000.ms);
    _isLoading.value = false;
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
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
            // ── Animated orbs ───────────────────────────────────────────
            Positioned(
              top: -100,
              left: -80,
              child: _orb(AppColors.primary, 300)
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .scale(
                      begin: const Offset(0.3, 0.3),
                      curve: Curves.easeOutCubic),
            ),
            Positioned(
              bottom: -80,
              right: -60,
              child: _orb(AppColors.accent, 240)
                  .animate(delay: 200.ms)
                  .fadeIn(duration: 800.ms)
                  .scale(
                      begin: const Offset(0.3, 0.3),
                      curve: Curves.easeOutCubic),
            ),

            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),

                    // Logo
                    _buildLogo().animate().fadeIn(duration: 500.ms).slideX(
                        begin: -0.2, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: 36),

                    // Badge
                    const AiBadge(label: 'SECURE LOGIN')
                        .animate(delay: 150.ms)
                        .fadeIn(duration: 400.ms)
                        .scale(begin: const Offset(0.7, 0.7)),

                    const SizedBox(height: 14),

                    // Headline
                    GlowText(
                      'Welcome\nBack',
                      style: AppTextStyles.displayLarge,
                      gradient: AppColors.primaryGradient,
                    )
                        .animate(delay: 200.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: 8),

                    Text(
                      'Sign in to continue designing your dream home.',
                      style: AppTextStyles.bodyLarge,
                    ).animate(delay: 300.ms).fadeIn(duration: 400.ms),

                    const SizedBox(height: 40),

                    // Email field
                    GlassInputField(
                      label: 'Email Address',
                      hint: 'you@example.com',
                      controller: _emailCtrl,
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    )
                        .animate(delay: 400.ms)
                        .fadeIn(duration: 450.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: 20),

                    // Password field
                    ValueListenableBuilder<bool>(
                      valueListenable: _obscure,
                      builder: (_, obs, __) => GlassInputField(
                        label: 'Password',
                        hint: '••••••••',
                        controller: _passwordCtrl,
                        prefixIcon: Icons.lock_outline_rounded,
                        obscureText: obs,
                        suffixIcon: GestureDetector(
                          onTap: () => _obscure.value = !obs,
                          child: Icon(
                            obs
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.textMuted,
                            size: 20,
                          ),
                        ),
                      ),
                    )
                        .animate(delay: 500.ms)
                        .fadeIn(duration: 450.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: 14),

                    // Remember + Forgot
                    Row(
                      children: [
                        ValueListenableBuilder<bool>(
                          valueListenable: _remember,
                          builder: (_, rem, __) => GestureDetector(
                            onTap: () => _remember.value = !rem,
                            child: Row(
                              children: [
                                AnimatedContainer(
                                  duration: 200.ms,
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    gradient:
                                        rem ? AppColors.primaryGradient : null,
                                    border: Border.all(
                                      color: rem
                                          ? Colors.transparent
                                          : AppColors.cardBorder,
                                    ),
                                    color: rem ? null : AppColors.surfaceLight,
                                  ),
                                  child: rem
                                      ? const Icon(Icons.check_rounded,
                                          color: Colors.white, size: 14)
                                      : null,
                                ),
                                const SizedBox(width: 8),
                                Text('Remember me',
                                    style: AppTextStyles.bodyMedium
                                        .copyWith(fontSize: 13)),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(
                              context, AppRoutes.forgotPassword),
                          child: Text('Forgot Password?',
                              style:
                                  AppTextStyles.accent.copyWith(fontSize: 13)),
                        ),
                      ],
                    ).animate(delay: 600.ms).fadeIn(duration: 400.ms),

                    const SizedBox(height: 32),

                    // Login button
                    ValueListenableBuilder<bool>(
                      valueListenable: _isLoading,
                      builder: (_, loading, __) => PrimaryButton(
                        label: 'Sign In',
                        isLoading: loading,
                        onPressed: () => _login(context),
                        icon: Icons.login_rounded,
                      ),
                    )
                        .animate(delay: 700.ms)
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: 24),

                    // Divider
                    _buildDivider()
                        .animate(delay: 800.ms)
                        .fadeIn(duration: 400.ms),

                    const SizedBox(height: 24),

                    // Social buttons
                    _buildSocialButtons()
                        .animate(delay: 900.ms)
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: 36),

                    // Register link
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Don't have an account? ",
                              style: AppTextStyles.bodyMedium),
                          GestureDetector(
                            onTap: () => Navigator.pushNamed(
                                context, AppRoutes.register),
                            child: Text('Create Account',
                                style: AppTextStyles.accent
                                    .copyWith(fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    ).animate(delay: 1000.ms).fadeIn(duration: 400.ms),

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

  Widget _buildLogo() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: AppShadows.primaryGlow,
          ),
          child: const Icon(Icons.architecture, color: Colors.white, size: 26),
        ),
        const SizedBox(width: 12),
        GlowText(
          'ARCHI·AI',
          style: AppTextStyles.headlineLarge.copyWith(letterSpacing: 3),
          gradient: AppColors.primaryGradient,
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(
            child: Divider(color: AppColors.cardBorder, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('OR CONTINUE WITH',
              style: AppTextStyles.labelSmall.copyWith(fontSize: 10)),
        ),
        const Expanded(
            child: Divider(color: AppColors.cardBorder, thickness: 1)),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return const Row(
      children: [
        Expanded(
            child:
                _SocialBtn(label: 'Google', icon: Icons.g_mobiledata_rounded)),
        SizedBox(width: 12),
        Expanded(child: _SocialBtn(label: 'Apple', icon: Icons.apple_rounded)),
        SizedBox(width: 12),
        Expanded(
            child: _SocialBtn(label: 'Facebook', icon: Icons.facebook_rounded)),
      ],
    );
  }

  Widget _orb(Color color, double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
              colors: [color.withOpacity(0.15), Colors.transparent]),
        ),
      );
}

class _SocialBtn extends StatelessWidget {
  const _SocialBtn({required this.label, required this.icon});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.cardBorder),
          color: AppColors.surfaceLight,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 22),
            const SizedBox(height: 2),
            Text(label, style: AppTextStyles.labelSmall.copyWith(fontSize: 9)),
          ],
        ),
      ),
    );
  }
}
