import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/navigation_provider.dart';

class InteriorDetailScreen extends StatelessWidget {
  const InteriorDetailScreen({super.key, required this.designIndex});
  final int designIndex;

  static const List<_IDetailData> _designs = [
    _IDetailData(
      title: 'Design Alpha',
      score: 97,
      gradient: [Color(0xFF6C3AFF), Color(0xFF2D1B8E)],
      accentHex: 0xFF6C3AFF,
      description:
          'Design Alpha transforms your room with bold geometric patterns, statement lighting and carefully curated furniture pieces. The color palette balances deep jewel tones with crisp neutrals for a dramatic yet livable space.',
      specs: [
        {'label': 'Primary Color', 'value': 'Deep Indigo'},
        {'label': 'Accent', 'value': 'Electric Blue'},
        {'label': 'Furniture', 'value': 'Contemporary'},
        {'label': 'Lighting', 'value': 'Ambient LED'},
        {'label': 'Flooring', 'value': 'Polished Wood'},
        {'label': 'Est. Budget', 'value': 'PKR 8-12 Lac'},
      ],
      items: [
        'L-Shaped Sofa',
        'Feature Wall',
        'Smart TV Unit',
        'Pendant Lights',
        'Abstract Art',
        'Coffee Table',
        'Area Rug'
      ],
    ),
    _IDetailData(
      title: 'Design Beta',
      score: 94,
      gradient: [Color(0xFF00D4FF), Color(0xFF005F80)],
      accentHex: 0xFF00D4FF,
      description:
          'Design Beta brings a serene coastal feel with soft blues, natural materials and layered textures. Perfect for those who want a calming, resort-like atmosphere in their everyday living space.',
      specs: [
        {'label': 'Primary Color', 'value': 'Soft Teal'},
        {'label': 'Accent', 'value': 'Sandy Beige'},
        {'label': 'Furniture', 'value': 'Natural Wood'},
        {'label': 'Lighting', 'value': 'Warm Diffused'},
        {'label': 'Flooring', 'value': 'Light Oak'},
        {'label': 'Est. Budget', 'value': 'PKR 6-9 Lac'},
      ],
      items: [
        '3-Seater Sofa',
        'Rattan Chair',
        'Jute Rug',
        'Plants',
        'Linen Curtains',
        'Wood Shelf',
        'Ceramic Vases'
      ],
    ),
    _IDetailData(
      title: 'Design Gamma',
      score: 89,
      gradient: [Color(0xFFBB00FF), Color(0xFF500080)],
      accentHex: 0xFFBB00FF,
      description:
          'Design Gamma is for the bold and adventurous — deep jewel tones, dramatic lighting and luxurious velvet textures create an atmosphere of opulence and mystery that makes a powerful statement.',
      specs: [
        {'label': 'Primary Color', 'value': 'Royal Purple'},
        {'label': 'Accent', 'value': 'Gold'},
        {'label': 'Furniture', 'value': 'Luxury Velvet'},
        {'label': 'Lighting', 'value': 'Dramatic Spots'},
        {'label': 'Flooring', 'value': 'Dark Marble'},
        {'label': 'Est. Budget', 'value': 'PKR 12-18 Lac'},
      ],
      items: [
        'Velvet Chesterfield',
        'Gold Side Tables',
        'Statement Mirror',
        'Chandelier',
        'Plush Rug',
        'Artwork',
        'Bar Cart'
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final design = _designs[designIndex.clamp(0, _designs.length - 1)];
    final gradient = LinearGradient(colors: design.gradient);
    final accent = Color(design.accentHex);
    final prov = context.watch<NavigationProvider>();
    final imagePath = prov.uploadedImagePath ?? '';
    final isSaved = ValueNotifier<bool>(false);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Hero sliver app bar ──────────────────────────────────────
            SliverAppBar(
              backgroundColor: Colors.transparent,
              expandedHeight: 320,
              pinned: true,
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.all(8),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.5),
                      border: Border.all(color: Colors.white.withOpacity(0.15)),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 18),
                  ),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: ValueListenableBuilder<bool>(
                    valueListenable: isSaved,
                    builder: (_, saved, __) => GestureDetector(
                      onTap: () => isSaved.value = !saved,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black.withOpacity(0.5),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.15)),
                        ),
                        child: Icon(
                          saved
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: saved ? accent : Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 12, 8),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.5),
                      border: Border.all(color: Colors.white.withOpacity(0.15)),
                    ),
                    child: const Icon(Icons.share_outlined,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    // Gradient BG
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(design.accentHex).withOpacity(0.3),
                            AppColors.surface
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    // Blueprint grid
                    CustomPaint(
                      painter: _DetailBlueprint(color: accent),
                      size: Size.infinite,
                    ),
                    // Before/After toggle area
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Original photo (small)
                          if (imagePath.isNotEmpty)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _BeforeAfterCard(
                                  label: 'BEFORE',
                                  color: AppColors.textMuted,
                                  child: imagePath.isNotEmpty
                                      ? Image.file(File(imagePath),
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity)
                                      : const Icon(Icons.image_outlined,
                                          color: AppColors.textMuted, size: 30),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: gradient),
                                  child: const Icon(Icons.arrow_forward_rounded,
                                      color: Colors.white, size: 16),
                                )
                                    .animate(
                                        onPlay: (c) => c.repeat(reverse: true))
                                    .scale(
                                        begin: const Offset(0.9, 0.9),
                                        end: const Offset(1.1, 1.1),
                                        duration: 1500.ms),
                                const SizedBox(width: 12),
                                _BeforeAfterCard(
                                  label: 'AFTER',
                                  color: accent,
                                  child: ShaderMask(
                                    blendMode: BlendMode.srcIn,
                                    shaderCallback: (b) =>
                                        gradient.createShader(Rect.fromLTWH(
                                            0, 0, b.width, b.height)),
                                    child: const Icon(Icons.weekend_rounded,
                                        size: 50, color: Colors.white),
                                  ),
                                ),
                              ],
                            )
                          else
                            ShaderMask(
                              blendMode: BlendMode.srcIn,
                              shaderCallback: (b) => gradient.createShader(
                                  Rect.fromLTWH(0, 0, b.width, b.height)),
                              child: const Icon(Icons.weekend_rounded,
                                  size: 100, color: Colors.white),
                            )
                                .animate(onPlay: (c) => c.repeat(reverse: true))
                                .scale(
                                    begin: const Offset(0.97, 0.97),
                                    end: const Offset(1.03, 1.03),
                                    duration: 2000.ms),
                          const SizedBox(height: 12),
                          // Score badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              gradient: gradient,
                              boxShadow: [
                                BoxShadow(
                                    color: accent.withOpacity(0.5),
                                    blurRadius: 16)
                              ],
                            ),
                            child:
                                Row(mainAxisSize: MainAxisSize.min, children: [
                              const Icon(Icons.bolt_rounded,
                                  color: Colors.white, size: 14),
                              const SizedBox(width: 4),
                              Text('${design.score}% AI Match',
                                  style: AppTextStyles.labelSmall
                                      .copyWith(color: Colors.white)),
                            ]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Title & Description ─────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GlowText(
                      design.title,
                      style: AppTextStyles.displayMedium,
                      gradient: gradient,
                    ).animate(delay: 100.ms).fadeIn(duration: 400.ms),
                    const SizedBox(height: 6),
                    Text('${prov.selectedRoomType ?? "Room"} · ${design.specs[4]['value']} Flooring',
                            style: AppTextStyles.bodyMedium)
                        .animate(delay: 150.ms)
                        .fadeIn(duration: 400.ms),
                    const SizedBox(height: 16),
                    Text(design.description,
                            style:
                                AppTextStyles.bodyLarge.copyWith(height: 1.8))
                        .animate(delay: 200.ms)
                        .fadeIn(duration: 400.ms),
                  ],
                ),
              ),
            ),

            // ── Specs grid ──────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Design Specifications')
                        .animate(delay: 300.ms)
                        .fadeIn(duration: 400.ms),
                    const SizedBox(height: 14),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 2.2,
                      children: design.specs.asMap().entries.map((e) {
                        final s = e.value;
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: AppRadius.card,
                            border: Border.all(color: AppColors.cardBorder),
                            color: AppColors.surfaceLight,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(s['label']!,
                                  style: AppTextStyles.labelSmall),
                              const SizedBox(height: 4),
                              Text(s['value']!,
                                  style: AppTextStyles.titleLarge
                                      .copyWith(color: accent, fontSize: 13)),
                            ],
                          ),
                        )
                            .animate(
                                delay: Duration(milliseconds: 350 + e.key * 60))
                            .fadeIn(duration: 350.ms)
                            .scale(
                                begin: const Offset(0.9, 0.9),
                                curve: Curves.easeOutBack);
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ── Included items ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Included Items')
                        .animate(delay: 500.ms)
                        .fadeIn(duration: 400.ms),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: design.items.asMap().entries.map((e) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: accent.withOpacity(0.3)),
                            color: accent.withOpacity(0.06),
                          ),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            Icon(Icons.check_circle_rounded,
                                size: 14, color: accent),
                            const SizedBox(width: 6),
                            Text(e.value,
                                style: AppTextStyles.labelLarge
                                    .copyWith(color: accent, fontSize: 12)),
                          ]),
                        )
                            .animate(
                                delay: Duration(milliseconds: 550 + e.key * 60))
                            .fadeIn(duration: 350.ms)
                            .scale(
                                begin: const Offset(0.8, 0.8),
                                curve: Curves.easeOutBack);
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ── Action buttons ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 60),
                child: Column(
                  children: [
                    PrimaryButton(
                      label: 'Download Design',
                      gradient: gradient,
                      icon: Icons.download_rounded,
                      shadows: [
                        BoxShadow(
                            color: accent.withOpacity(0.5),
                            blurRadius: 24,
                            spreadRadius: -4,
                            offset: const Offset(0, 8))
                      ],
                      onPressed: () {},
                    )
                        .animate(delay: 700.ms)
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(
                        child: ValueListenableBuilder<bool>(
                          valueListenable: isSaved,
                          builder: (_, saved, __) => OutlineButton(
                            label: saved ? 'Saved ✓' : 'Save Design',
                            icon: saved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_add_outlined,
                            onPressed: () => isSaved.value = true,
                            borderColor:
                                saved ? AppColors.success : AppColors.primary,
                            textColor: saved
                                ? AppColors.success
                                : AppColors.primaryLight,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlineButton(
                          label: 'Regenerate',
                          icon: Icons.refresh_rounded,
                          borderColor: accent,
                          textColor: accent,
                          onPressed: () => Navigator.pushReplacementNamed(
                              context, AppRoutes.interiorGenerating),
                        ),
                      ),
                    ]).animate(delay: 800.ms).fadeIn(duration: 400.ms),
                    const SizedBox(height: 12),
                    OutlineButton(
                      label: 'Try Different Style',
                      icon: Icons.palette_outlined,
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.interiorStyle),
                    ).animate(delay: 900.ms).fadeIn(duration: 400.ms),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Before After Card ────────────────────────────────────────────────────────
class _BeforeAfterCard extends StatelessWidget {
  const _BeforeAfterCard(
      {required this.label, required this.color, required this.child});
  final String label;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: color.withOpacity(0.5), width: 1.5),
            color: AppColors.surface.withOpacity(0.7),
            boxShadow: [
              BoxShadow(color: color.withOpacity(0.2), blurRadius: 16)
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: child,
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: AppTextStyles.labelSmall
                .copyWith(color: color, letterSpacing: 1.5)),
      ],
    );
  }
}

class _DetailBlueprint extends CustomPainter {
  const _DetailBlueprint({required this.color});
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color.withOpacity(0.05)
      ..strokeWidth = 0.5;
    const step = 25.0;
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

class _IDetailData {
  const _IDetailData(
      {required this.title,
      required this.score,
      required this.gradient,
      required this.accentHex,
      required this.description,
      required this.specs,
      required this.items});
  final String title;
  final int score;
  final List<Color> gradient;
  final int accentHex;
  final String description;
  final List<Map<String, String>> specs;
  final List<String> items;
}
