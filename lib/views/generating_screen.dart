import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import '../utils/constants.dart';
import '../routes/navigation_provider.dart';
import '../widgets/glass_card.dart';
import '../widgets/common_widgets.dart';

class GeneratingScreen extends StatelessWidget {
  const GeneratingScreen({super.key});

  static const List<String> _steps = [
    'Analyzing your plot details...',
    'Planning floor layout...',
    'Applying design style...',
    'Optimizing room placement...',
    'Adding architectural details...',
    'Rendering 3D structure...',
    'Finalizing your design...',
  ];

  static const List<Map<String, dynamic>> _checklist = [
    {'label': 'Plot Analysis', 'icon': Icons.crop_free_rounded},
    {'label': 'Space Planning', 'icon': Icons.grid_4x4_rounded},
    {'label': 'Style Application', 'icon': Icons.palette_outlined},
    {'label': '3D Modeling', 'icon': Icons.view_in_ar_rounded},
    {'label': 'Rendering', 'icon': Icons.auto_awesome_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!prov.archIsGenerating && !prov.archHasResults) {
        print('[Screen] Starting architecture generation...');
        await context.read<NavigationProvider>().generateArchitectureDesign();
        final nav = context.read<NavigationProvider>();
        print('[Screen] Done! Has results: ${nav.archHasResults}');
        print('[Screen] Error: ${nav.archGenerationError ?? 'none'}');
        if (context.mounted) {
          Navigator.pushReplacementNamed(context, AppRoutes.results);
        }
      }
    });

    if (prov.archGenerationError != null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Container(
          decoration:
              const BoxDecoration(gradient: AppColors.backgroundGradient),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.error.withOpacity(0.1),
                      border:
                          Border.all(color: AppColors.error.withOpacity(0.4)),
                    ),
                    child: const Icon(Icons.error_outline,
                        color: AppColors.error, size: 36),
                  ),
                  const SizedBox(height: 20),
                  Text('Design Generate Nahi Hui',
                      style: AppTextStyles.headlineMedium),
                  const SizedBox(height: 8),
                  Text(prov.archGenerationError!,
                      style: AppTextStyles.bodyMedium,
                      textAlign: TextAlign.center),
                  const SizedBox(height: 28),
                  GestureDetector(
                    onTap: () async {
                      await context
                          .read<NavigationProvider>()
                          .generateArchitectureDesign();
                      if (context.mounted)
                        Navigator.pushReplacementNamed(
                            context, AppRoutes.results);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 14),
                      decoration: BoxDecoration(
                          borderRadius: AppRadius.button,
                          gradient: AppColors.primaryGradient),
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
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Stack(
          children: [
            Positioned(
              top: -100,
              left: -80,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    AppColors.primary.withOpacity(0.1),
                    Colors.transparent
                  ]),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(0.8, 0.8),
                  end: const Offset(1.2, 1.2),
                  duration: 3000.ms),
            ),
            SafeArea(
              // ✅ FIXED: Column mein Flexible use kiya — Expanded nahi
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  const AiBadge(label: 'AI GENERATING')
                      .animate()
                      .fadeIn(duration: 500.ms)
                      .scale(begin: const Offset(0.7, 0.7)),
                  const SizedBox(height: 20),
                  GlowText(
                    'Creating Your\nDream Home',
                    style: AppTextStyles.displayMedium,
                    gradient: AppColors.primaryGradient,
                    textAlign: TextAlign.center,
                  ).animate(delay: 100.ms).fadeIn(duration: 600.ms),
                  const SizedBox(height: 8),
                  Text('AI aapke inputs se best design bana raha hai...',
                          style: AppTextStyles.bodyMedium,
                          textAlign: TextAlign.center)
                      .animate(delay: 200.ms)
                      .fadeIn(duration: 400.ms),
                  const SizedBox(height: 36),

                  _OrbitWidget()
                      .animate(delay: 300.ms)
                      .fadeIn(duration: 600.ms)
                      .scale(
                          begin: const Offset(0.5, 0.5),
                          curve: Curves.easeOutBack),

                  const SizedBox(height: 32),
                  const _StepText(steps: _steps)
                      .animate(delay: 500.ms)
                      .fadeIn(duration: 400.ms),
                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _ProgressBar()
                        .animate(delay: 600.ms)
                        .fadeIn(duration: 400.ms),
                  ),

                  // ✅ Flexible — stretch karta hai available space mein
                  const Flexible(child: SizedBox()),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
                    child: const _ChecklistCard(checklist: _checklist)
                        .animate(delay: 700.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                  ),
                  SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrbitWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(alignment: Alignment.center, children: [
        Container(
          width: 155,
          height: 155,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                  color: AppColors.primary.withOpacity(0.2), width: 1.5)),
        ).animate(onPlay: (c) => c.repeat()).rotate(duration: 4000.ms),
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accent.withOpacity(0.2))),
        )
            .animate(onPlay: (c) => c.repeat())
            .rotate(duration: 3000.ms, begin: 1, end: 0),
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                  color: AppColors.primary.withOpacity(0.6), blurRadius: 20)
            ],
          ),
          child: const Icon(Icons.architecture, color: Colors.white, size: 38),
        ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
            begin: const Offset(0.92, 0.92),
            end: const Offset(1.08, 1.08),
            duration: 1500.ms),
      ]),
    );
  }
}

class _StepText extends StatelessWidget {
  const _StepText({required this.steps});
  final List<String> steps;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: Stream.periodic(900.ms, (i) => i % steps.length),
      builder: (ctx, snap) => AnimatedSwitcher(
        duration: 400.ms,
        child: Text(steps[snap.data ?? 0],
            key: ValueKey(snap.data ?? 0),
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.accent),
            textAlign: TextAlign.center),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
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
                style:
                    AppTextStyles.labelSmall.copyWith(color: AppColors.accent));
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
                gradient: AppColors.primaryGradient),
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

class _ChecklistCard extends StatelessWidget {
  const _ChecklistCard({required this.checklist});
  final List<Map<String, dynamic>> checklist;
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      glowColor: AppColors.accent,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.checklist_rounded,
              color: AppColors.accent, size: 18),
          const SizedBox(width: 8),
          Text('Processing Steps',
              style: AppTextStyles.titleLarge.copyWith(fontSize: 15)),
        ]),
        const SizedBox(height: 12),
        ...checklist.asMap().entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: StreamBuilder<int>(
                stream: Stream.periodic(1000.ms, (t) => t),
                builder: (ctx, snap) {
                  final done = (snap.data ?? 0) > e.key;
                  return Row(children: [
                    AnimatedContainer(
                      duration: 400.ms,
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: done ? AppColors.primaryGradient : null,
                        border: done
                            ? null
                            : Border.all(color: AppColors.cardBorder),
                        color: done ? null : AppColors.surface,
                      ),
                      child: Icon(
                          done
                              ? Icons.check_rounded
                              : e.value['icon'] as IconData,
                          color: done ? Colors.white : AppColors.textMuted,
                          size: 14),
                    ),
                    const SizedBox(width: 10),
                    Text(e.value['label'] as String,
                        style: AppTextStyles.bodyMedium.copyWith(
                            color: done
                                ? AppColors.textPrimary
                                : AppColors.textMuted,
                            fontSize: 13)),
                    const Spacer(),
                    if (done)
                      Text('Done',
                          style: AppTextStyles.accent.copyWith(fontSize: 12)),
                  ]);
                },
              ),
            )),
      ]),
    );
  }
}
