import 'package:arch_ai_app/routes/navigation_provider.dart';
import 'package:arch_ai_app/utils/constants.dart';
import 'package:arch_ai_app/widgets/common_widgets.dart';
import 'package:arch_ai_app/widgets/custom_button.dart';
import 'package:arch_ai_app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
        title: 'Privacy & Security',
        subtitle: 'Protect your account',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Security score card ────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: _SecurityScoreCard(prov: prov),
              ),
            ),

            // ── Account Security ───────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(
                  title: 'Account Security',
                  subtitle: 'Keep your account safe',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(children: [
                    _PrivacyToggleRow(
                      icon: Icons.fingerprint_rounded,
                      color: AppColors.primary,
                      title: 'Biometric Login',
                      subtitle: 'Use fingerprint or face to sign in',
                      value: prov.privBiometric,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .togglePrivacy('biometric'),
                    ),
                    _div(),
                    _PrivacyToggleRow(
                      icon: Icons.verified_user_outlined,
                      color: AppColors.accent,
                      title: 'Two-Factor Auth (2FA)',
                      subtitle: 'Extra OTP step when signing in',
                      value: prov.privTwoFactor,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .togglePrivacy('twoFactor'),
                    ),
                    _div(),
                    _PrivacyToggleRow(
                      icon: Icons.history_rounded,
                      color: AppColors.neonBlue,
                      title: 'Activity Log',
                      subtitle: 'Keep a record of your account activity',
                      value: prov.privActivityLog,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .togglePrivacy('activityLog'),
                    ),
                  ]),
                ),
              ),
            ),

            // ── Privacy Settings ───────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(
                  title: 'Privacy Settings',
                  subtitle: 'Control how your data is used',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(children: [
                    _PrivacyToggleRow(
                      icon: Icons.data_usage_rounded,
                      color: AppColors.neonPurple,
                      title: 'Data Sharing',
                      subtitle: 'Share anonymous usage data to improve AI',
                      value: prov.privDataSharing,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .togglePrivacy('dataSharing'),
                    ),
                    _div(),
                    _PrivacyToggleRow(
                      icon: Icons.circle_outlined,
                      color: AppColors.success,
                      title: 'Show Online Status',
                      subtitle: 'Let others see when you\'re active',
                      value: prov.privShowOnline,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .togglePrivacy('showOnline'),
                    ),
                    _div(),
                    _PrivacyToggleRow(
                      icon: Icons.analytics_outlined,
                      color: AppColors.accent,
                      title: 'Analytics',
                      subtitle: 'Help us improve with usage analytics',
                      value: prov.privAnalytics,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .togglePrivacy('analytics'),
                    ),
                  ]),
                ),
              ),
            ),

            // ── Danger zone actions ────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: SectionHeader(title: 'Account Actions'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(children: [
                    _ActionRow(
                      icon: Icons.lock_reset_rounded,
                      color: AppColors.accent,
                      title: 'Change Password',
                      onTap: () =>
                          Navigator.pushNamed(context, AppRoutes.resetPassword),
                    ),
                    _div(),
                    _ActionRow(
                      icon: Icons.devices_outlined,
                      color: AppColors.primary,
                      title: 'Manage Active Sessions',
                      onTap: () {},
                    ),
                    _div(),
                    _ActionRow(
                      icon: Icons.download_outlined,
                      color: AppColors.neonBlue,
                      title: 'Download My Data',
                      onTap: () {},
                    ),
                    _div(),
                    _ActionRow(
                      icon: Icons.delete_outline_rounded,
                      color: AppColors.error,
                      title: 'Delete Account',
                      isDestructive: true,
                      onTap: () => _showDeleteConfirm(context),
                    ),
                  ]),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  Widget _div() => const Divider(
      color: AppColors.divider,
      thickness: 1,
      height: 1,
      indent: 56,
      endIndent: 16);

  void _showDeleteConfirm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: AppColors.error.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.error.withOpacity(0.12),
                border: Border.all(color: AppColors.error.withOpacity(0.4)),
              ),
              child: const Icon(Icons.warning_rounded,
                  color: AppColors.error, size: 30),
            ),
            const SizedBox(height: 16),
            Text('Delete Account?', style: AppTextStyles.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'This action is permanent and cannot be undone. All your designs, saved files, and account data will be erased.',
              style: AppTextStyles.bodyMedium.copyWith(height: 1.7),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Yes, Delete My Account',
              gradient: const LinearGradient(
                colors: [AppColors.error, Color(0xFF8B0000)],
              ),
              shadows: [
                BoxShadow(
                    color: AppColors.error.withOpacity(0.4), blurRadius: 20)
              ],
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(height: 12),
            OutlineButton(
              label: 'Cancel',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Security Score Card ──────────────────────────────────────────────────────
class _SecurityScoreCard extends StatelessWidget {
  const _SecurityScoreCard({required this.prov});
  final NavigationProvider prov;

  @override
  Widget build(BuildContext context) {
    final score = _calcScore();
    final color = score >= 80
        ? AppColors.success
        : score >= 50
            ? Colors.orange
            : AppColors.error;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient: LinearGradient(
          colors: [color.withOpacity(0.15), AppColors.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: color.withOpacity(0.35)),
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.2), blurRadius: 24, spreadRadius: -4)
        ],
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child: CircularProgressIndicator(
                  value: score / 100,
                  strokeWidth: 6,
                  backgroundColor: color.withOpacity(0.15),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              Text(
                '$score',
                style: AppTextStyles.headlineLarge
                    .copyWith(color: color, fontSize: 22),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Security Score',
                    style:
                        AppTextStyles.labelSmall.copyWith(letterSpacing: 1.5)),
                const SizedBox(height: 4),
                Text(
                  score >= 80
                      ? 'Excellent'
                      : score >= 50
                          ? 'Good'
                          : 'Weak',
                  style: AppTextStyles.headlineMedium.copyWith(color: color),
                ),
                const SizedBox(height: 4),
                Text(
                  score < 100
                      ? 'Enable 2FA and Biometric to improve'
                      : 'Your account is fully protected',
                  style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int _calcScore() {
    int s = 40;
    if (prov.privBiometric) s += 20;
    if (prov.privTwoFactor) s += 25;
    if (prov.privActivityLog) s += 10;
    if (!prov.privDataSharing) s += 5;
    return s.clamp(0, 100);
  }
}

// ─── Privacy toggle row ───────────────────────────────────────────────────────
class _PrivacyToggleRow extends StatelessWidget {
  const _PrivacyToggleRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onToggle,
  });
  final IconData icon;
  final Color color;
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
              color: color.withOpacity(0.12),
              border: Border.all(color: color.withOpacity(0.25)),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                  style: AppTextStyles.bodyLarge
                      .copyWith(color: AppColors.textPrimary, fontSize: 14)),
              Text(subtitle,
                  style: AppTextStyles.bodyMedium.copyWith(fontSize: 11)),
            ]),
          ),
          GestureDetector(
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
                    color: value ? Colors.transparent : AppColors.cardBorder),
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
                      BoxShadow(
                          color: Colors.black.withOpacity(0.2), blurRadius: 4)
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Action row ───────────────────────────────────────────────────────────────
class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });
  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.card,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: color.withOpacity(0.12),
              border: Border.all(color: color.withOpacity(0.25)),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: Text(title,
                  style: AppTextStyles.bodyLarge.copyWith(
                      color: isDestructive
                          ? AppColors.error
                          : AppColors.textPrimary,
                      fontSize: 14))),
          const Icon(Icons.arrow_forward_ios_rounded,
              color: AppColors.textMuted, size: 14),
        ]),
      ),
    );
  }
}
