import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/common_widgets.dart';

class InteriorHomeScreen extends StatelessWidget {
  const InteriorHomeScreen({super.key});

  static const List<_RoomCard> _popularRooms = [
    _RoomCard(
        type: 'TV Lounge',
        icon: Icons.weekend_rounded,
        color: Color(0xFF6C3AFF)),
    _RoomCard(
        type: 'Bedroom', icon: Icons.bed_rounded, color: Color(0xFF00D4FF)),
    _RoomCard(
        type: 'Kitchen', icon: Icons.kitchen_rounded, color: Color(0xFF00E5A0)),
    _RoomCard(
        type: 'Bathroom',
        icon: Icons.bathtub_rounded,
        color: Color(0xFFBB00FF)),
    _RoomCard(
        type: 'Office', icon: Icons.computer_rounded, color: Color(0xFFFF6B00)),
    _RoomCard(
        type: 'Living Room',
        icon: Icons.chair_rounded,
        color: Color(0xFFFFD700)),
  ];

  static const List<_StylePreview> _styles = [
    _StylePreview(
        name: 'Modern',
        color: Color(0xFF6C3AFF),
        icon: Icons.straighten_rounded),
    _StylePreview(
        name: 'Luxury', color: Color(0xFFB8860B), icon: Icons.diamond_outlined),
    _StylePreview(
        name: 'Minimal',
        color: Color(0xFF00D4FF),
        icon: Icons.crop_square_rounded),
    _StylePreview(
        name: 'Boho', color: Color(0xFF00E5A0), icon: Icons.eco_rounded),
    _StylePreview(
        name: 'Industrial',
        color: Color(0xFF8A9BC5),
        icon: Icons.hardware_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          children: [
            // Animated glow
            Positioned(
              top: -60,
              right: -80,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF00D4FF).withOpacity(0.12),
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
                  // ── Header ─────────────────────────────────────────
                  SliverToBoxAdapter(child: _buildHeader(context)),

                  // ── Hero CTA ────────────────────────────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                      child: _buildHeroCard(context)
                          .animate(delay: 300.ms)
                          .fadeIn(duration: 600.ms)
                          .slideY(
                              begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    ),
                  ),

                  // ── How it works ────────────────────────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                      child: const SectionHeader(title: 'How It Works')
                          .animate(delay: 400.ms)
                          .fadeIn(duration: 400.ms),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: _buildHowItWorks()
                          .animate(delay: 500.ms)
                          .fadeIn(duration: 500.ms)
                          .slideY(
                              begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    ),
                  ),

                  // ── Popular Rooms ───────────────────────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                      child: const SectionHeader(
                        title: 'Popular Rooms',
                        subtitle: 'Tap to start designing',
                      ).animate(delay: 600.ms).fadeIn(duration: 400.ms),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.95,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (ctx, i) => _RoomTypeCard(room: _popularRooms[i])
                            .animate(
                                delay: Duration(milliseconds: 650 + i * 80))
                            .fadeIn(duration: 400.ms)
                            .scale(
                                begin: const Offset(0.8, 0.8),
                                curve: Curves.easeOutBack),
                        childCount: _popularRooms.length,
                      ),
                    ),
                  ),

                  // ── Style Preview ───────────────────────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                      child: const SectionHeader(
                        title: 'Interior Styles',
                        subtitle: 'Choose your aesthetic',
                      ).animate(delay: 900.ms).fadeIn(duration: 400.ms),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 100,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemCount: _styles.length,
                        itemBuilder: (ctx, i) => _StyleChip(style: _styles[i])
                            .animate(
                                delay: Duration(milliseconds: 950 + i * 80))
                            .fadeIn(duration: 400.ms)
                            .slideX(
                                begin: 0.3, end: 0, curve: Curves.easeOutCubic),
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 40)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Row(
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
          ).animate().fadeIn(duration: 400.ms),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AiBadge(label: 'AI INTERIOR DESIGN')
                    .animate(delay: 100.ms)
                    .fadeIn(duration: 400.ms),
                const SizedBox(height: 6),
                GlowText(
                  'Interior\nDesign AI',
                  style: AppTextStyles.displayMedium,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                  ),
                )
                    .animate(delay: 150.ms)
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
              ],
            ),
          ),
          // Interior icon
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00D4FF).withOpacity(0.4),
                  blurRadius: 16,
                  spreadRadius: -4,
                ),
              ],
            ),
            child: const Icon(Icons.weekend_rounded,
                color: Colors.white, size: 28),
          )
              .animate(delay: 200.ms)
              .fadeIn(duration: 400.ms)
              .scale(begin: const Offset(0.6, 0.6), curve: Curves.elasticOut),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.roomTypeSelect),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          gradient: const LinearGradient(
            colors: [Color(0xFF0D1F35), Color(0xFF0A1020)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: const Color(0xFF00D4FF).withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00D4FF).withOpacity(0.15),
              blurRadius: 24,
              spreadRadius: -4,
            ),
          ],
        ),
        child: Stack(
          children: [
            // Animated glow
            Positioned(
              right: -30,
              top: -30,
              child: Container(
                width: 180,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF00D4FF).withOpacity(0.15),
                      Colors.transparent
                    ],
                  ),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(0.7, 0.7),
                  end: const Offset(1.3, 1.3),
                  duration: 3000.ms,
                  curve: Curves.easeInOut),
            ),
            // Room icons floating
            Positioned(
              right: 20,
              bottom: 16,
              child: const Opacity(
                opacity: 0.12,
                child: Icon(Icons.chair_rounded,
                    size: 100, color: Color(0xFF00D4FF)),
              )
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .rotate(begin: -0.05, end: 0.05, duration: 3000.ms),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                        ),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.auto_awesome_rounded,
                            color: Colors.white, size: 12),
                        const SizedBox(width: 4),
                        Text('AI POWERED',
                            style: AppTextStyles.labelSmall
                                .copyWith(color: Colors.white, fontSize: 9)),
                      ]),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Text(
                    'Transform Your\nRoom with AI',
                    style: AppTextStyles.headlineLarge.copyWith(height: 1.2),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 200,
                    child: PrimaryButton(
                      label: 'Start Designing',
                      height: 44,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                      ),
                      shadows: [
                        BoxShadow(
                          color: const Color(0xFF00D4FF).withOpacity(0.4),
                          blurRadius: 16,
                          spreadRadius: -4,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      onPressed: () => Navigator.pushNamed(
                          context, AppRoutes.roomTypeSelect),
                      icon: Icons.arrow_forward_rounded,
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

  Widget _buildHowItWorks() {
    final steps = [
      {
        'icon': Icons.home_rounded,
        'title': 'Pick Room',
        'sub': 'Select room type'
      },
      {
        'icon': Icons.camera_alt_outlined,
        'title': 'Upload Photo',
        'sub': 'Take or upload'
      },
      {
        'icon': Icons.palette_outlined,
        'title': 'Choose Style',
        'sub': 'Pick aesthetic'
      },
      {
        'icon': Icons.auto_awesome_rounded,
        'title': 'AI Designs',
        'sub': 'Get 3 results'
      },
    ];

    return Row(
      children: List.generate(steps.length, (i) {
        final s = steps[i];
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00D4FF).withOpacity(0.3),
                          blurRadius: 12,
                          spreadRadius: -4,
                        ),
                      ],
                    ),
                    child: Icon(s['icon'] as IconData,
                        color: Colors.white, size: 18),
                  ),
                  const SizedBox(height: 6),
                  Text(s['title'] as String,
                      style: AppTextStyles.labelLarge.copyWith(fontSize: 10),
                      textAlign: TextAlign.center),
                  Text(s['sub'] as String,
                      style: AppTextStyles.labelSmall.copyWith(fontSize: 9),
                      textAlign: TextAlign.center),
                ],
              ),
              if (i < steps.length - 1)
                Expanded(
                  child: Container(
                    height: 1,
                    margin: const EdgeInsets.only(bottom: 28),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF00D4FF).withOpacity(0.5),
                          const Color(0xFF6C3AFF).withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

class _RoomTypeCard extends StatelessWidget {
  const _RoomTypeCard({required this.room});
  final _RoomCard room;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.roomTypeSelect),
      child: GlassCard(
        glowColor: room.color,
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: room.color.withOpacity(0.15),
                border: Border.all(color: room.color.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(color: room.color.withOpacity(0.3), blurRadius: 12),
                ],
              ),
              child: Icon(room.icon, color: room.color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              room.type,
              style: AppTextStyles.labelLarge.copyWith(fontSize: 11),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _StyleChip extends StatelessWidget {
  const _StyleChip({required this.style});
  final _StylePreview style;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.roomTypeSelect),
      child: Container(
        width: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: style.color.withOpacity(0.3)),
          gradient: LinearGradient(
            colors: [style.color.withOpacity(0.12), AppColors.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(color: style.color.withOpacity(0.15), blurRadius: 12),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(style.icon, color: style.color, size: 28),
            const SizedBox(height: 8),
            Text(style.name,
                style: AppTextStyles.labelLarge
                    .copyWith(color: style.color, fontSize: 11),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _RoomCard {
  const _RoomCard(
      {required this.type, required this.icon, required this.color});
  final String type;
  final IconData icon;
  final Color color;
}

class _StylePreview {
  const _StylePreview(
      {required this.name, required this.color, required this.icon});
  final String name;
  final Color color;
  final IconData icon;
}
