import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/common_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const List<_OnboardData> _pages = [
    _OnboardData(
      icon: Icons.draw_outlined,
      accentColor: AppColors.primary,
      title: 'Design with\nArtificial Intelligence',
      description:
          'Describe your dream home and let our AI engine generate stunning architectural blueprints within seconds.',
      badge: 'SMART DESIGN',
    ),
    _OnboardData(
      icon: Icons.view_in_ar_rounded,
      accentColor: AppColors.accent,
      title: 'Visualize in\n3D Reality',
      description:
          'Explore every corner of your future home through photorealistic 3D renders before construction even begins.',
      badge: '3D PREVIEW',
    ),
    _OnboardData(
      icon: Icons.tune_rounded,
      accentColor: AppColors.neonPurple,
      title: 'Customize\nEvery Detail',
      description:
          'From floor plans to finishing touches — adjust layouts, materials, and aesthetics to match your vision perfectly.',
      badge: 'FULL CONTROL',
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  void _skip() {
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background gradient
          Container(
              decoration:
                  const BoxDecoration(gradient: AppColors.backgroundGradient)),

          // Decorative glow
          Positioned(
            top: -100,
            right: -80,
            child: _coloredOrb(_pages[_currentPage].accentColor, 300),
          ),
          Positioned(
            bottom: -80,
            left: -60,
            child: _coloredOrb(AppColors.primary, 200),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GlowText(
                        'ARCHI·AI',
                        style:
                            AppTextStyles.titleLarge.copyWith(letterSpacing: 4),
                        gradient: AppColors.primaryGradient,
                      ),
                      TextButton(
                        onPressed: _skip,
                        child: Text(
                          'Skip',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // PageView
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _pages.length,
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    itemBuilder: (_, i) => _OnboardPage(data: _pages[i]),
                  ),
                ),

                // Bottom controls
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: Column(
                    children: [
                      // Dot indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _pages.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: i == _currentPage ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              gradient: i == _currentPage
                                  ? AppColors.primaryGradient
                                  : null,
                              color: i == _currentPage
                                  ? null
                                  : AppColors.textMuted.withOpacity(0.4),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      PrimaryButton(
                        label: _currentPage == _pages.length - 1
                            ? 'Get Started'
                            : 'Continue',
                        onPressed: _nextPage,
                        icon: Icons.arrow_forward_rounded,
                      ),

                      if (_currentPage < _pages.length - 1) ...[
                        const SizedBox(height: 14),
                        OutlineButton(
                          label: 'Skip Introduction',
                          onPressed: _skip,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _coloredOrb(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withOpacity(0.15), Colors.transparent],
        ),
      ),
    );
  }
}

// ─── Single onboarding page ───────────────────────────────────────────────────
class _OnboardPage extends StatelessWidget {
  const _OnboardPage({required this.data});
  final _OnboardData data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 16),

          // Illustration area
          Expanded(
            flex: 5,
            child: GlassCard(
              glowColor: data.accentColor,
              borderOpacity: 0.2,
              padding: EdgeInsets.zero,
              shadows: [
                BoxShadow(
                  color: data.accentColor.withOpacity(0.25),
                  blurRadius: 32,
                  spreadRadius: -4,
                  offset: const Offset(0, 12),
                ),
              ],
              child: ClipRRect(
                borderRadius: AppRadius.card,
                child: Stack(
                  children: [
                    // Placeholder illustration background
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            data.accentColor.withOpacity(0.08),
                            AppColors.surface,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),

                    // Hexagonal grid pattern
                    CustomPaint(
                      painter: _HexPainter(color: data.accentColor),
                      size: Size.infinite,
                    ),

                    // Center icon illustration
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  data.accentColor.withOpacity(0.3),
                                  data.accentColor.withOpacity(0.05),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              border: Border.all(
                                color: data.accentColor.withOpacity(0.4),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: data.accentColor.withOpacity(0.4),
                                  blurRadius: 30,
                                  spreadRadius: -6,
                                ),
                              ],
                            ),
                            child: Icon(data.icon,
                                color: data.accentColor, size: 54),
                          ),

                          const SizedBox(height: 20),

                          // Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                  color: data.accentColor.withOpacity(0.4)),
                              color: data.accentColor.withOpacity(0.1),
                            ),
                            child: Text(
                              data.badge,
                              style: AppTextStyles.labelSmall.copyWith(
                                color: data.accentColor,
                                fontSize: 10,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Text content
          Expanded(
            flex: 3,
            child: Column(
              children: [
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (b) => LinearGradient(
                    colors: [Colors.white, data.accentColor.withOpacity(0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(Rect.fromLTWH(0, 0, b.width, b.height)),
                  child: Text(
                    data.title,
                    style: AppTextStyles.displayMedium
                        .copyWith(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  data.description,
                  style: AppTextStyles.bodyLarge.copyWith(height: 1.7),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Hex background painter ───────────────────────────────────────────────────
class _HexPainter extends CustomPainter {
  const _HexPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.05)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    const r = 30.0;
    const w = r * 2;
    const h = r * 1.732;

    for (double row = -1; row < size.height / h + 1; row++) {
      for (double col = -1; col < size.width / (w * 0.75) + 1; col++) {
        final cx = col * w * 0.75;
        final cy = row * h + (col.toInt().isOdd ? h / 2 : 0);
        _drawHex(canvas, paint, cx, cy, r);
      }
    }
  }

  void _drawHex(Canvas canvas, Paint paint, double cx, double cy, double r) {
    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = (i * 60 - 30) * 3.14159 / 180;
      final x = cx + r * cos(angle);
      final y = cy + r * sin(angle);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  double cos(double radians) => _cos(radians);
  double sin(double radians) => _sin(radians);

  static double _cos(double x) {
    // Taylor series approximation
    double result = 1;
    double term = 1;
    for (int i = 1; i <= 10; i++) {
      term *= -x * x / (2 * i * (2 * i - 1));
      result += term;
    }
    return result;
  }

  static double _sin(double x) {
    double result = x;
    double term = x;
    for (int i = 1; i <= 10; i++) {
      term *= -x * x / ((2 * i) * (2 * i + 1));
      result += term;
    }
    return result;
  }

  @override
  bool shouldRepaint(_HexPainter old) => old.color != color;
}

// ─── Data model ───────────────────────────────────────────────────────────────
class _OnboardData {
  const _OnboardData({
    required this.icon,
    required this.accentColor,
    required this.title,
    required this.description,
    required this.badge,
  });

  final IconData icon;
  final Color accentColor;
  final String title;
  final String description;
  final String badge;
}
