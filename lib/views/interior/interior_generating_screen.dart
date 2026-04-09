import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import '../../utils/constants.dart';
import '../../routes/navigation_provider.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/common_widgets.dart';

class InteriorGeneratingScreen extends StatelessWidget {
  const InteriorGeneratingScreen({super.key});

  static const List<String> _steps = [
    'Analyzing your room photo...',
    'Detecting room dimensions...',
    'Applying interior style...',
    'Placing furniture elements...',
    'Adjusting lighting & colors...',
    'Adding decorative accents...',
    'Rendering final designs...',
  ];

  static const List<Map<String, dynamic>> _checklist = [
    {'label': 'Room Analysis', 'icon': Icons.image_search_rounded},
    {'label': 'Space Planning', 'icon': Icons.grid_4x4_rounded},
    {'label': 'Style Application', 'icon': Icons.palette_outlined},
    {'label': 'Furniture Placement', 'icon': Icons.weekend_outlined},
    {'label': 'Final Rendering', 'icon': Icons.auto_awesome_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    // ── Auto: Interior generate karo aur navigate karo ───────────────────────
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!prov.interiorIsGenerating && !prov.interiorHasResults) {
        await context.read<NavigationProvider>().generateInteriorDesign();
        if (context.mounted) {
          Navigator.pushReplacementNamed(context, AppRoutes.interiorResults);
        }
      }
    });

    // ── Error state ───────────────────────────────────────────────────────────
    if (prov.interiorGenerationError != null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: _ErrorBody(
          message: prov.interiorGenerationError!,
          onRetry: () async {
            await context.read<NavigationProvider>().generateInteriorDesign();
            if (context.mounted) {
              Navigator.pushReplacementNamed(
                  context, AppRoutes.interiorResults);
            }
          },
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          children: [
            // Glow orbs
            Positioned(
              top: -100,
              left: -80,
              child: Container(
                width: 350,
                height: 350,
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
                  duration: 3000.ms,
                  curve: Curves.easeInOut),
            ),
            Positioned(
              bottom: -80,
              right: -60,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withOpacity(0.1),
                      Colors.transparent
                    ],
                  ),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(1.2, 1.2),
                  end: const Offset(0.8, 0.8),
                  duration: 3500.ms,
                  curve: Curves.easeInOut),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      const AiBadge(label: 'AI DESIGNING')
                          .animate()
                          .fadeIn(duration: 500.ms)
                          .scale(begin: const Offset(0.7, 0.7)),
                      const SizedBox(height: 20),
                      GlowText(
                        'Creating Your\n${prov.selectedRoomType ?? "Room"} Design',
                        style: AppTextStyles.displayMedium,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                        ),
                        textAlign: TextAlign.center,
                      ).animate(delay: 100.ms).fadeIn(duration: 600.ms).slideY(
                          begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                      const SizedBox(height: 8),
                      Text(
                        'AI aapki room ko ${prov.interiorStyle ?? ""} style mein transform kar raha hai...',
                        style: AppTextStyles.bodyMedium,
                        textAlign: TextAlign.center,
                      ).animate(delay: 200.ms).fadeIn(duration: 400.ms),
                      const SizedBox(height: 48),
                      _InteriorOrbit()
                          .animate(delay: 300.ms)
                          .fadeIn(duration: 600.ms)
                          .scale(
                              begin: const Offset(0.5, 0.5),
                              curve: Curves.easeOutBack),
                      const SizedBox(height: 48),
                      const _AnimatedStepText(steps: _steps)
                          .animate(delay: 500.ms)
                          .fadeIn(duration: 400.ms),
                      const SizedBox(height: 28),
                      _AnimatedProgressBar()
                          .animate(delay: 600.ms)
                          .fadeIn(duration: 400.ms),
                      const Spacer(),
                      const _ChecklistCard(checklist: _checklist)
                          .animate(delay: 700.ms)
                          .fadeIn(duration: 500.ms)
                          .slideY(
                              begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                      const SizedBox(height: 32),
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
}

// ─── Interior Orbit ───────────────────────────────────────────────────────────
class _InteriorOrbit extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                  color: const Color(0xFF00D4FF).withOpacity(0.2), width: 1.5),
            ),
          ).animate(onPlay: (c) => c.repeat()).rotate(duration: 4000.ms),
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                  color: AppColors.primary.withOpacity(0.2), width: 1.0),
            ),
          )
              .animate(onPlay: (c) => c.repeat())
              .rotate(duration: 3000.ms, begin: 1, end: 0),
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
              ),
              boxShadow: [
                BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.6),
                    blurRadius: 30,
                    spreadRadius: -4),
              ],
            ),
            child: const Icon(Icons.weekend_rounded,
                color: Colors.white, size: 44),
          ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
              begin: const Offset(0.92, 0.92),
              end: const Offset(1.08, 1.08),
              duration: 1500.ms,
              curve: Curves.easeInOut),
          Positioned(
            top: 0,
            left: 87,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00D4FF),
                boxShadow: [
                  BoxShadow(
                      color: const Color(0xFF00D4FF).withOpacity(0.8),
                      blurRadius: 8)
                ],
              ),
            ).animate(onPlay: (c) => c.repeat()).rotate(duration: 4000.ms),
          ),
        ],
      ),
    );
  }
}

// ─── Step text ────────────────────────────────────────────────────────────────
class _AnimatedStepText extends StatelessWidget {
  const _AnimatedStepText({required this.steps});
  final List<String> steps;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: Stream.periodic(900.ms, (i) => i % steps.length),
      builder: (ctx, snap) {
        final idx = snap.data ?? 0;
        return AnimatedSwitcher(
          duration: 400.ms,
          transitionBuilder: (child, anim) => FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position:
                  Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
                      .animate(anim),
              child: child,
            ),
          ),
          child: Text(steps[idx],
              key: ValueKey(idx),
              style: AppTextStyles.bodyLarge
                  .copyWith(color: const Color(0xFF00D4FF), letterSpacing: 0.3),
              textAlign: TextAlign.center),
        );
      },
    );
  }
}

// ─── Progress bar ─────────────────────────────────────────────────────────────
class _AnimatedProgressBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('AI Progress', style: AppTextStyles.labelSmall),
        StreamBuilder<int>(
          stream: Stream.periodic(100.ms, (i) => i),
          builder: (ctx, snap) {
            final pct = ((snap.data ?? 0) * 100 / 70).clamp(0.0, 100.0).toInt();
            return Text('$pct%',
                style: AppTextStyles.labelSmall
                    .copyWith(color: const Color(0xFF00D4FF)));
          },
        ),
      ]),
      const SizedBox(height: 8),
      Container(
        height: 6,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.cardBorder),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: const LinearGradient(
                  colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)]),
              boxShadow: [
                BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.5),
                    blurRadius: 8)
              ],
            ),
          ).animate().custom(
                duration: 7000.ms,
                curve: Curves.easeInOut,
                builder: (ctx, value, child) =>
                    FractionallySizedBox(widthFactor: value, child: child),
              ),
        ),
      ),
    ]);
  }
}

// ─── Checklist ────────────────────────────────────────────────────────────────
class _ChecklistCard extends StatelessWidget {
  const _ChecklistCard({required this.checklist});
  final List<Map<String, dynamic>> checklist;
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      glowColor: const Color(0xFF00D4FF),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.checklist_rounded,
              color: Color(0xFF00D4FF), size: 18),
          const SizedBox(width: 8),
          Text('Processing Steps',
              style: AppTextStyles.titleLarge.copyWith(fontSize: 15)),
        ]),
        const SizedBox(height: 14),
        ...checklist.asMap().entries.map((entry) {
          final i = entry.key;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: StreamBuilder<int>(
              stream: Stream.periodic(1000.ms, (t) => t),
              builder: (ctx, snap) {
                final done = (snap.data ?? 0) > i;
                return Row(children: [
                  AnimatedContainer(
                    duration: 400.ms,
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: done
                          ? const LinearGradient(
                              colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)])
                          : null,
                      border:
                          done ? null : Border.all(color: AppColors.cardBorder),
                      color: done ? null : AppColors.surface,
                    ),
                    child: Icon(
                        done
                            ? Icons.check_rounded
                            : entry.value['icon'] as IconData,
                        color: done ? Colors.white : AppColors.textMuted,
                        size: 14),
                  ),
                  const SizedBox(width: 12),
                  Text(entry.value['label'] as String,
                      style: AppTextStyles.bodyMedium.copyWith(
                          color: done
                              ? AppColors.textPrimary
                              : AppColors.textMuted,
                          fontSize: 13)),
                  const Spacer(),
                  if (done)
                    Text('Done',
                        style: AppTextStyles.labelSmall
                            .copyWith(color: const Color(0xFF00D4FF))),
                ]);
              },
            ),
          );
        }),
      ]),
    );
  }
}

// ─── Error Body ───────────────────────────────────────────────────────────────
class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.error.withOpacity(0.1),
                border: Border.all(color: AppColors.error.withOpacity(0.4)),
              ),
              child: const Icon(Icons.error_outline,
                  color: AppColors.error, size: 36),
            ),
            const SizedBox(height: 20),
            Text('Oops!', style: AppTextStyles.headlineLarge),
            const SizedBox(height: 8),
            Text(message,
                style: AppTextStyles.bodyMedium, textAlign: TextAlign.center),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: onRetry,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: AppRadius.button,
                  gradient: const LinearGradient(
                      colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)]),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.refresh_rounded,
                      color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text('Try Again',
                      style: AppTextStyles.labelLarge
                          .copyWith(color: Colors.white)),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
