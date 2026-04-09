import 'package:arch_ai_app/utils/constants.dart';
import 'package:arch_ai_app/widgets/common_widgets.dart';
import 'package:arch_ai_app/widgets/custom_button.dart';
import 'package:arch_ai_app/widgets/glass_card.dart';
import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const List<_FaqItem> _faqs = [
    _FaqItem(
      q: 'How many designs can I generate per month?',
      a: 'Free users get 3 designs/month. Pro users get 50, and Enterprise users have unlimited access. You can upgrade anytime from Subscription Plan.',
    ),
    _FaqItem(
      q: 'How does the AI generate designs?',
      a: 'Our AI analyzes your plot dimensions, requirements, and chosen style, then uses trained architectural models to create custom blueprints and 3D visualizations.',
    ),
    _FaqItem(
      q: 'Can I download my designs?',
      a: 'Yes! Pro and Enterprise users can download designs as high-resolution images and PDF floor plans. Free users can view and save to the app.',
    ),
    _FaqItem(
      q: 'How do I change my subscription plan?',
      a: 'Go to Profile → Subscription Plan, choose a plan, and tap Upgrade Now. Your new plan activates immediately and billing starts on the next cycle.',
    ),
    _FaqItem(
      q: 'Is my data and design information private?',
      a: 'Absolutely. Your designs and personal data are encrypted and never shared with third parties. You can manage data settings in Privacy & Security.',
    ),
    _FaqItem(
      q: 'Can I edit an AI-generated design?',
      a: 'Currently you can regenerate with adjusted parameters. Full manual editing tools are coming in our next major update — stay tuned!',
    ),
    _FaqItem(
      q: 'What if I\'m not satisfied with a generated design?',
      a: 'Simply tap "Regenerate" on any design result screen. Each generation uses a different creative seed, so results will vary.',
    ),
  ];

  static const List<_ContactOption> _contacts = [
    _ContactOption(
      icon: Icons.chat_bubble_outline_rounded,
      color: AppColors.primary,
      title: 'Live Chat',
      sub: 'Talk to our team now',
      badge: 'Online',
    ),
    _ContactOption(
      icon: Icons.email_outlined,
      color: AppColors.accent,
      title: 'Email Support',
      sub: 'support@archiai.com',
      badge: '< 24h',
    ),
    _ContactOption(
      icon: Icons.phone_outlined,
      color: AppColors.success,
      title: 'Call Us',
      sub: '+92 21 000 0000',
      badge: 'Mon–Fri',
    ),
    _ContactOption(
      icon: Icons.forum_outlined,
      color: AppColors.neonPurple,
      title: 'Community',
      sub: 'Join our user community',
      badge: '2.4k users',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
        title: 'Help & Support',
        subtitle: 'We\'re here to help you',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Hero search card ───────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: GlassCard(
                  glowColor: AppColors.accent,
                  child: Column(
                    children: [
                      const AiBadge(label: 'AI SUPPORT'),
                      const SizedBox(height: 12),
                      GlowText(
                        'How can we help?',
                        style: AppTextStyles.headlineLarge,
                        gradient: AppColors.primaryGradient,
                      ),
                      const SizedBox(height: 14),
                      Container(
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: AppRadius.input,
                          border: Border.all(color: AppColors.cardBorder),
                          color: AppColors.surface,
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 14),
                            const Icon(Icons.search_rounded,
                                color: AppColors.textMuted, size: 20),
                            const SizedBox(width: 10),
                            Text('Search help articles...',
                                style: AppTextStyles.bodyMedium
                                    .copyWith(color: AppColors.textMuted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Contact options ────────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(title: 'Contact Us'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.5,
                  children:
                      _contacts.map((c) => _ContactCard(item: c)).toList(),
                ),
              ),
            ),

            // ── FAQ section ────────────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(
                  title: 'Frequently Asked Questions',
                  subtitle: 'Tap a question to expand',
                ),
              ),
            ),

            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
                  child: _FaqCard(item: _faqs[i]),
                ),
                childCount: _faqs.length,
              ),
            ),

            // ── Report bug ─────────────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: SectionHeader(title: 'Report an Issue'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const Icon(Icons.bug_report_outlined,
                            color: AppColors.error, size: 20),
                        const SizedBox(width: 8),
                        Text('Found a bug?',
                            style: AppTextStyles.titleLarge
                                .copyWith(fontSize: 15)),
                      ]),
                      const SizedBox(height: 8),
                      Text(
                        'Help us improve by reporting any issues you encounter.',
                        style: AppTextStyles.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      OutlineButton(
                        label: 'Report a Bug',
                        icon: Icons.bug_report_outlined,
                        onPressed: () {},
                        borderColor: AppColors.error,
                        textColor: AppColors.error,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── App version ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
                child: Center(
                  child: Column(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.primaryGradient,
                        ),
                        child: const Icon(Icons.architecture,
                            color: Colors.white, size: 26),
                      ),
                      const SizedBox(height: 8),
                      GlowText(
                        'ARCHI·AI',
                        style:
                            AppTextStyles.titleLarge.copyWith(letterSpacing: 3),
                        gradient: AppColors.primaryGradient,
                      ),
                      const SizedBox(height: 4),
                      Text('Version 1.0.0 · Build 2026.03',
                          style: AppTextStyles.labelSmall),
                      const SizedBox(height: 4),
                      Text('© 2026 Archi·AI Technologies',
                          style:
                              AppTextStyles.labelSmall.copyWith(fontSize: 10)),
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

// ─── Contact card ──────────────────────────────────────────────────────────────
class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.item});
  final _ContactOption item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: GlassCard(
        glowColor: item.color,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: item.color.withOpacity(0.15),
                    border: Border.all(color: item.color.withOpacity(0.3)),
                  ),
                  child: Icon(item.icon, color: item.color, size: 18),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: item.color.withOpacity(0.12),
                    border: Border.all(color: item.color.withOpacity(0.3)),
                  ),
                  child: Text(item.badge,
                      style: AppTextStyles.labelSmall
                          .copyWith(color: item.color, fontSize: 9)),
                ),
              ],
            ),
            const Spacer(),
            Text(item.title,
                style: AppTextStyles.titleLarge.copyWith(fontSize: 13)),
            const SizedBox(height: 2),
            Text(item.sub,
                style: AppTextStyles.bodyMedium.copyWith(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

// ─── FAQ expandable card ──────────────────────────────────────────────────────
class _FaqCard extends StatelessWidget {
  const _FaqCard({required this.item});
  final _FaqItem item;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
        splashColor: AppColors.primary.withOpacity(0.05),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppRadius.card,
          border: Border.all(color: AppColors.cardBorder),
          color: AppColors.surfaceLight,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          iconColor: AppColors.accent,
          collapsedIconColor: AppColors.textMuted,
          title: Text(
            item.q,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          children: [
            Text(
              item.a,
              style:
                  AppTextStyles.bodyMedium.copyWith(height: 1.7, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Data models ──────────────────────────────────────────────────────────────
class _FaqItem {
  const _FaqItem({required this.q, required this.a});
  final String q;
  final String a;
}

class _ContactOption {
  const _ContactOption({
    required this.icon,
    required this.color,
    required this.title,
    required this.sub,
    required this.badge,
  });
  final IconData icon;
  final Color color;
  final String title;
  final String sub;
  final String badge;
}
