import 'package:arch_ai_app/routes/navigation_provider.dart';
import 'package:arch_ai_app/utils/constants.dart';
import 'package:arch_ai_app/widgets/common_widgets.dart';
import 'package:arch_ai_app/widgets/custom_button.dart';
import 'package:arch_ai_app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  static const List<_PlanData> _plans = [
    _PlanData(
      id: 'Free',
      label: 'Free',
      price: 'PKR 0',
      period: 'forever',
      gradient: [Color(0xFF2A2A3E), Color(0xFF1A1A2E)],
      accent: AppColors.textSecondary,
      features: [
        _Feature('3 AI Designs/month', true),
        _Feature('Basic styles only', true),
        _Feature('720p renders', true),
        _Feature('HD renders', false),
        _Feature('3D visualization', false),
        _Feature('PDF floor plans', false),
        _Feature('Priority support', false),
        _Feature('Unlimited designs', false),
      ],
    ),
    _PlanData(
      id: 'Pro',
      label: 'Pro',
      price: 'PKR 2,999',
      period: 'per month',
      gradient: [Color(0xFF6C3AFF), Color(0xFF00D4FF)],
      accent: AppColors.accent,
      badge: 'MOST POPULAR',
      features: [
        _Feature('50 AI Designs/month', true),
        _Feature('All design styles', true),
        _Feature('1080p HD renders', true),
        _Feature('3D visualization', true),
        _Feature('PDF floor plans', true),
        _Feature('Priority support', true),
        _Feature('Unlimited saves', true),
        _Feature('Unlimited designs', false),
      ],
    ),
    _PlanData(
      id: 'Enterprise',
      label: 'Enterprise',
      price: 'PKR 9,999',
      period: 'per month',
      gradient: [Color(0xFFB8860B), Color(0xFFFFD700)],
      accent: Color(0xFFFFD700),
      badge: 'UNLIMITED',
      features: [
        _Feature('Unlimited AI Designs', true),
        _Feature('All design styles', true),
        _Feature('4K Ultra renders', true),
        _Feature('3D + AR visualization', true),
        _Feature('PDF + DWG floor plans', true),
        _Feature('24/7 dedicated support', true),
        _Feature('Team collaboration', true),
        _Feature('Custom AI training', true),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
        title: 'Subscription Plan',
        subtitle: 'Choose the right plan for you',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Header ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  children: [
                    const AiBadge(label: 'ARCHI·AI PLANS'),
                    const SizedBox(height: 14),
                    GlowText(
                      'Unlock Full\nAI Power',
                      style: AppTextStyles.displayMedium,
                      gradient: AppColors.primaryGradient,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Upgrade to generate unlimited stunning designs with advanced AI.',
                      style: AppTextStyles.bodyMedium,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    // Current plan badge
                    GlassCard(
                      glowColor: AppColors.accent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: AppColors.primaryGradient,
                            ),
                            child: const Icon(Icons.workspace_premium_rounded,
                                color: Colors.white, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Current Plan',
                                  style: AppTextStyles.labelSmall),
                              Text(
                                '${prov.currentPlan} · ${prov.aiCredits} AI Credits left',
                                style: AppTextStyles.titleLarge
                                    .copyWith(color: AppColors.accent),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Plan cards ─────────────────────────────────────────────
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final plan = _plans[i];
                  final isCurrent = prov.currentPlan == plan.id;
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                    child: _PlanCard(
                      plan: plan,
                      isCurrent: isCurrent,
                      onSelect: () {
                        context.read<NavigationProvider>().setPlan(plan.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Switched to ${plan.label} plan!'),
                            backgroundColor: AppColors.success,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      },
                    ),
                  );
                },
                childCount: _plans.length,
              ),
            ),

            // ── Compare all features link ───────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
                child: Column(
                  children: [
                    GlassCard(
                      child: Row(
                        children: [
                          const Icon(Icons.security_outlined,
                              color: AppColors.success, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Secure Payment',
                                    style: AppTextStyles.titleLarge
                                        .copyWith(fontSize: 14)),
                                Text(
                                    '256-bit SSL · Cancel anytime · 7-day refund',
                                    style: AppTextStyles.bodyMedium
                                        .copyWith(fontSize: 12)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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

// ─── Plan card ────────────────────────────────────────────────────────────────
class _PlanCard extends StatelessWidget {
  const _PlanCard(
      {required this.plan, required this.isCurrent, required this.onSelect});
  final _PlanData plan;
  final bool isCurrent;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(colors: plan.gradient);
    final accent = plan.accent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: isCurrent ? accent.withOpacity(0.7) : AppColors.cardBorder,
          width: isCurrent ? 1.5 : 1.0,
        ),
        color: AppColors.surfaceLight,
        boxShadow: isCurrent
            ? [
                BoxShadow(
                    color: accent.withOpacity(0.25),
                    blurRadius: 28,
                    spreadRadius: -4)
              ]
            : AppShadows.cardShadow,
      ),
      child: Column(
        children: [
          // ── Header strip ─────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppRadius.xl),
                topRight: Radius.circular(AppRadius.xl),
              ),
              gradient: LinearGradient(
                colors: [
                  plan.gradient[0].withOpacity(0.3),
                  plan.gradient[1].withOpacity(0.1)
                ],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (plan.badge != null)
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            gradient: gradient,
                          ),
                          child: Text(plan.badge!,
                              style: AppTextStyles.labelSmall
                                  .copyWith(color: Colors.white, fontSize: 9)),
                        ),
                      ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (b) => gradient.createShader(
                            Rect.fromLTWH(0, 0, b.width, b.height)),
                        child: Text(plan.label,
                            style: AppTextStyles.headlineLarge
                                .copyWith(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(plan.price,
                        style: AppTextStyles.headlineMedium
                            .copyWith(color: accent)),
                    Text(plan.period, style: AppTextStyles.labelSmall),
                  ],
                ),
              ],
            ),
          ),

          // ── Features ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              children: [
                ...plan.features.map((f) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Icon(
                            f.available
                                ? Icons.check_circle_rounded
                                : Icons.cancel_rounded,
                            color: f.available
                                ? AppColors.success
                                : AppColors.textMuted,
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            f.label,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: f.available
                                  ? AppColors.textPrimary
                                  : AppColors.textMuted,
                              fontSize: 13,
                              decoration: f.available
                                  ? null
                                  : TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 8),
                isCurrent
                    ? Container(
                        width: double.infinity,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: AppRadius.button,
                          border: Border.all(color: accent.withOpacity(0.4)),
                          color: accent.withOpacity(0.08),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  color: accent, size: 16),
                              const SizedBox(width: 8),
                              Text('Current Plan',
                                  style: AppTextStyles.labelLarge
                                      .copyWith(color: accent)),
                            ],
                          ),
                        ),
                      )
                    : PrimaryButton(
                        label: plan.id == 'Free' ? 'Downgrade' : 'Upgrade Now',
                        height: 48,
                        gradient: gradient,
                        shadows: [
                          BoxShadow(
                            color: plan.gradient[0].withOpacity(0.4),
                            blurRadius: 16,
                            spreadRadius: -4,
                            offset: const Offset(0, 4),
                          )
                        ],
                        onPressed: onSelect,
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Data models ──────────────────────────────────────────────────────────────
class _PlanData {
  const _PlanData({
    required this.id,
    required this.label,
    required this.price,
    required this.period,
    required this.gradient,
    required this.accent,
    required this.features,
    this.badge,
  });
  final String id;
  final String label;
  final String price;
  final String period;
  final List<Color> gradient;
  final Color accent;
  final String? badge;
  final List<_Feature> features;
}

class _Feature {
  const _Feature(this.label, this.available);
  final String label;
  final bool available;
}
