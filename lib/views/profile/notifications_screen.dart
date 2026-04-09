import 'package:arch_ai_app/routes/navigation_provider.dart';
import 'package:arch_ai_app/utils/constants.dart';
import 'package:arch_ai_app/widgets/common_widgets.dart';
import 'package:arch_ai_app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
        title: 'Notifications',
        subtitle: 'Manage your alert preferences',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Master toggle hero card ────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: _MasterToggleCard(
                  isEnabled: prov.notifPush,
                  onToggle: () =>
                      context.read<NavigationProvider>().toggleNotif('push'),
                ),
              ),
            ),

            // ── Section: Push Notifications ────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(
                  title: 'Push Notifications',
                  subtitle: 'Alerts delivered to your device',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(children: [
                    _NotifRow(
                      icon: Icons.auto_awesome_rounded,
                      iconColor: AppColors.primary,
                      title: 'Design Ready',
                      subtitle: 'When your AI design finishes generating',
                      value: prov.notifDesignReady,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .toggleNotif('designReady'),
                    ),
                    _divider(),
                    _NotifRow(
                      icon: Icons.campaign_outlined,
                      iconColor: AppColors.accent,
                      title: 'Promotions & Offers',
                      subtitle: 'Deals, discounts and special offers',
                      value: prov.notifPromo,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .toggleNotif('promo'),
                    ),
                    _divider(),
                    _NotifRow(
                      icon: Icons.new_releases_outlined,
                      iconColor: AppColors.neonPurple,
                      title: 'New Features',
                      subtitle: 'When we release new AI capabilities',
                      value: prov.notifNewFeatures,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .toggleNotif('newFeatures'),
                    ),
                  ]),
                ),
              ),
            ),

            // ── Section: Email Notifications ────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(
                  title: 'Email Notifications',
                  subtitle: 'Messages sent to your inbox',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(children: [
                    _NotifRow(
                      icon: Icons.email_outlined,
                      iconColor: AppColors.neonBlue,
                      title: 'Email Alerts',
                      subtitle: 'Receive important updates by email',
                      value: prov.notifEmail,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .toggleNotif('email'),
                    ),
                  ]),
                ),
              ),
            ),

            // ── Section: Sound & Vibration ─────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(
                  title: 'Sound & Vibration',
                  subtitle: 'Control how alerts feel',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(children: [
                    _NotifRow(
                      icon: Icons.volume_up_outlined,
                      iconColor: AppColors.success,
                      title: 'Sound',
                      subtitle: 'Play sound when notifications arrive',
                      value: prov.notifSound,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .toggleNotif('sound'),
                    ),
                    _divider(),
                    _NotifRow(
                      icon: Icons.vibration_rounded,
                      iconColor: AppColors.accent,
                      title: 'Vibration',
                      subtitle: 'Vibrate on notification',
                      value: prov.notifVibration,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .toggleNotif('vibration'),
                    ),
                  ]),
                ),
              ),
            ),

            // ── Active summary ─────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
                child: GlassCard(
                  glowColor: AppColors.accent,
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: AppColors.accentGradient,
                        ),
                        child: const Icon(Icons.notifications_active_rounded,
                            color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Active Notifications',
                                style: AppTextStyles.titleLarge
                                    .copyWith(fontSize: 14)),
                            Text(
                              _activeSummary(prov),
                              style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.accent, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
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

  String _activeSummary(NavigationProvider p) {
    final count = [
      p.notifPush,
      p.notifEmail,
      p.notifDesignReady,
      p.notifPromo,
      p.notifSound,
      p.notifVibration,
      p.notifNewFeatures,
    ].where((b) => b).length;
    return '$count of 7 notifications enabled';
  }

  Widget _divider() => const Divider(
      color: AppColors.divider,
      thickness: 1,
      height: 1,
      indent: 56,
      endIndent: 16);
}

// ─── Master toggle hero card ──────────────────────────────────────────────────
class _MasterToggleCard extends StatelessWidget {
  const _MasterToggleCard({required this.isEnabled, required this.onToggle});
  final bool isEnabled;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient: LinearGradient(
          colors: isEnabled
              ? [
                  AppColors.primary.withOpacity(0.2),
                  AppColors.accent.withOpacity(0.08)
                ]
              : [AppColors.surface, AppColors.surfaceLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: isEnabled
              ? AppColors.primary.withOpacity(0.5)
              : AppColors.cardBorder,
        ),
        boxShadow: isEnabled ? AppShadows.primaryGlow : null,
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isEnabled ? AppColors.primaryGradient : null,
              color: isEnabled ? null : AppColors.surface,
              border:
                  isEnabled ? null : Border.all(color: AppColors.cardBorder),
            ),
            child: Icon(
              isEnabled
                  ? Icons.notifications_active_rounded
                  : Icons.notifications_off_outlined,
              color: isEnabled ? Colors.white : AppColors.textMuted,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEnabled ? 'Notifications On' : 'Notifications Off',
                  style: AppTextStyles.titleLarge,
                ),
                Text(
                  isEnabled
                      ? 'You\'ll receive all enabled alerts'
                      : 'All notifications are muted',
                  style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          _GlowSwitch(value: isEnabled, onToggle: onToggle),
        ],
      ),
    );
  }
}

// ─── Notification row ─────────────────────────────────────────────────────────
class _NotifRow extends StatelessWidget {
  const _NotifRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onToggle,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool value;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: iconColor.withOpacity(0.12),
              border: Border.all(color: iconColor.withOpacity(0.25)),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: AppTextStyles.bodyLarge
                        .copyWith(color: AppColors.textPrimary, fontSize: 14)),
                Text(subtitle,
                    style: AppTextStyles.bodyMedium.copyWith(fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _GlowSwitch(value: value, onToggle: onToggle),
        ],
      ),
    );
  }
}

// ─── Reusable glow toggle switch ──────────────────────────────────────────────
class _GlowSwitch extends StatelessWidget {
  const _GlowSwitch({required this.value, required this.onToggle});
  final bool value;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 52,
        height: 28,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          gradient: value ? AppColors.primaryGradient : null,
          color: value ? null : AppColors.surface,
          border: Border.all(
            color: value ? Colors.transparent : AppColors.cardBorder,
          ),
          boxShadow: value ? AppShadows.primaryGlow : null,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 220),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
