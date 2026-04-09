import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/navigation_provider.dart';

class InteriorResultsScreen extends StatelessWidget {
  const InteriorResultsScreen({super.key});

  static const List<_IResult> _results = [
    _IResult(
        title: 'Design Alpha',
        score: 97,
        gradient: [Color(0xFF6C3AFF), Color(0xFF2D1B8E)],
        accentHex: 0xFF6C3AFF,
        desc:
            'Bold geometric patterns with sleek furniture and ambient lighting.',
        features: [
          'LED Cove Lighting',
          'Feature Wall',
          'Built-in Storage',
          'Statement Sofa'
        ]),
    _IResult(
        title: 'Design Beta',
        score: 94,
        gradient: [Color(0xFF00D4FF), Color(0xFF005F80)],
        accentHex: 0xFF00D4FF,
        desc: 'Soft neutral tones with layered textures and natural accents.',
        features: [
          'Natural Textures',
          'Soft Lighting',
          'Plants',
          'Layered Rugs'
        ]),
    _IResult(
        title: 'Design Gamma',
        score: 89,
        gradient: [Color(0xFFBB00FF), Color(0xFF500080)],
        accentHex: 0xFFBB00FF,
        desc: 'Dark moody palette with dramatic lighting and luxury materials.',
        features: [
          'Dark Palette',
          'Dramatic Lights',
          'Velvet Accents',
          'Gold Details'
        ]),
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();
    final imagePath = prov.uploadedImagePath ?? '';
    final roomType = prov.selectedRoomType ?? 'Room';
    final style = prov.interiorStyle ?? 'modern';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          children: [
            Positioned(
              top: -80,
              right: -60,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF00D4FF).withOpacity(0.1),
                      Colors.transparent
                    ],
                  ),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(0.8, 0.8),
                  end: const Offset(1.2, 1.2),
                  duration: 4000.ms,
                  curve: Curves.easeInOut),
            ),
            SafeArea(
              child: CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: _buildHeader(context, roomType, style)
                        .animate()
                        .fadeIn(duration: 500.ms)
                        .slideY(
                            begin: -0.1, end: 0, curve: Curves.easeOutCubic),
                  ),

                  // Original photo preview
                  if (imagePath.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                        child: _OriginalPhotoCard(imagePath: imagePath)
                            .animate(delay: 200.ms)
                            .fadeIn(duration: 500.ms)
                            .slideY(
                                begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                      ),
                    ),

                  // Design result cards
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 18),
                        child: _InteriorResultCard(
                          result: _results[i],
                          rank: i + 1,
                          index: i,
                          roomType: roomType,
                        )
                            .animate(
                                delay: Duration(milliseconds: 300 + i * 150))
                            .fadeIn(duration: 550.ms)
                            .slideY(
                                begin: 0.3, end: 0, curve: Curves.easeOutCubic),
                      ),
                      childCount: _results.length,
                    ),
                  ),

                  // Regenerate buttons
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 40),
                      child: Column(
                        children: [
                          OutlineButton(
                            label: 'Try Different Style',
                            onPressed: () => Navigator.pop(context),
                            icon: Icons.palette_outlined,
                            borderColor: const Color(0xFF00D4FF),
                            textColor: const Color(0xFF00D4FF),
                          ).animate(delay: 800.ms).fadeIn(duration: 400.ms),
                          const SizedBox(height: 12),
                          OutlineButton(
                            label: 'Regenerate Designs',
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, AppRoutes.interiorGenerating),
                            icon: Icons.refresh_rounded,
                          ).animate(delay: 900.ms).fadeIn(duration: 400.ms),
                          const SizedBox(height: 12),
                          OutlineButton(
                            label: 'Start Over',
                            onPressed: () {
                              context
                                  .read<NavigationProvider>()
                                  .resetInteriorFlow();
                              Navigator.pushReplacementNamed(
                                  context, AppRoutes.interiorHome);
                            },
                            icon: Icons.home_rounded,
                          ).animate(delay: 1000.ms).fadeIn(duration: 400.ms),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String roomType, String style) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00D4FF).withOpacity(0.4),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white.withOpacity(0.8), blurRadius: 6)
                      ],
                    ),
                  ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                      begin: const Offset(0.5, 0.5),
                      end: const Offset(1.5, 1.5),
                      duration: 800.ms),
                  const SizedBox(width: 6),
                  Text('${_results.length} Designs Ready',
                      style: AppTextStyles.labelSmall
                          .copyWith(color: Colors.white)),
                ]),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const AiBadge(label: 'INTERIOR AI RESULTS'),
          const SizedBox(height: 10),
          GlowText(
            '$roomType\nDesigns Ready! 🎨',
            style: AppTextStyles.displayMedium,
            gradient: const LinearGradient(
              colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
            ),
          ),
          const SizedBox(height: 8),
          Text('AI ne teri room ko 3 different styles mein redesign kiya!',
              style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

// ─── Original Photo Card ──────────────────────────────────────────────────────
class _OriginalPhotoCard extends StatelessWidget {
  const _OriginalPhotoCard({required this.imagePath});
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      glowColor: AppColors.accent,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(children: [
              const Icon(Icons.photo_camera_outlined,
                  color: AppColors.accent, size: 18),
              const SizedBox(width: 8),
              Text('Your Original Room',
                  style: AppTextStyles.titleLarge.copyWith(fontSize: 14)),
            ]),
          ),
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(AppRadius.lg),
              bottomRight: Radius.circular(AppRadius.lg),
            ),
            child: imagePath.isNotEmpty
                ? Image.file(File(imagePath),
                    height: 160, width: double.infinity, fit: BoxFit.cover)
                : Container(
                    height: 160,
                    color: AppColors.surfaceLight,
                    child: const Center(
                      child: Icon(Icons.image_rounded,
                          color: AppColors.textMuted, size: 40),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// ─── Interior Result Card ─────────────────────────────────────────────────────
class _InteriorResultCard extends StatelessWidget {
  const _InteriorResultCard({
    required this.result,
    required this.rank,
    required this.index,
    required this.roomType,
  });
  final _IResult result;
  final int rank;
  final int index;
  final String roomType;

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(colors: result.gradient);
    final accent = Color(result.accentHex);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.cardBorder),
        color: AppColors.surfaceLight,
        boxShadow: AppShadows.cardShadow,
      ),
      child: Column(
        children: [
          // AI Design Preview
          Stack(
            children: [
              Container(
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.xl),
                    topRight: Radius.circular(AppRadius.xl),
                  ),
                  gradient: LinearGradient(
                    colors: [
                      Color(result.accentHex).withOpacity(0.2),
                      AppColors.surface
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Stack(
                  children: [
                    // Grid lines (blueprint style)
                    CustomPaint(
                      painter: _BlueprintGrid(color: accent),
                      size: Size.infinite,
                    ),
                    // Room illustration
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (b) => gradient.createShader(
                                Rect.fromLTWH(0, 0, b.width, b.height)),
                            child: const Icon(Icons.weekend_rounded,
                                size: 72, color: Colors.white),
                          )
                              .animate(onPlay: (c) => c.repeat(reverse: true))
                              .scale(
                                  begin: const Offset(0.97, 0.97),
                                  end: const Offset(1.03, 1.03),
                                  duration: 2500.ms,
                                  curve: Curves.easeInOut),
                          const SizedBox(height: 8),
                          Text('AI Interior Design Preview',
                              style: AppTextStyles.labelSmall
                                  .copyWith(color: accent.withOpacity(0.7))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Rank
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: gradient,
                      boxShadow: [
                        BoxShadow(
                            color: accent.withOpacity(0.5), blurRadius: 12)
                      ]),
                  child: Center(
                      child: Text('#$rank',
                          style: AppTextStyles.labelLarge
                              .copyWith(fontSize: 12, color: Colors.white))),
                ),
              ),

              // Match score
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.black.withOpacity(0.5),
                    border: Border.all(color: accent.withOpacity(0.4)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.bolt_rounded, color: accent, size: 12),
                    const SizedBox(width: 3),
                    Text('${result.score}% match',
                        style: AppTextStyles.labelSmall
                            .copyWith(color: accent, fontSize: 10)),
                  ]),
                ),
              ),
            ],
          ),

          // Info
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Expanded(
                      child: Text(result.title,
                          style: AppTextStyles.headlineMedium)),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: accent.withOpacity(0.4)),
                      color: accent.withOpacity(0.08),
                    ),
                    child: Text(roomType,
                        style:
                            AppTextStyles.labelSmall.copyWith(color: accent)),
                  ),
                ]),
                const SizedBox(height: 8),
                Text(result.desc,
                    style: AppTextStyles.bodyMedium
                        .copyWith(height: 1.6, fontSize: 13)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: result.features
                      .map((f) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              border:
                                  Border.all(color: accent.withOpacity(0.3)),
                              color: accent.withOpacity(0.06),
                            ),
                            child: Text(f,
                                style: AppTextStyles.labelSmall
                                    .copyWith(color: accent, fontSize: 10)),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 16),
                const Divider(color: AppColors.divider, thickness: 1),
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(
                    child: PrimaryButton(
                      label: 'View Design',
                      height: 44,
                      gradient: gradient,
                      shadows: [
                        BoxShadow(
                            color: accent.withOpacity(0.4),
                            blurRadius: 16,
                            spreadRadius: -4,
                            offset: const Offset(0, 4))
                      ],
                      onPressed: () => Navigator.pushNamed(
                          context, AppRoutes.interiorDetail,
                          arguments: index),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _iconBtn(icon: Icons.bookmark_border_rounded, color: accent),
                  const SizedBox(width: 8),
                  _iconBtn(
                      icon: Icons.share_outlined, color: AppColors.textMuted),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn({required IconData icon, required Color color}) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
        color: AppColors.surface,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}

class _BlueprintGrid extends CustomPainter {
  const _BlueprintGrid({required this.color});
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color.withOpacity(0.06)
      ..strokeWidth = 0.5;
    const step = 28.0;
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

class _IResult {
  const _IResult(
      {required this.title,
      required this.score,
      required this.gradient,
      required this.accentHex,
      required this.desc,
      required this.features});
  final String title;
  final int score;
  final List<Color> gradient;
  final int accentHex;
  final String desc;
  final List<String> features;
}
