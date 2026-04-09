import 'package:arch_ai_app/routes/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/glass_card.dart';
import '../widgets/common_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<Map<String, dynamic>> _stats = [
    {'label': 'Designs', 'value': '12', 'icon': Icons.architecture},
    {'label': 'Saved', 'value': '5', 'icon': Icons.bookmark_rounded},
    {'label': 'Downloads', 'value': '8', 'icon': Icons.download_rounded},
    {'label': 'AI Credits', 'value': '42', 'icon': Icons.bolt_rounded},
  ];

  static const List<Map<String, dynamic>> _menuItems = [
    {
      'icon': Icons.person_outline_rounded,
      'label': 'Edit Profile',
      'color': AppColors.primary,
      'route': AppRoutes.editProfile
    },
    {
      'icon': Icons.credit_card_outlined,
      'label': 'Subscription Plan',
      'color': AppColors.accent,
      'route': AppRoutes.subscription
    },
    {
      'icon': Icons.notifications_outlined,
      'label': 'Notifications',
      'color': AppColors.neonPurple,
      'route': AppRoutes.notifications
    },
    {
      'icon': Icons.palette_outlined,
      'label': 'Design Preferences',
      'color': AppColors.neonBlue,
      'route': AppRoutes.designPreferences
    },
    {
      'icon': Icons.security_outlined,
      'label': 'Privacy & Security',
      'color': AppColors.success,
      'route': AppRoutes.privacySecurity
    },
    {
      'icon': Icons.help_outline_rounded,
      'label': 'Help & Support',
      'color': AppColors.textSecondary,
      'route': AppRoutes.helpSupport
    },
    {
      'icon': Icons.logout_rounded,
      'label': 'Sign Out',
      'color': AppColors.error,
      'route': 'signout'
    },
  ];

  static const List<Map<String, dynamic>> _recentActivity = [
    {
      'title': 'Modern Villa generated',
      'time': '2h ago',
      'icon': Icons.auto_awesome_rounded
    },
    {
      'title': 'Design saved',
      'time': '1d ago',
      'icon': Icons.bookmark_add_outlined
    },
    {
      'title': 'Vision Alpha downloaded',
      'time': '3d ago',
      'icon': Icons.download_rounded
    },
    {
      'title': 'Luxury Bungalow shared',
      'time': '1 week ago',
      'icon': Icons.share_outlined
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Profile header ─────────────────────────────────────────
            SliverToBoxAdapter(child: _buildHeader(context)),

            // ── Plan banner ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _buildPlanBanner(),
              ),
            ),

            // ── Stats row ──────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: _buildStats(),
              ),
            ),

            // ── Menu items ─────────────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: SectionHeader(title: 'Account Settings'),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: List.generate(_menuItems.length, (i) {
                      final item = _menuItems[i];
                      return Column(
                        children: [
                          _MenuItem(
                            icon: item['icon'] as IconData,
                            label: item['label'] as String,
                            color: item['color'] as Color,
                            onTap: () {
                              final route = item['route'] as String;
                              if (route == 'signout') {
                                _showSignOutSheet(context);
                              } else {
                                Navigator.pushNamed(context, route);
                              }
                            },
                          ),
                          if (i < _menuItems.length - 1)
                            const Divider(
                                color: AppColors.divider,
                                thickness: 1,
                                height: 1,
                                indent: 56,
                                endIndent: 16),
                        ],
                      );
                    }),
                  ),
                ),
              ),
            ),

            // ── Recent activity ────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: SectionHeader(
                  title: 'Recent Activity',
                  actionLabel: 'View All',
                  onAction: () {},
                ),
              ),
            ),

            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final a = _recentActivity[i];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                    child: _ActivityRow(
                      icon: a['icon'] as IconData,
                      title: a['title'] as String,
                      time: a['time'] as String,
                    ),
                  );
                },
                childCount: _recentActivity.length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 24,
        right: 24,
        bottom: 28,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary.withOpacity(0.15), AppColors.background],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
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
              Text('Profile',
                  style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      letterSpacing: 0.2)),
              const Spacer(),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.cardBorder),
                  color: AppColors.surfaceLight,
                ),
                child: const Icon(Icons.edit_outlined,
                    color: AppColors.textSecondary, size: 18),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // Avatar
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.primary.withOpacity(0.5),
                        blurRadius: 32,
                        spreadRadius: -4),
                  ],
                ),
                child: const Icon(Icons.person_rounded,
                    color: Colors.white, size: 52),
              ),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.accentGradient,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child: const Icon(Icons.verified_rounded,
                    color: Colors.white, size: 16),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text('Ahmed Hassan',
              style: GoogleFonts.roboto(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  letterSpacing: 0.5)),
          const SizedBox(height: 4),
          Text('ahmed.hassan@gmail.com',
              style: GoogleFonts.roboto(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                  height: 1.5)),
          const SizedBox(height: 10),
          const AiBadge(label: 'PRO MEMBER'),
        ],
      ),
    );
  }

  Widget _buildPlanBanner() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A0D40), Color(0xFF0A1628)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        boxShadow: AppShadows.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: AppColors.primaryGradient,
            ),
            child: const Icon(Icons.workspace_premium_rounded,
                color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pro Plan Active',
                    style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        letterSpacing: 0.2)),
                const SizedBox(height: 2),
                Text('Renews on Apr 15, 2026',
                    style: GoogleFonts.roboto(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                        height: 1.5)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              gradient: AppColors.primaryGradient,
            ),
            child: Text('Manage',
                style: GoogleFonts.roboto(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    letterSpacing: 1.5)),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Row(
      children: _stats.map((s) {
        final isLast = s == _stats.last;
        return Expanded(
          child: GlassCard(
            margin: EdgeInsets.only(right: isLast ? 0 : 10),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
            child: Column(
              children: [
                Icon(s['icon'] as IconData, color: AppColors.accent, size: 20),
                const SizedBox(height: 6),
                Text(
                  s['value'] as String,
                  style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accent,
                      letterSpacing: 0.3),
                ),
                const SizedBox(height: 2),
                Text(s['label'] as String,
                    style: GoogleFonts.roboto(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textMuted,
                        letterSpacing: 1.5),
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

void _showSignOutSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.error.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 40,
              spreadRadius: -8),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: AppColors.cardBorder,
            ),
          ),

          // Icon
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.error.withOpacity(0.1),
              border: Border.all(color: AppColors.error.withOpacity(0.4)),
              boxShadow: [
                BoxShadow(
                    color: AppColors.error.withOpacity(0.25),
                    blurRadius: 20,
                    spreadRadius: -4),
              ],
            ),
            child: const Icon(Icons.logout_rounded,
                color: AppColors.error, size: 32),
          ),

          const SizedBox(height: 20),

          Text(
            'Sign Out?',
            style: AppTextStyles.headlineLarge,
          ),

          const SizedBox(height: 10),

          Text(
            'You will be signed out of your Archi·AI account. Your designs and data will remain safe.',
            style: AppTextStyles.bodyMedium.copyWith(height: 1.7),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 28),

          // Sign out button
          Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              borderRadius: AppRadius.button,
              color: AppColors.error.withOpacity(0.12),
              border: Border.all(color: AppColors.error.withOpacity(0.5)),
              boxShadow: [
                BoxShadow(
                    color: AppColors.error.withOpacity(0.3),
                    blurRadius: 16,
                    spreadRadius: -4),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: AppRadius.button,
              child: InkWell(
                borderRadius: AppRadius.button,
                onTap: () {
                  Navigator.pop(context);
                  context.read<NavigationProvider>().signOut(context);
                },
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.logout_rounded,
                          color: AppColors.error, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'YES, SIGN OUT',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.error,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Cancel button
          Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              borderRadius: AppRadius.button,
              border: Border.all(color: AppColors.cardBorder),
              color: AppColors.surfaceLight,
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: AppRadius.button,
              child: InkWell(
                borderRadius: AppRadius.button,
                onTap: () => Navigator.pop(context),
                child: Center(
                  child: Text(
                    'CANCEL',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.textSecondary,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// ─── Menu item row ────────────────────────────────────────────────────────────
class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.card,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: color.withOpacity(0.1),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textPrimary,
                      height: 1.6)),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: AppColors.textMuted, size: 14),
          ],
        ),
      ),
    );
  }
}

// ─── Activity row ─────────────────────────────────────────────────────────────
class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.icon,
    required this.title,
    required this.time,
  });

  final IconData icon;
  final String title;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.cardBorder),
            color: AppColors.surfaceLight,
          ),
          child: Icon(icon, color: AppColors.accent, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(title,
              style: GoogleFonts.roboto(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textPrimary,
                  height: 1.5)),
        ),
        Text(time,
            style: GoogleFonts.roboto(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textMuted,
                letterSpacing: 1.5)),
      ],
    );
  }
}
