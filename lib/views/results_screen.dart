// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../routes/navigation_provider.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import '../utils/constants.dart';
// import '../widgets/custom_button.dart';
// import '../widgets/common_widgets.dart';

// class ResultsScreen extends StatelessWidget {
//   const ResultsScreen({super.key});

//   static final _selectedFilter = ValueNotifier<int>(0);
//   static const List<String> _filters = [
//     'All',
//     'Front View',
//     'Side View',
//     'Floor Plan'
//   ];

//   static const List<_DesignResult> _designs = [
//     _DesignResult(
//         title: 'Vision Alpha',
//         subtitle: 'Modern · 2 Floors · 4 Bedrooms',
//         style: 'Modern',
//         matchScore: 97,
//         gradient: [Color(0xFF6C3AFF), Color(0xFF2D1B8E)],
//         accentHex: 0xFF6C3AFF,
//         specs: {
//           'Area': '2,400 sq ft',
//           'Floors': '2',
//           'Rooms': '4',
//           'Baths': '3'
//         },
//         isPremium: false),
//     _DesignResult(
//         title: 'Vision Beta',
//         subtitle: 'Modern · 2 Floors · 4 Bedrooms',
//         style: 'Modern',
//         matchScore: 94,
//         gradient: [Color(0xFF00D4FF), Color(0xFF005F80)],
//         accentHex: 0xFF00D4FF,
//         specs: {
//           'Area': '2,200 sq ft',
//           'Floors': '2',
//           'Rooms': '4',
//           'Baths': '2'
//         },
//         isPremium: false),
//     _DesignResult(
//         title: 'Vision Gamma',
//         subtitle: 'Modern · 2 Floors · 3 Bedrooms',
//         style: 'Modern',
//         matchScore: 89,
//         gradient: [Color(0xFFBB00FF), Color(0xFF500080)],
//         accentHex: 0xFFBB00FF,
//         specs: {
//           'Area': '2,100 sq ft',
//           'Floors': '2',
//           'Rooms': '3',
//           'Baths': '2'
//         },
//         isPremium: true),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final prov = context.watch<NavigationProvider>();

//     // Error state
//     if (prov.archGenerationError != null && !prov.archHasResults) {
//       return Scaffold(
//         backgroundColor: AppColors.background,
//         body: Container(
//           decoration:
//               const BoxDecoration(gradient: AppColors.backgroundGradient),
//           child: Center(
//             child: Padding(
//               padding: const EdgeInsets.all(32),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Icon(Icons.error_outline,
//                       color: AppColors.error, size: 60),
//                   const SizedBox(height: 16),
//                   Text('Design Generate Nahi Hui',
//                       style: AppTextStyles.headlineMedium),
//                   const SizedBox(height: 8),
//                   Text(
//                     prov.archGenerationError!,
//                     style: AppTextStyles.bodyMedium,
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 24),
//                   PrimaryButton(
//                     label: 'Dobara Try Karein',
//                     icon: Icons.refresh_rounded,
//                     onPressed: () {
//                       context.read<NavigationProvider>().resetDesignFlow();
//                       Navigator.pushNamedAndRemoveUntil(
//                           context, AppRoutes.plotInput, (_) => false);
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: Container(
//         decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
//         child: Stack(
//           children: [
//             // Animated glow orb
//             Positioned(
//               top: -80,
//               right: -60,
//               child: Container(
//                 width: 250,
//                 height: 250,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       AppColors.primary.withOpacity(0.12),
//                       Colors.transparent
//                     ],
//                   ),
//                 ),
//               ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
//                   begin: const Offset(0.8, 0.8),
//                   end: const Offset(1.2, 1.2),
//                   duration: 4000.ms,
//                   curve: Curves.easeInOut),
//             ),

//             SafeArea(
//               child: CustomScrollView(
//                 slivers: [
//                   // Header
//                   SliverToBoxAdapter(
//                     child: _buildHeader(context)
//                         .animate()
//                         .fadeIn(duration: 500.ms)
//                         .slideY(
//                             begin: -0.1, end: 0, curve: Curves.easeOutCubic),
//                   ),

//                   // Filter chips
//                   SliverToBoxAdapter(
//                     child: Padding(
//                       padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
//                       child: ValueListenableBuilder<int>(
//                         valueListenable: _selectedFilter,
//                         builder: (_, sel, __) => SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Row(
//                             children: List.generate(
//                                 _filters.length,
//                                 (i) => Padding(
//                                       padding: const EdgeInsets.only(right: 10),
//                                       child: PillButton(
//                                         label: _filters[i],
//                                         isSelected: sel == i,
//                                         onTap: () => _selectedFilter.value = i,
//                                       )
//                                           .animate(
//                                               delay: Duration(
//                                                   milliseconds: 300 + i * 80))
//                                           .fadeIn(duration: 350.ms)
//                                           .slideX(
//                                               begin: 0.2,
//                                               end: 0,
//                                               curve: Curves.easeOutCubic),
//                                     )),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),

//                   // Design cards — staggered
//                   SliverList(
//                     delegate: SliverChildBuilderDelegate(
//                       (ctx, i) => Padding(
//                         padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
//                         child: _DesignCard(
//                           design: _designs[i],
//                           index: i,
//                           rank: i + 1,
//                         )
//                             .animate(
//                                 delay: Duration(milliseconds: 400 + i * 150))
//                             .fadeIn(duration: 550.ms)
//                             .slideY(
//                                 begin: 0.3, end: 0, curve: Curves.easeOutCubic),
//                       ),
//                       childCount: _designs.length,
//                     ),
//                   ),

//                   // Regenerate buttons
//                   SliverToBoxAdapter(
//                     child: Padding(
//                       padding: const EdgeInsets.fromLTRB(24, 4, 24, 40),
//                       child: Column(
//                         children: [
//                           OutlineButton(
//                             label: 'Regenerate Designs',
//                             onPressed: () => Navigator.pushReplacementNamed(
//                                 context, AppRoutes.generating),
//                             icon: Icons.refresh_rounded,
//                             borderColor: AppColors.accent,
//                             textColor: AppColors.accent,
//                           ).animate(delay: 900.ms).fadeIn(duration: 400.ms),
//                           const SizedBox(height: 14),
//                           OutlineButton(
//                             label: 'Adjust Requirements',
//                             onPressed: () => Navigator.pop(context),
//                             icon: Icons.tune_rounded,
//                           ).animate(delay: 1000.ms).fadeIn(duration: 400.ms),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               GestureDetector(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   width: 40,
//                   height: 40,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: AppColors.cardBorder),
//                     color: AppColors.surfaceLight,
//                   ),
//                   child: const Icon(Icons.arrow_back_ios_new_rounded,
//                       color: AppColors.textPrimary, size: 16),
//                 ),
//               ),
//               const Spacer(),
//               _GlossyBadge(
//                   label: '${_designs.length} Designs',
//                   color: AppColors.success),
//             ],
//           ),
//           const SizedBox(height: 20),
//           const AiBadge(label: 'AI RESULTS'),
//           const SizedBox(height: 10),
//           GlowText(
//             'Your Designs\nAre Ready!',
//             style: AppTextStyles.displayMedium,
//             gradient: AppColors.primaryGradient,
//           ),
//           const SizedBox(height: 8),
//           Text('Select a design to explore in full detail.',
//               style: AppTextStyles.bodyMedium),
//         ],
//       ),
//     );
//   }
// }

// class _GlossyBadge extends StatelessWidget {
//   const _GlossyBadge({required this.label, required this.color});
//   final String label;
//   final Color color;
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(100),
//         border: Border.all(color: color.withOpacity(0.4)),
//         color: color.withOpacity(0.1),
//       ),
//       child: Row(mainAxisSize: MainAxisSize.min, children: [
//         Container(
//           width: 6,
//           height: 6,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: color,
//             boxShadow: [
//               BoxShadow(color: color.withOpacity(0.8), blurRadius: 6)
//             ],
//           ),
//         ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
//             begin: const Offset(0.8, 0.8),
//             end: const Offset(1.2, 1.2),
//             duration: 1000.ms),
//         const SizedBox(width: 6),
//         Text(label, style: AppTextStyles.labelSmall.copyWith(color: color)),
//       ]),
//     );
//   }
// }

// class _DesignCard extends StatelessWidget {
//   const _DesignCard(
//       {required this.design, required this.index, required this.rank});
//   final _DesignResult design;
//   final int index;
//   final int rank;

//   @override
//   Widget build(BuildContext context) {
//     final gradient = LinearGradient(colors: design.gradient);
//     final accent = Color(design.accentHex);

//     return GestureDetector(
//       onTap: () => Navigator.pushNamed(context, AppRoutes.designDetail,
//           arguments: index),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppRadius.xl),
//           border: Border.all(color: AppColors.cardBorder),
//           color: AppColors.surfaceLight,
//           boxShadow: AppShadows.cardShadow,
//         ),
//         child: Column(
//           children: [
//             // Image area
//             Stack(
//               children: [
//                 Container(
//                   height: 200,
//                   decoration: BoxDecoration(
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(AppRadius.xl),
//                       topRight: Radius.circular(AppRadius.xl),
//                     ),
//                     gradient: LinearGradient(
//                       colors: [
//                         Color(design.accentHex).withOpacity(0.2),
//                         AppColors.surface
//                       ],
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                     ),
//                   ),
//                   child: Center(
//                     child: ShaderMask(
//                       blendMode: BlendMode.srcIn,
//                       shaderCallback: (b) => gradient
//                           .createShader(Rect.fromLTWH(0, 0, b.width, b.height)),
//                       child: const Icon(Icons.home_work_rounded,
//                           size: 80, color: Colors.white),
//                     ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
//                         begin: const Offset(0.97, 0.97),
//                         end: const Offset(1.03, 1.03),
//                         duration: 3000.ms,
//                         curve: Curves.easeInOut),
//                   ),
//                 ),

//                 // Rank badge
//                 Positioned(
//                   top: 12,
//                   left: 12,
//                   child: Container(
//                     width: 36,
//                     height: 36,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       gradient: gradient,
//                       boxShadow: [
//                         BoxShadow(
//                             color: accent.withOpacity(0.5), blurRadius: 12)
//                       ],
//                     ),
//                     child: Center(
//                       child: Text('#$rank',
//                           style: AppTextStyles.labelLarge
//                               .copyWith(fontSize: 12, color: Colors.white)),
//                     ),
//                   ),
//                 ),

//                 // Match score
//                 Positioned(
//                   top: 12,
//                   right: 12,
//                   child: Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(100),
//                       color: Colors.black.withOpacity(0.5),
//                       border: Border.all(color: accent.withOpacity(0.4)),
//                     ),
//                     child: Row(mainAxisSize: MainAxisSize.min, children: [
//                       Icon(Icons.bolt_rounded, color: accent, size: 12),
//                       const SizedBox(width: 3),
//                       Text('${design.matchScore}% match',
//                           style: AppTextStyles.labelSmall
//                               .copyWith(color: accent, fontSize: 10)),
//                     ]),
//                   ),
//                 ),

//                 if (design.isPremium)
//                   Positioned(
//                     bottom: 12,
//                     right: 12,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 5),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(100),
//                         gradient: const LinearGradient(
//                             colors: [Color(0xFFB8860B), Color(0xFFFFD700)]),
//                       ),
//                       child: Row(mainAxisSize: MainAxisSize.min, children: [
//                         const Icon(Icons.lock_rounded,
//                             color: Colors.white, size: 10),
//                         const SizedBox(width: 4),
//                         Text('PREMIUM',
//                             style: AppTextStyles.labelSmall
//                                 .copyWith(color: Colors.white, fontSize: 9)),
//                       ]),
//                     ),
//                   ),
//               ],
//             ),

//             // Info
//             Padding(
//               padding: const EdgeInsets.all(18),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(children: [
//                     Expanded(
//                         child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(design.title, style: AppTextStyles.headlineMedium),
//                         const SizedBox(height: 2),
//                         Text(design.subtitle,
//                             style: AppTextStyles.bodyMedium
//                                 .copyWith(fontSize: 12)),
//                       ],
//                     )),
//                     _GlossyBadge(label: design.style, color: accent),
//                   ]),
//                   const SizedBox(height: 14),
//                   Row(
//                     children: design.specs.entries
//                         .map((e) => Expanded(
//                               child: Column(children: [
//                                 Text(e.value,
//                                     style: AppTextStyles.titleLarge
//                                         .copyWith(color: accent, fontSize: 14)),
//                                 const SizedBox(height: 2),
//                                 Text(e.key, style: AppTextStyles.labelSmall),
//                               ]),
//                             ))
//                         .toList(),
//                   ),
//                   const SizedBox(height: 16),
//                   const Divider(color: AppColors.divider, thickness: 1),
//                   const SizedBox(height: 14),
//                   Row(children: [
//                     Expanded(
//                       child: PrimaryButton(
//                         label: 'View Design',
//                         height: 44,
//                         gradient: gradient,
//                         shadows: [
//                           BoxShadow(
//                               color: accent.withOpacity(0.4),
//                               blurRadius: 16,
//                               spreadRadius: -4,
//                               offset: const Offset(0, 4))
//                         ],
//                         onPressed: () => Navigator.pushNamed(
//                             context, AppRoutes.designDetail,
//                             arguments: index),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     _iconBtn(
//                         icon: Icons.bookmark_border_rounded, color: accent),
//                     const SizedBox(width: 8),
//                     _iconBtn(
//                         icon: Icons.share_outlined, color: AppColors.textMuted),
//                   ]),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _iconBtn({required IconData icon, required Color color}) {
//     return Container(
//       width: 44,
//       height: 44,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.cardBorder),
//         color: AppColors.surface,
//       ),
//       child: Icon(icon, color: color, size: 20),
//     );
//   }
// }

// class _DesignResult {
//   const _DesignResult(
//       {required this.title,
//       required this.subtitle,
//       required this.style,
//       required this.matchScore,
//       required this.gradient,
//       required this.accentHex,
//       required this.specs,
//       required this.isPremium});
//   final String title;
//   final String subtitle;
//   final String style;
//   final int matchScore;
//   final List<Color> gradient;
//   final int accentHex;
//   final Map<String, String> specs;
//   final bool isPremium;
// }

import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/common_widgets.dart';
import '../routes/navigation_provider.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  static const List<String> _titles = [
    'Vision Alpha',
    'Vision Beta',
    'Vision Gamma',
  ];
  static const List<List<Color>> _gradients = [
    [Color(0xFF6C3AFF), Color(0xFF2D1B8E)],
    [Color(0xFF00D4FF), Color(0xFF005F80)],
    [Color(0xFFBB00FF), Color(0xFF500080)],
  ];
  static const List<int> _scores = [97, 94, 89];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();
    final images = prov.archGeneratedImages;
    final error = prov.archGenerationError;

    // ── Error state ─────────────────────────────────────────────────
    if (error != null && images.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Container(
          decoration:
              const BoxDecoration(gradient: AppColors.backgroundGradient),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.error.withOpacity(0.1),
                      border:
                          Border.all(color: AppColors.error.withOpacity(0.4)),
                    ),
                    child: const Icon(Icons.error_outline,
                        color: AppColors.error, size: 40),
                  ),
                  const SizedBox(height: 20),
                  Text('Design Generate Nahi Hui',
                      style: AppTextStyles.headlineMedium,
                      textAlign: TextAlign.center),
                  const SizedBox(height: 10),
                  Text(error,
                      style: AppTextStyles.bodyMedium,
                      textAlign: TextAlign.center),
                  const SizedBox(height: 28),
                  PrimaryButton(
                    label: 'Dobara Try Karein',
                    icon: Icons.refresh_rounded,
                    onPressed: () {
                      prov.resetDesignFlow();
                      Navigator.pushNamedAndRemoveUntil(
                          context, AppRoutes.plotInput, (_) => false);
                    },
                  ),
                  const SizedBox(height: 12),
                  OutlineButton(
                    label: 'Home Jao',
                    icon: Icons.home_rounded,
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(
                        context, AppRoutes.home, (_) => false),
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
            // Glow orb
            Positioned(
              top: -80,
              right: -60,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    AppColors.primary.withOpacity(0.12),
                    Colors.transparent
                  ]),
                ),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.2, 1.2),
                    duration: 4000.ms,
                  ),
            ),

            SafeArea(
              child: CustomScrollView(
                slivers: [
                  // ── Header ────────────────────────────────────────
                  SliverToBoxAdapter(
                    child: _buildHeader(context, images.length)
                        .animate()
                        .fadeIn(duration: 500.ms)
                        .slideY(
                            begin: -0.1, end: 0, curve: Curves.easeOutCubic),
                  ),

                  // ── 3 Design Cards ────────────────────────────────
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                        child: _DesignResultCard(
                          index: i,
                          title: _titles[i],
                          gradient: _gradients[i],
                          score: _scores[i],
                          // Real AI image ya placeholder
                          imageBytes: i < images.length
                              ? base64Decode(images[i])
                              : null,
                        )
                            .animate(
                                delay: Duration(milliseconds: 300 + i * 150))
                            .fadeIn(duration: 550.ms)
                            .slideY(
                                begin: 0.3, end: 0, curve: Curves.easeOutCubic),
                      ),
                      childCount: 3,
                    ),
                  ),

                  // ── Actions ──────────────────────────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 40),
                      child: Column(
                        children: [
                          OutlineButton(
                            label: 'Regenerate Designs',
                            onPressed: () {
                              prov.resetDesignFlow();
                              Navigator.pushReplacementNamed(
                                  context, AppRoutes.generating);
                            },
                            icon: Icons.refresh_rounded,
                            borderColor: AppColors.accent,
                            textColor: AppColors.accent,
                          ).animate(delay: 800.ms).fadeIn(duration: 400.ms),
                          const SizedBox(height: 12),
                          OutlineButton(
                            label: 'Adjust Requirements',
                            onPressed: () => Navigator.pop(context),
                            icon: Icons.tune_rounded,
                          ).animate(delay: 900.ms).fadeIn(duration: 400.ms),
                        ],
                      ),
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

  Widget _buildHeader(BuildContext context, int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              // Live badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColors.success.withOpacity(0.1),
                  border: Border.all(color: AppColors.success.withOpacity(0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.success,
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.success.withOpacity(0.8),
                              blurRadius: 6)
                        ],
                      ),
                    ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                          begin: const Offset(0.7, 0.7),
                          end: const Offset(1.3, 1.3),
                          duration: 800.ms,
                        ),
                    const SizedBox(width: 6),
                    Text(
                      count > 0 ? '$count AI Designs Ready' : '3 Designs',
                      style: AppTextStyles.labelSmall
                          .copyWith(color: AppColors.success),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const AiBadge(label: 'AI RESULTS'),
          const SizedBox(height: 10),
          GlowText(
            'Your Designs\nAre Ready! 🎨',
            style: AppTextStyles.displayMedium,
            gradient: AppColors.primaryGradient,
          ),
          const SizedBox(height: 8),
          Text('Select a design to explore in full detail.',
              style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

// ─── Design Result Card ───────────────────────────────────────────────────────
class _DesignResultCard extends StatelessWidget {
  const _DesignResultCard({
    required this.index,
    required this.title,
    required this.gradient,
    required this.score,
    this.imageBytes,
  });

  final int index;
  final String title;
  final List<Color> gradient;
  final int score;
  final Uint8List? imageBytes;

  @override
  Widget build(BuildContext context) {
    final grad = LinearGradient(colors: gradient);
    final accent = gradient[0];

    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.designDetail,
          arguments: index),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: AppColors.cardBorder),
          color: AppColors.surfaceLight,
          boxShadow: AppShadows.cardShadow,
        ),
        child: Column(
          children: [
            // ── Image Area ───────────────────────────────────────
            Stack(
              children: [
                // Real AI image OR placeholder
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.xl),
                    topRight: Radius.circular(AppRadius.xl),
                  ),
                  child: imageBytes != null
                      ? Image.memory(
                          imageBytes!,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              _placeholder(grad, accent),
                        ).animate().fadeIn(duration: 600.ms)
                      : _placeholder(grad, accent),
                ),

                // Rank badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: grad,
                      boxShadow: [
                        BoxShadow(
                            color: accent.withOpacity(0.5), blurRadius: 12)
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '#${index + 1}',
                        style: AppTextStyles.labelLarge
                            .copyWith(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ),
                ),

                // Match score
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Colors.black.withOpacity(0.6),
                      border: Border.all(color: accent.withOpacity(0.5)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.bolt_rounded, color: accent, size: 12),
                        const SizedBox(width: 3),
                        Text('$score% AI',
                            style: AppTextStyles.labelSmall
                                .copyWith(color: accent, fontSize: 10)),
                      ],
                    ),
                  ),
                ),

                // "AI Generated" tag (only if real image)
                if (imageBytes != null)
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.black.withOpacity(0.6),
                        border: Border.all(
                            color: AppColors.success.withOpacity(0.5)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.success,
                              boxShadow: [
                                BoxShadow(
                                    color: AppColors.success.withOpacity(0.8),
                                    blurRadius: 6)
                              ],
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text('AI Generated',
                              style: AppTextStyles.labelSmall.copyWith(
                                  color: AppColors.success, fontSize: 10)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),

            // ── Info ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                          shaderCallback: (b) => grad.createShader(
                              Rect.fromLTWH(0, 0, b.width, b.height)),
                          child: Text(title,
                              style: AppTextStyles.headlineMedium
                                  .copyWith(color: Colors.white)),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: accent.withOpacity(0.4)),
                          color: accent.withOpacity(0.08),
                        ),
                        child: Text('Design ${index + 1}',
                            style: AppTextStyles.labelSmall
                                .copyWith(color: accent)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(color: AppColors.divider, thickness: 1),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'View Design',
                          height: 44,
                          gradient: grad,
                          shadows: [
                            BoxShadow(
                              color: accent.withOpacity(0.4),
                              blurRadius: 16,
                              spreadRadius: -4,
                              offset: const Offset(0, 4),
                            )
                          ],
                          onPressed: () => Navigator.pushNamed(
                              context, AppRoutes.designDetail,
                              arguments: index),
                        ),
                      ),
                      const SizedBox(width: 10),
                      _iconBtn(Icons.bookmark_border_rounded, accent),
                      const SizedBox(width: 8),
                      _iconBtn(Icons.share_outlined, AppColors.textMuted),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder(LinearGradient grad, Color accent) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent.withOpacity(0.2), AppColors.surface],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (b) =>
                  grad.createShader(Rect.fromLTWH(0, 0, b.width, b.height)),
              child: const Icon(Icons.home_work_rounded,
                  size: 72, color: Colors.white),
            ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(0.97, 0.97),
                  end: const Offset(1.03, 1.03),
                  duration: 2500.ms,
                ),
            const SizedBox(height: 8),
            Text('AI Design Preview',
                style: AppTextStyles.labelSmall
                    .copyWith(color: accent.withOpacity(0.7))),
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color color) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
        color: AppColors.surface,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}
