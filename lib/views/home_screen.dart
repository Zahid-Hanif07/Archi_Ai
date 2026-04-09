// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import '../utils/constants.dart';
// import '../widgets/custom_button.dart';
// import '../widgets/glass_card.dart';
// import '../widgets/common_widgets.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   static const List<Map<String, dynamic>> _recentDesigns = [
//     {
//       'title': 'Modern Villa',
//       'style': 'Modern',
//       'date': '2 days ago',
//       'floors': 2,
//       'rooms': 4,
//       'gradient': [Color(0xFF6C3AFF), Color(0xFF2D1B8E)],
//     },
//     {
//       'title': 'Luxury Bungalow',
//       'style': 'Luxury',
//       'date': '5 days ago',
//       'floors': 1,
//       'rooms': 3,
//       'gradient': [Color(0xFF00D4FF), Color(0xFF005F80)],
//     },
//     {
//       'title': 'Minimal Studio',
//       'style': 'Minimal',
//       'date': '1 week ago',
//       'floors': 1,
//       'rooms': 2,
//       'gradient': [Color(0xFFBB00FF), Color(0xFF500080)],
//     },
//   ];

//   static const List<Map<String, dynamic>> _stats = [
//     {'label': 'Designs', 'value': '12', 'icon': Icons.architecture},
//     {'label': 'Saved', 'value': '5', 'icon': Icons.bookmark_rounded},
//     {'label': 'Shared', 'value': '3', 'icon': Icons.share_rounded},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: Stack(
//         children: [
//           Container(
//               decoration:
//                   const BoxDecoration(gradient: AppColors.backgroundGradient)),
//           Positioned(
//             top: -60,
//             right: -80,
//             child: Container(
//               width: 280,
//               height: 280,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [
//                     AppColors.primary.withOpacity(0.15),
//                     Colors.transparent
//                   ],
//                 ),
//               ),
//             ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
//                 begin: const Offset(0.9, 0.9),
//                 end: const Offset(1.1, 1.1),
//                 duration: 4000.ms,
//                 curve: Curves.easeInOut),
//           ),
//           SafeArea(
//             child: CustomScrollView(
//               slivers: [
//                 // ── Header ──────────────────────────────────────────
//                 SliverToBoxAdapter(
//                   child: _buildHeader(context),
//                 ),

//                 // ── Stats row ────────────────────────────────────────
//                 SliverToBoxAdapter(
//                   child: Padding(
//                     padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
//                     child: Row(
//                       children: List.generate(_stats.length, (i) {
//                         final s = _stats[i];
//                         return Expanded(
//                           child: GlassCard(
//                             margin: EdgeInsets.only(right: i < 2 ? 12 : 0),
//                             padding: const EdgeInsets.symmetric(
//                                 vertical: 16, horizontal: 8),
//                             child: Column(
//                               children: [
//                                 Icon(s['icon'] as IconData,
//                                     color: AppColors.accent, size: 22),
//                                 const SizedBox(height: 6),
//                                 Text(s['value'] as String,
//                                     style: AppTextStyles.headlineMedium
//                                         .copyWith(color: AppColors.accent)),
//                                 const SizedBox(height: 2),
//                                 Text(s['label'] as String,
//                                     style: AppTextStyles.labelSmall),
//                               ],
//                             ),
//                           )
//                               .animate(
//                                   delay: Duration(milliseconds: 200 + i * 100))
//                               .fadeIn(duration: 500.ms)
//                               .slideY(
//                                   begin: 0.3,
//                                   end: 0,
//                                   curve: Curves.easeOutCubic),
//                         );
//                       }),
//                     ),
//                   ),
//                 ),

//                 // ── Hero CTA ─────────────────────────────────────────
//                 SliverToBoxAdapter(
//                   child: Padding(
//                     padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
//                     child: _buildHeroCard(context)
//                         .animate(delay: 400.ms)
//                         .fadeIn(duration: 600.ms)
//                         .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
//                   ),
//                 ),

//                 // ── Recent designs header ────────────────────────────
//                 SliverToBoxAdapter(
//                   child: Padding(
//                     padding: const EdgeInsets.fromLTRB(24, 32, 24, 12),
//                     child: SectionHeader(
//                       title: 'Recent Designs',
//                       subtitle: 'Your AI-generated masterpieces',
//                       actionLabel: 'See All',
//                       onAction: () {},
//                     ).animate(delay: 500.ms).fadeIn(duration: 500.ms),
//                   ),
//                 ),

//                 // ── Recent design cards ──────────────────────────────
//                 SliverList(
//                   delegate: SliverChildBuilderDelegate(
//                     (ctx, i) => Padding(
//                       padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
//                       child: _RecentDesignCard(
//                               data: _recentDesigns[i], index: i)
//                           .animate(delay: Duration(milliseconds: 600 + i * 120))
//                           .fadeIn(duration: 500.ms)
//                           .slideX(
//                               begin: 0.2, end: 0, curve: Curves.easeOutCubic),
//                     ),
//                     childCount: _recentDesigns.length,
//                   ),
//                 ),

//                 // ── Quick actions ────────────────────────────────────
//                 SliverToBoxAdapter(
//                   child: Padding(
//                     padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
//                     child: const SectionHeader(title: 'Quick Actions')
//                         .animate(delay: 900.ms)
//                         .fadeIn(duration: 400.ms),
//                   ),
//                 ),

//                 SliverToBoxAdapter(
//                   child: Padding(
//                     padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
//                     child: _buildQuickActions(context),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: _BottomNav(),
//     );
//   }

//   Widget _buildHeader(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Good Morning 👋',
//                   style: AppTextStyles.bodyMedium
//                       .copyWith(color: AppColors.textMuted),
//                 ).animate().fadeIn(duration: 400.ms),
//                 const SizedBox(height: 4),
//                 GlowText(
//                   'Welcome Back',
//                   style: AppTextStyles.displayMedium,
//                   gradient: AppColors.primaryGradient,
//                 )
//                     .animate(delay: 100.ms)
//                     .fadeIn(duration: 500.ms)
//                     .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
//             child: Container(
//               width: 48,
//               height: 48,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: AppColors.primaryGradient,
//                 boxShadow: AppShadows.primaryGlow,
//               ),
//               child: const Icon(Icons.person_outline_rounded,
//                   color: Colors.white, size: 24),
//             ),
//           )
//               .animate(delay: 200.ms)
//               .fadeIn(duration: 400.ms)
//               .scale(begin: const Offset(0.7, 0.7), curve: Curves.elasticOut),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeroCard(BuildContext context) {
//     return Container(
//       height: 210,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(AppRadius.xl),
//         gradient: const LinearGradient(
//           colors: [Color(0xFF1A0D40), Color(0xFF0A1628)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         border: Border.all(color: AppColors.primary.withOpacity(0.3)),
//         boxShadow: AppShadows.cardShadow,
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             right: -20,
//             top: -20,
//             child: Container(
//               width: 150,
//               height: 150,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [
//                     AppColors.primary.withOpacity(0.3),
//                     Colors.transparent
//                   ],
//                 ),
//               ),
//             ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
//                 begin: const Offset(0.8, 0.8),
//                 end: const Offset(1.2, 1.2),
//                 duration: 3000.ms,
//                 curve: Curves.easeInOut),
//           ),
//           Positioned(
//             right: 24,
//             bottom: 20,
//             child: const Opacity(
//               opacity: 0.12,
//               child: Icon(Icons.home_work_outlined,
//                   size: 100, color: AppColors.accent),
//             )
//                 .animate(onPlay: (c) => c.repeat(reverse: true))
//                 .rotate(begin: -0.03, end: 0.03, duration: 4000.ms),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(28),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const AiBadge(),
//                 const SizedBox(height: 12),
//                 Text(
//                   'Start Your\nDream Design',
//                   style: AppTextStyles.headlineLarge.copyWith(height: 1.2),
//                 ),
//                 const Spacer(),
//                 SizedBox(
//                   width: 180,
//                   child: PrimaryButton(
//                     label: 'Start Designing',
//                     height: 46,
//                     onPressed: () =>
//                         Navigator.pushNamed(context, AppRoutes.plotInput),
//                     icon: Icons.auto_awesome_rounded,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildQuickActions(BuildContext context) {
//     final actions = [
//       {
//         'icon': Icons.add_box_outlined,
//         'label': 'New Design',
//         'color': AppColors.primary,
//         'route': AppRoutes.plotInput
//       },
//       {
//         'icon': Icons.explore_outlined,
//         'label': 'Styles',
//         'color': AppColors.accent,
//         'route': AppRoutes.styleSelection
//       },
//       {
//         'icon': Icons.bookmark_border,
//         'label': 'Saved',
//         'color': AppColors.neonPurple,
//         'route': AppRoutes.results
//       },
//       {
//         'icon': Icons.person_outline,
//         'label': 'Profile',
//         'color': AppColors.neonBlue,
//         'route': AppRoutes.profile
//       },
//     ];

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: List.generate(actions.length, (i) {
//         final a = actions[i];
//         return IconActionButton(
//           icon: a['icon'] as IconData,
//           label: a['label'] as String,
//           glowColor: a['color'] as Color,
//           onPressed: () => Navigator.pushNamed(context, a['route'] as String),
//         )
//             .animate(delay: Duration(milliseconds: 1000 + i * 80))
//             .fadeIn(duration: 400.ms)
//             .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic);
//       }),
//     );
//   }
// }

// // ─── Recent Design Card ───────────────────────────────────────────────────────
// class _RecentDesignCard extends StatelessWidget {
//   const _RecentDesignCard({required this.data, required this.index});
//   final Map<String, dynamic> data;
//   final int index;

//   @override
//   Widget build(BuildContext context) {
//     final gradient = LinearGradient(colors: data['gradient'] as List<Color>);

//     return GlassCard(
//       onTap: () => Navigator.pushNamed(context, AppRoutes.designDetail,
//           arguments: index),
//       padding: EdgeInsets.zero,
//       child: Row(
//         children: [
//           Container(
//             width: 5,
//             height: 80,
//             decoration: BoxDecoration(
//               gradient: gradient,
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(AppRadius.lg),
//                 bottomLeft: Radius.circular(AppRadius.lg),
//               ),
//             ),
//           ),
//           Container(
//             width: 72,
//             height: 72,
//             margin: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(AppRadius.md),
//               gradient: gradient,
//             ),
//             child: const Icon(Icons.home_work_rounded,
//                 color: Colors.white, size: 32),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 14),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(data['title'] as String,
//                       style: AppTextStyles.titleLarge),
//                   const SizedBox(height: 4),
//                   Text(
//                     '${data["style"]} · ${data["floors"]}F · ${data["rooms"]} rooms',
//                     style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(data['date'] as String, style: AppTextStyles.labelSmall),
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(right: 16),
//             child: Container(
//               width: 32,
//               height: 32,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: AppColors.cardBorder),
//                 color: AppColors.surfaceLight,
//               ),
//               child: const Icon(Icons.arrow_forward_ios_rounded,
//                   color: AppColors.textSecondary, size: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Bottom Nav ───────────────────────────────────────────────────────────────
// class _BottomNav extends StatelessWidget {
//   static const _items = [
//     {'icon': Icons.home_rounded, 'label': 'Home'},
//     {'icon': Icons.explore_rounded, 'label': 'Explore'},
//     {'icon': Icons.add_circle_outline, 'label': 'Create'},
//     {'icon': Icons.bookmark_rounded, 'label': 'Saved'},
//     {'icon': Icons.person_rounded, 'label': 'Profile'},
//   ];

//   // Selected index in Provider ka hissa nahi — yeh sirf local UI state hai
//   // Isliye yahan ValueNotifier use kiya hai — StatelessWidget compatible
//   static final _selectedIndex = ValueNotifier<int>(0);

//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder<int>(
//       valueListenable: _selectedIndex,
//       builder: (ctx, selected, _) {
//         return Container(
//           padding: EdgeInsets.only(
//             left: 16,
//             right: 16,
//             top: 12,
//             bottom: MediaQuery.of(context).padding.bottom + 8,
//           ),
//           decoration: BoxDecoration(
//             color: AppColors.surface,
//             border: const Border(top: BorderSide(color: AppColors.divider, width: 1)),
//             boxShadow: [
//               BoxShadow(
//                   color: Colors.black.withOpacity(0.4),
//                   blurRadius: 20,
//                   offset: const Offset(0, -4)),
//             ],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: List.generate(_items.length, (i) {
//               final isSelected = selected == i;
//               return GestureDetector(
//                 onTap: () {
//                   _selectedIndex.value = i;
//                   if (i == 0) {
//                     Navigator.pushReplacementNamed(ctx, AppRoutes.home);
//                   }
//                   if (i == 2) Navigator.pushNamed(ctx, AppRoutes.plotInput);
//                   if (i == 4) Navigator.pushNamed(ctx, AppRoutes.profile);
//                 },
//                 child: AnimatedContainer(
//                   duration: 200.ms,
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                     gradient: isSelected ? AppColors.primaryGradient : null,
//                     boxShadow: isSelected ? AppShadows.primaryGlow : null,
//                   ),
//                   child: Icon(
//                     _items[i]['icon'] as IconData,
//                     color: isSelected ? Colors.white : AppColors.textMuted,
//                     size: 24,
//                   ),
//                 )
//                     .animate(delay: Duration(milliseconds: i * 50))
//                     .fadeIn(duration: 300.ms)
//                     .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
//               );
//             }),
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, dynamic>> _stats = [
    {'label': 'Designs', 'value': '12', 'icon': Icons.architecture},
    {'label': 'Saved', 'value': '5', 'icon': Icons.bookmark_rounded},
    {'label': 'Shared', 'value': '3', 'icon': Icons.share_rounded},
  ];

  static const List<Map<String, dynamic>> _recentDesigns = [
    {
      'title': 'Modern Villa',
      'style': 'Modern',
      'date': '2 days ago',
      'floors': 2,
      'rooms': 4,
      'gradient': [Color(0xFF6C3AFF), Color(0xFF2D1B8E)],
    },
    {
      'title': 'Luxury Bungalow',
      'style': 'Luxury',
      'date': '5 days ago',
      'floors': 1,
      'rooms': 3,
      'gradient': [Color(0xFF00D4FF), Color(0xFF005F80)],
    },
    {
      'title': 'Minimal Studio',
      'style': 'Minimal',
      'date': '1 week ago',
      'floors': 1,
      'rooms': 2,
      'gradient': [Color(0xFFBB00FF), Color(0xFF500080)],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Container(
              decoration:
                  const BoxDecoration(gradient: AppColors.backgroundGradient)),

          // Animated bg orb
          Positioned(
            top: -60,
            right: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15),
                    Colors.transparent
                  ],
                ),
              ),
            ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(0.9, 0.9),
                  end: const Offset(1.1, 1.1),
                  duration: 4000.ms,
                  curve: Curves.easeInOut,
                ),
          ),

          SafeArea(
            child: CustomScrollView(
              slivers: [
                // ── Header ──────────────────────────────────────────
                SliverToBoxAdapter(child: _buildHeader(context)),

                // ── Stats ────────────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                    child: Row(
                      children: List.generate(_stats.length, (i) {
                        final s = _stats[i];
                        return Expanded(
                          child: GlassCard(
                            margin: EdgeInsets.only(right: i < 2 ? 12 : 0),
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 8),
                            child: Column(
                              children: [
                                Icon(s['icon'] as IconData,
                                    color: AppColors.accent, size: 22),
                                const SizedBox(height: 6),
                                Text(s['value'] as String,
                                    style: AppTextStyles.headlineMedium
                                        .copyWith(color: AppColors.accent)),
                                const SizedBox(height: 2),
                                Text(s['label'] as String,
                                    style: AppTextStyles.labelSmall),
                              ],
                            ),
                          )
                              .animate(
                                  delay: Duration(milliseconds: 200 + i * 100))
                              .fadeIn(duration: 500.ms)
                              .slideY(
                                  begin: 0.3,
                                  end: 0,
                                  curve: Curves.easeOutCubic),
                        );
                      }),
                    ),
                  ),
                ),

                // ── Architecture Design CTA ──────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                    child: _buildArchCard(context)
                        .animate(delay: 400.ms)
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                  ),
                ),

                // ── Interior Design Card ─────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
                    child: _buildInteriorCard(context)
                        .animate(delay: 500.ms)
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                  ),
                ),

                // ── Recent Designs Header ────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                    child: SectionHeader(
                      title: 'Recent Designs',
                      subtitle: 'Your AI-generated masterpieces',
                      actionLabel: 'See All',
                      onAction: () {},
                    ).animate(delay: 600.ms).fadeIn(duration: 400.ms),
                  ),
                ),

                // ── Recent Design Cards ──────────────────────────────
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) => Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
                      child: _RecentDesignCard(
                              data: _recentDesigns[i], index: i)
                          .animate(delay: Duration(milliseconds: 650 + i * 100))
                          .fadeIn(duration: 500.ms)
                          .slideX(
                              begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    ),
                    childCount: _recentDesigns.length,
                  ),
                ),

                // ── Quick Actions Header ─────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
                    child: const SectionHeader(title: 'Quick Actions')
                        .animate(delay: 900.ms)
                        .fadeIn(duration: 400.ms),
                  ),
                ),

                // ── Quick Actions ────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                    child: _buildQuickActions(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(),
    );
  }

  // ── Header ────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good Morning 👋',
                        style: AppTextStyles.bodyMedium
                            .copyWith(color: AppColors.textMuted))
                    .animate()
                    .fadeIn(duration: 400.ms),
                const SizedBox(height: 4),
                GlowText(
                  'Welcome Back',
                  style: AppTextStyles.displayMedium,
                  gradient: AppColors.primaryGradient,
                )
                    .animate(delay: 100.ms)
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.primaryGradient,
                boxShadow: AppShadows.primaryGlow,
              ),
              child: const Icon(Icons.person_outline_rounded,
                  color: Colors.white, size: 24),
            ).animate(delay: 200.ms).fadeIn(duration: 400.ms).scale(
                  begin: const Offset(0.7, 0.7),
                  curve: Curves.elasticOut,
                ),
          ),
        ],
      ),
    );
  }

  // ── Architecture Hero Card ─────────────────────────────────────────
  Widget _buildArchCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.plotInput),
      child: Container(
        height: 200,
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
        child: Stack(
          children: [
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    AppColors.primary.withOpacity(0.3),
                    Colors.transparent
                  ]),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.2, 1.2),
                    duration: 3000.ms,
                  ),
            ),
            const Positioned(
              right: 24,
              bottom: 16,
              child: Opacity(
                opacity: 0.1,
                child: Icon(Icons.home_work_outlined,
                    size: 90, color: AppColors.accent),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const AiBadge(),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppColors.primary.withOpacity(0.2),
                        border: Border.all(
                            color: AppColors.primary.withOpacity(0.4)),
                      ),
                      child: Text('ARCHITECTURE',
                          style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.primaryLight, fontSize: 9)),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  Text('Design Your\nDream Home',
                      style: AppTextStyles.headlineLarge.copyWith(height: 1.2)),
                  const Spacer(),
                  SizedBox(
                    width: 180,
                    child: PrimaryButton(
                      label: 'Start Designing',
                      height: 44,
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.plotInput),
                      icon: Icons.auto_awesome_rounded,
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

  // ── Interior Design Card ──────────────────────────────────────────
  Widget _buildInteriorCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.interiorHome),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          gradient: const LinearGradient(
            colors: [Color(0xFF0D2030), Color(0xFF0A1020)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: const Color(0xFF00D4FF).withOpacity(0.35)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00D4FF).withOpacity(0.12),
              blurRadius: 20,
              spreadRadius: -4,
            ),
          ],
        ),
        child: Stack(
          children: [
            // Bg icon
            Positioned(
              right: 20,
              top: 10,
              child: const Opacity(
                opacity: 0.1,
                child: Icon(Icons.chair_rounded,
                    size: 90, color: Color(0xFF00D4FF)),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).rotate(
                    begin: -0.04,
                    end: 0.04,
                    duration: 3000.ms,
                  ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  // Icon
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00D4FF).withOpacity(0.4),
                          blurRadius: 14,
                          spreadRadius: -4,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.weekend_rounded,
                        color: Colors.white, size: 26),
                  ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1.05, 1.05),
                        duration: 2000.ms,
                      ),

                  const SizedBox(width: 16),

                  // Text
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AiBadge(label: 'NEW FEATURE'),
                        const SizedBox(height: 6),
                        Text('Interior Design AI',
                            style: AppTextStyles.titleLarge),
                        Text('Redesign any room with AI',
                            style: AppTextStyles.bodyMedium
                                .copyWith(fontSize: 12)),
                      ],
                    ),
                  ),

                  // Arrow
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: const Color(0xFF00D4FF).withOpacity(0.4)),
                      color: const Color(0xFF00D4FF).withOpacity(0.1),
                    ),
                    child: const Icon(Icons.arrow_forward_ios_rounded,
                        color: Color(0xFF00D4FF), size: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Quick Actions ─────────────────────────────────────────────────
  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {
        'icon': Icons.add_box_outlined,
        'label': 'Architecture',
        'color': AppColors.primary,
        'route': AppRoutes.plotInput,
      },
      {
        'icon': Icons.weekend_outlined,
        'label': 'Interior',
        'color': const Color(0xFF00D4FF),
        'route': AppRoutes.interiorHome,
      },
      {
        'icon': Icons.bookmark_border,
        'label': 'Saved',
        'color': AppColors.neonPurple,
        'route': AppRoutes.results,
      },
      {
        'icon': Icons.person_outline,
        'label': 'Profile',
        'color': AppColors.neonBlue,
        'route': AppRoutes.profile,
      },
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(actions.length, (i) {
        final a = actions[i];
        return IconActionButton(
          icon: a['icon'] as IconData,
          label: a['label'] as String,
          glowColor: a['color'] as Color,
          onPressed: () => Navigator.pushNamed(context, a['route'] as String),
        )
            .animate(delay: Duration(milliseconds: 1000 + i * 80))
            .fadeIn(duration: 400.ms)
            .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic);
      }),
    );
  }
}

// ─── Recent Design Card ───────────────────────────────────────────────────────
class _RecentDesignCard extends StatelessWidget {
  const _RecentDesignCard({required this.data, required this.index});
  final Map<String, dynamic> data;
  final int index;

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(colors: data['gradient'] as List<Color>);
    return GlassCard(
      onTap: () => Navigator.pushNamed(context, AppRoutes.designDetail,
          arguments: index),
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          // Left color strip
          Container(
            width: 5,
            height: 80,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppRadius.lg),
                bottomLeft: Radius.circular(AppRadius.lg),
              ),
            ),
          ),
          // Thumbnail
          Container(
            width: 72,
            height: 72,
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
              gradient: gradient,
            ),
            child: const Icon(Icons.home_work_rounded,
                color: Colors.white, size: 32),
          ),
          // Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data['title'] as String,
                      style: AppTextStyles.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    '${data["style"]} · '
                    '${data["floors"]}F · '
                    '${data["rooms"]} rooms',
                    style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(data['date'] as String, style: AppTextStyles.labelSmall),
                ],
              ),
            ),
          ),
          // Arrow
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.cardBorder),
                color: AppColors.surfaceLight,
              ),
              child: const Icon(Icons.arrow_forward_ios_rounded,
                  color: AppColors.textSecondary, size: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Bottom Nav ───────────────────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  static const _items = [
    {'icon': Icons.home_rounded, 'label': 'Home'},
    {'icon': Icons.weekend_rounded, 'label': 'Interior'},
    {'icon': Icons.add_circle_outline, 'label': 'Design'},
    {'icon': Icons.bookmark_rounded, 'label': 'Saved'},
    {'icon': Icons.person_rounded, 'label': 'Profile'},
  ];

  static final _selected = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _selected,
      builder: (ctx, sel, _) {
        return Container(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 12,
            bottom: MediaQuery.of(context).padding.bottom + 8,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: const Border(
                top: BorderSide(color: AppColors.divider, width: 1)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, -4)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (i) {
              final isSelected = sel == i;
              return GestureDetector(
                onTap: () {
                  _selected.value = i;
                  switch (i) {
                    case 0:
                      Navigator.pushReplacementNamed(ctx, AppRoutes.home);
                      break;
                    case 1:
                      Navigator.pushNamed(ctx, AppRoutes.interiorHome);
                      break;
                    case 2:
                      Navigator.pushNamed(ctx, AppRoutes.plotInput);
                      break;
                    case 3:
                      Navigator.pushNamed(ctx, AppRoutes.results);
                      break;
                    case 4:
                      Navigator.pushNamed(ctx, AppRoutes.profile);
                      break;
                  }
                },
                child: AnimatedContainer(
                  duration: 200.ms,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: isSelected ? AppColors.primaryGradient : null,
                    boxShadow: isSelected ? AppShadows.primaryGlow : null,
                  ),
                  child: Icon(
                    _items[i]['icon'] as IconData,
                    color: isSelected ? Colors.white : AppColors.textMuted,
                    size: 24,
                  ),
                )
                    .animate(delay: Duration(milliseconds: i * 50))
                    .fadeIn(duration: 300.ms)
                    .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
              );
            }),
          ),
        );
      },
    );
  }
}
