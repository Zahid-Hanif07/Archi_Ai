import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/navigation_provider.dart';

class InteriorStyleScreen extends StatelessWidget {
  const InteriorStyleScreen({super.key});

  static const List<_IStyleData> _styles = [
    _IStyleData(
        id: 'modern',
        label: 'Modern',
        icon: Icons.straighten_rounded,
        desc:
            'Clean lines, neutral tones, minimalist furniture with bold accents.',
        gradient: [Color(0xFF6C3AFF), Color(0xFF0096FF)],
        accentHex: 0xFF6C3AFF,
        tags: ['Sleek', 'Minimal Clutter', 'Open Space', 'Monochrome']),
    _IStyleData(
        id: 'luxury',
        label: 'Luxury',
        icon: Icons.diamond_outlined,
        desc:
            'Opulent materials, rich colors, ornate details and premium finishes.',
        gradient: [Color(0xFFB8860B), Color(0xFFFFD700)],
        accentHex: 0xFFB8860B,
        tags: ['Gold Accents', 'Velvet', 'Marble', 'Chandeliers']),
    _IStyleData(
        id: 'minimal',
        label: 'Minimal',
        icon: Icons.crop_square_rounded,
        desc:
            'Less is more. Pure whites, hidden storage, no excess decoration.',
        gradient: [Color(0xFF00D4FF), Color(0xFF005F80)],
        accentHex: 0xFF00D4FF,
        tags: ['White & Grey', 'Hidden Storage', 'Natural Light', 'Simple']),
    _IStyleData(
        id: 'boho',
        label: 'Boho',
        icon: Icons.eco_rounded,
        desc:
            'Warm earthy tones, natural textures, plants and artistic patterns.',
        gradient: [Color(0xFF00E5A0), Color(0xFF007A50)],
        accentHex: 0xFF00E5A0,
        tags: ['Plants', 'Rattan', 'Earthy', 'Textured Rugs']),
    _IStyleData(
        id: 'industrial',
        label: 'Industrial',
        icon: Icons.hardware_rounded,
        desc:
            'Raw concrete, exposed brick, metal accents and vintage Edison bulbs.',
        gradient: [Color(0xFF8A9BC5), Color(0xFF404A60)],
        accentHex: 0xFF8A9BC5,
        tags: ['Exposed Brick', 'Metal', 'Concrete', 'Dark Wood']),
    _IStyleData(
        id: 'scandinavian',
        label: 'Scandinavian',
        icon: Icons.cabin_rounded,
        desc:
            'Cozy hygge vibes — light wood, warm whites, soft textures and plants.',
        gradient: [Color(0xFFFF6B00), Color(0xFFFF9A4D)],
        accentHex: 0xFFFF6B00,
        tags: ['Light Wood', 'Cozy', 'Soft Tones', 'Functional']),
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ArchiAppBar(
        title: 'Interior Style',
        subtitle: 'Step 3 of 3 — ${prov.selectedRoomType ?? "Room"}',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // Progress
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: const StepProgressBar(currentStep: 2, totalSteps: 3)
                    .animate()
                    .fadeIn(duration: 400.ms),
              ),
            ),

            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AiBadge(label: 'INTERIOR STYLE')
                        .animate(delay: 100.ms)
                        .fadeIn(duration: 400.ms)
                        .scale(begin: const Offset(0.7, 0.7)),
                    const SizedBox(height: 12),
                    GlowText(
                      'Choose Your\nAesthetic',
                      style: AppTextStyles.displayMedium,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                      ),
                    )
                        .animate(delay: 150.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    const SizedBox(height: 8),
                    Text('AI is teri room ko is style mein redesign karega.',
                            style: AppTextStyles.bodyMedium)
                        .animate(delay: 250.ms)
                        .fadeIn(duration: 400.ms),
                  ],
                ),
              ),
            ),

            // Style cards
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) {
                    final style = _styles[i];
                    final selected = prov.interiorStyle == style.id;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _IStyleCard(
                        style: style,
                        selected: selected,
                        onTap: () => context
                            .read<NavigationProvider>()
                            .setInteriorStyle(style.id),
                      )
                          .animate(delay: Duration(milliseconds: 300 + i * 100))
                          .fadeIn(duration: 450.ms)
                          .slideY(
                              begin: 0.25, end: 0, curve: Curves.easeOutCubic),
                    );
                  },
                  childCount: _styles.length,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 16,
          bottom: MediaQuery.of(context).padding.bottom + 16,
        ),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        child: PrimaryButton(
          label: prov.interiorStyle != null
              ? 'Generate Interior Design'
              : 'Select a Style First',
          onPressed: prov.interiorStyle != null
              ? () => Navigator.pushNamed(context, AppRoutes.interiorGenerating)
              : null,
          gradient: const LinearGradient(
            colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
          ),
          shadows: [
            BoxShadow(
              color: const Color(0xFF6C3AFF).withOpacity(0.5),
              blurRadius: 24,
              spreadRadius: -4,
              offset: const Offset(0, 6),
            ),
          ],
          icon: Icons.auto_awesome_rounded,
        ),
      ),
    );
  }
}

class _IStyleCard extends StatelessWidget {
  const _IStyleCard(
      {required this.style, required this.selected, required this.onTap});
  final _IStyleData style;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(colors: style.gradient);
    final accent = Color(style.accentHex);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 250.ms,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
            color: selected ? accent.withOpacity(0.8) : AppColors.cardBorder,
            width: selected ? 1.5 : 1.0,
          ),
          gradient: selected
              ? LinearGradient(
                  colors: [accent.withOpacity(0.1), AppColors.surface],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight)
              : const LinearGradient(
                  colors: [AppColors.surfaceLight, AppColors.surface]),
          boxShadow: selected
              ? [
                  BoxShadow(
                      color: accent.withOpacity(0.3),
                      blurRadius: 24,
                      spreadRadius: -4)
                ]
              : AppShadows.cardShadow,
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              // Style icon
              AnimatedContainer(
                duration: 250.ms,
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: selected ? gradient : null,
                  color: selected ? null : accent.withOpacity(0.1),
                  border:
                      Border.all(color: accent.withOpacity(selected ? 0 : 0.3)),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                              color: accent.withOpacity(0.5), blurRadius: 16)
                        ]
                      : null,
                ),
                child: Icon(style.icon,
                    color: selected ? Colors.white : accent, size: 26),
              ),

              const SizedBox(width: 16),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text(style.label,
                          style: AppTextStyles.titleLarge.copyWith(
                              color:
                                  selected ? accent : AppColors.textPrimary)),
                      const Spacer(),
                      if (selected)
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: gradient,
                          ),
                          child: const Icon(Icons.check_rounded,
                              color: Colors.white, size: 14),
                        ).animate().scale(
                            begin: const Offset(0, 0),
                            curve: Curves.elasticOut),
                    ]),
                    const SizedBox(height: 4),
                    Text(style.desc,
                        style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 5,
                      children: style.tags
                          .map((t) => Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                      color: accent.withOpacity(0.3)),
                                  color: accent.withOpacity(0.06),
                                ),
                                child: Text(t,
                                    style: AppTextStyles.labelSmall
                                        .copyWith(color: accent, fontSize: 10)),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IStyleData {
  const _IStyleData(
      {required this.id,
      required this.label,
      required this.icon,
      required this.desc,
      required this.gradient,
      required this.accentHex,
      required this.tags});
  final String id;
  final String label;
  final IconData icon;
  final String desc;
  final List<Color> gradient;
  final int accentHex;
  final List<String> tags;
}
