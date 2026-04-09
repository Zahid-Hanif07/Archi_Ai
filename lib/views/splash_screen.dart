// import 'package:flutter/material.dart';
// import 'dart:async';
// import '../utils/constants.dart';
// import '../widgets/common_widgets.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _logoController;
//   late AnimationController _textController;
//   late Animation<double> _logoScale;
//   late Animation<double> _logoOpacity;
//   late Animation<double> _textOpacity;
//   late Animation<Offset> _textSlide;

//   @override
//   void initState() {
//     super.initState();

//     _logoController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1000),
//     );
//     _textController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
//       CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
//     );
//     _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _logoController, curve: Curves.easeOut),
//     );
//     _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _textController, curve: Curves.easeOut),
//     );
//     _textSlide = Tween<Offset>(
//       begin: const Offset(0, 0.4),
//       end: Offset.zero,
//     ).animate(
//         CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic));

//     _startSequence();
//   }

//   Future<void> _startSequence() async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     _logoController.forward();
//     await Future.delayed(const Duration(milliseconds: 600));
//     _textController.forward();
//     await Future.delayed(const Duration(milliseconds: 2200));
//     if (mounted) {
//       Navigator.pushReplacementNamed(context, AppRoutes.login);
//     }
//   }

//   @override
//   void dispose() {
//     _logoController.dispose();
//     _textController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: Container(
//         decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
//         child: Stack(
//           children: [
//             // ── Decorative glow orbs ────────────────────────────────────────
//             Positioned(
//               top: -80,
//               left: -60,
//               child: _glowOrb(AppColors.primary, 260),
//             ),
//             Positioned(
//               bottom: -100,
//               right: -80,
//               child: _glowOrb(AppColors.accent, 300),
//             ),
//             Positioned(
//               top: 200,
//               right: -40,
//               child: _glowOrb(AppColors.neonPurple, 160),
//             ),

//             // ── Grid overlay ────────────────────────────────────────────────
//             CustomPaint(painter: _GridPainter(), size: Size.infinite),

//             // ── Main content ────────────────────────────────────────────────
//             Center(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Logo
//                   AnimatedBuilder(
//                     animation: _logoController,
//                     builder: (_, child) => Opacity(
//                       opacity: _logoOpacity.value,
//                       child: Transform.scale(
//                         scale: _logoScale.value,
//                         child: child,
//                       ),
//                     ),
//                     child: _buildLogo(),
//                   ),

//                   const SizedBox(height: 32),

//                   // App name + tagline
//                   SlideTransition(
//                     position: _textSlide,
//                     child: FadeTransition(
//                       opacity: _textOpacity,
//                       child: Column(
//                         children: [
//                           GlowText(
//                             'ARCHI·AI',
//                             style: AppTextStyles.displayLarge.copyWith(
//                               fontSize: 42,
//                               letterSpacing: 6,
//                             ),
//                             gradient: AppColors.primaryGradient,
//                           ),
//                           const SizedBox(height: 12),
//                           Text(
//                             'Design Your Dream Home with AI',
//                             style: AppTextStyles.bodyLarge.copyWith(
//                               color: AppColors.textSecondary,
//                               letterSpacing: 0.5,
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                           const SizedBox(height: 32),
//                           const AiBadge(),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ── Bottom loader bar ───────────────────────────────────────────
//             Positioned(
//               bottom: 60,
//               left: 60,
//               right: 60,
//               child: FadeTransition(
//                 opacity: _textOpacity,
//                 child: Column(
//                   children: [
//                     _LoaderBar(),
//                     const SizedBox(height: 12),
//                     Text(
//                       'Initializing AI Engine...',
//                       style: AppTextStyles.labelSmall,
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLogo() {
//     return Container(
//       width: 120,
//       height: 120,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: const LinearGradient(
//           colors: [Color(0xFF6C3AFF), Color(0xFF00D4FF)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: [
//           BoxShadow(
//               color: AppColors.primary.withOpacity(0.6),
//               blurRadius: 40,
//               spreadRadius: -4),
//           BoxShadow(
//               color: AppColors.accent.withOpacity(0.3),
//               blurRadius: 60,
//               spreadRadius: -8),
//         ],
//       ),
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           Container(
//             width: 96,
//             height: 96,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border:
//                   Border.all(color: Colors.white.withOpacity(0.15), width: 1),
//             ),
//           ),
//           const Icon(Icons.architecture, color: Colors.white, size: 52),
//         ],
//       ),
//     );
//   }

//   Widget _glowOrb(Color color, double size) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(
//               color: color.withOpacity(0.18),
//               blurRadius: size * 0.6,
//               spreadRadius: size * 0.1),
//         ],
//         gradient: RadialGradient(
//           colors: [color.withOpacity(0.12), Colors.transparent],
//         ),
//       ),
//     );
//   }
// }

// // ─── Animated loader bar ───────────────────────────────────────────────────────
// class _LoaderBar extends StatefulWidget {
//   @override
//   State<_LoaderBar> createState() => _LoaderBarState();
// }

// class _LoaderBarState extends State<_LoaderBar>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;
//   late Animation<double> _progress;

//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 2400));
//     _progress = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
//     );
//     _ctrl.forward();
//   }

//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _progress,
//       builder: (_, __) => Container(
//         height: 2,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: AppColors.cardBorder,
//         ),
//         alignment: Alignment.centerLeft,
//         child: FractionallySizedBox(
//           widthFactor: _progress.value,
//           child: Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               gradient: AppColors.primaryGradient,
//               boxShadow: AppShadows.accentGlow,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── Perspective grid background painter ─────────────────────────────────────
// class _GridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = AppColors.primary.withOpacity(0.04)
//       ..strokeWidth = 0.5
//       ..style = PaintingStyle.stroke;

//     const step = 40.0;
//     for (double x = 0; x <= size.width; x += step) {
//       canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
//     }
//     for (double y = 0; y <= size.height; y += step) {
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
//     }
//   }

//   @override
//   bool shouldRepaint(_GridPainter _) => false;
// }

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:async';
import '../utils/constants.dart';
import '../widgets/common_widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Navigate after delay
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (context.mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          children: [
            // ── Animated glow orbs ──────────────────────────────────────
            Positioned(
              top: -80,
              left: -60,
              child: const _GlowOrb(AppColors.primary, 300)
                  .animate()
                  .fadeIn(duration: 1200.ms)
                  .scale(begin: const Offset(0.5, 0.5), curve: Curves.easeOut),
            ),
            Positioned(
              bottom: -100,
              right: -80,
              child: const _GlowOrb(AppColors.accent, 320)
                  .animate(delay: 300.ms)
                  .fadeIn(duration: 1200.ms)
                  .scale(begin: const Offset(0.5, 0.5), curve: Curves.easeOut),
            ),
            Positioned(
              top: 200,
              right: -40,
              child: const _GlowOrb(AppColors.neonPurple, 180)
                  .animate(delay: 600.ms)
                  .fadeIn(duration: 1000.ms),
            ),

            // ── Grid ────────────────────────────────────────────────────
            CustomPaint(painter: _GridPainter(), size: Size.infinite),

            // ── Main content ─────────────────────────────────────────────
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo bounce in
                  _LogoWidget().animate().fadeIn(duration: 700.ms).scale(
                        begin: const Offset(0.4, 0.4),
                        end: const Offset(1.0, 1.0),
                        duration: 800.ms,
                        curve: Curves.elasticOut,
                      ),

                  const SizedBox(height: 32),

                  // App name — slide up + fade
                  GlowText(
                    'ARCHI·AI',
                    style: AppTextStyles.displayLarge.copyWith(
                      fontSize: 42,
                      letterSpacing: 6,
                    ),
                    gradient: AppColors.primaryGradient,
                  )
                      .animate(delay: 500.ms)
                      .fadeIn(duration: 600.ms)
                      .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),

                  const SizedBox(height: 12),

                  // Tagline
                  Text(
                    'Design Your Dream Home with AI',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  )
                      .animate(delay: 700.ms)
                      .fadeIn(duration: 600.ms)
                      .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),

                  const SizedBox(height: 24),

                  // Badge
                  const AiBadge()
                      .animate(delay: 900.ms)
                      .fadeIn(duration: 500.ms)
                      .scale(begin: const Offset(0.7, 0.7)),
                ],
              ),
            ),

            // ── Bottom progress bar ──────────────────────────────────────
            Positioned(
              bottom: 60,
              left: 60,
              right: 60,
              child: Column(
                children: [
                  _AnimatedProgressBar()
                      .animate(delay: 800.ms)
                      .fadeIn(duration: 500.ms),
                  const SizedBox(height: 12),
                  Text(
                    'Initializing AI Engine...',
                    style: AppTextStyles.labelSmall,
                    textAlign: TextAlign.center,
                  ).animate(delay: 900.ms).fadeIn(duration: 400.ms),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Logo Widget ──────────────────────────────────────────────────────────────
class _LogoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
              color: AppColors.primary.withOpacity(0.6),
              blurRadius: 40,
              spreadRadius: -4),
          BoxShadow(
              color: AppColors.accent.withOpacity(0.3),
              blurRadius: 60,
              spreadRadius: -8),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.15)),
            ),
          ),
          const Icon(Icons.architecture, color: Colors.white, size: 52),
        ],
      ),
    );
  }
}

// ─── Animated Progress Bar ────────────────────────────────────────────────────
class _AnimatedProgressBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.cardBorder,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: AppColors.primaryGradient,
            boxShadow: AppShadows.accentGlow,
          ),
        ).animate().custom(
              duration: 2400.ms,
              curve: Curves.easeInOut,
              builder: (ctx, value, child) => FractionallySizedBox(
                widthFactor: value,
                child: child,
              ),
            ),
      ),
    );
  }
}

// ─── Glow Orb ────────────────────────────────────────────────────────────────
class _GlowOrb extends StatelessWidget {
  const _GlowOrb(this.color, this.size);
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withOpacity(0.16), Colors.transparent],
        ),
      ),
    );
  }
}

// ─── Grid Painter ────────────────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = AppColors.primary.withOpacity(0.04)
      ..strokeWidth = 0.5;
    const step = 40.0;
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
