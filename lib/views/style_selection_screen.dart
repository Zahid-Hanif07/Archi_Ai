// import 'package:flutter/material.dart';
// import 'dart:math' as math;
// import '../utils/constants.dart';
// import '../widgets/custom_button.dart';
// import '../widgets/common_widgets.dart';

// class StyleSelectionScreen extends StatefulWidget {
//   const StyleSelectionScreen({super.key});

//   @override
//   State<StyleSelectionScreen> createState() => _StyleSelectionScreenState();
// }

// class _StyleSelectionScreenState extends State<StyleSelectionScreen> {
//   String? _selected;

//   static const List<_StyleData> _styles = [
//     _StyleData(
//       id: 'modern',
//       label: 'Modern',
//       tagline: 'Clean lines · Open spaces · Minimalist',
//       description:
//           'Sleek geometric forms, open floor plans, and industrial materials blended with warm accents.',
//       icon: Icons.home_outlined,
//       gradient: [Color(0xFF6C3AFF), Color(0xFF0096FF)],
//       accentHex: 0xFF6C3AFF,
//       features: ['Flat Roof', 'Large Windows', 'Open Plan', 'Concrete & Steel'],
//     ),
//     _StyleData(
//       id: 'luxury',
//       label: 'Luxury',
//       tagline: 'Grand · Opulent · Statement',
//       description:
//           'Palatial proportions, premium materials, and intricate architectural details that make a bold statement.',
//       icon: Icons.villa_outlined,
//       gradient: [Color(0xFFB8860B), Color(0xFFFFD700)],
//       accentHex: 0xFFB8860B,
//       features: [
//         'Double Height',
//         'Grand Entrance',
//         'Water Features',
//         'Marble & Gold'
//       ],
//     ),
//     _StyleData(
//       id: 'minimal',
//       label: 'Minimal',
//       tagline: 'Less is more · Calm · Purposeful',
//       description:
//           'Serene simplicity where every element serves a purpose — pure form, natural light, and silence.',
//       icon: Icons.crop_square_rounded,
//       gradient: [Color(0xFF00D4FF), Color(0xFF005F80)],
//       accentHex: 0xFF00D4FF,
//       features: [
//         'Neutral Tones',
//         'Hidden Storage',
//         'Natural Light',
//         'Simple Forms'
//       ],
//     ),
//     _StyleData(
//       id: 'colonial',
//       label: 'Colonial',
//       tagline: 'Timeless · Heritage · Symmetrical',
//       description:
//           'Classic European-inspired grandeur with symmetrical facades, arched entries, and ornate details.',
//       icon: Icons.account_balance_outlined,
//       gradient: [Color(0xFFBB00FF), Color(0xFF6600AA)],
//       accentHex: 0xFFBB00FF,
//       features: ['Arched Windows', 'Columns', 'Brick Facade', 'Symmetry'],
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: const ArchiAppBar(title: 'Design Style', subtitle: 'Step 3 of 4'),
//       body: Container(
//         decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
//         child: CustomScrollView(
//           slivers: [
//             // Progress
//             const SliverToBoxAdapter(
//               child: Padding(
//                 padding: EdgeInsets.fromLTRB(24, 20, 24, 0),
//                 child: StepProgressBar(currentStep: 2, totalSteps: 4),
//               ),
//             ),

//             // Header
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const AiBadge(label: 'AESTHETIC AI'),
//                     const SizedBox(height: 12),
//                     GlowText(
//                       'Choose Your\nArchitecture Style',
//                       style: AppTextStyles.displayMedium,
//                       gradient: AppColors.primaryGradient,
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       'Your chosen style becomes the creative DNA of your AI-generated design.',
//                       style: AppTextStyles.bodyMedium,
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // Style cards
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
//               sliver: SliverList(
//                 delegate: SliverChildBuilderDelegate(
//                   (ctx, i) => Padding(
//                     padding: const EdgeInsets.only(bottom: 16),
//                     child: _StyleCard(
//                       data: _styles[i],
//                       isSelected: _selected == _styles[i].id,
//                       onTap: () => setState(() => _selected = _styles[i].id),
//                     ),
//                   ),
//                   childCount: _styles.length,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),

//       // Bottom bar
//       bottomNavigationBar: Container(
//         padding: EdgeInsets.only(
//           left: 24,
//           right: 24,
//           top: 16,
//           bottom: MediaQuery.of(context).padding.bottom + 16,
//         ),
//         decoration: const BoxDecoration(
//           color: AppColors.surface,
//           border: Border(top: BorderSide(color: AppColors.divider)),
//         ),
//         child: PrimaryButton(
//           label:
//               _selected != null ? 'Generate My Design' : 'Select a Style First',
//           onPressed: _selected != null
//               ? () => Navigator.pushNamed(context, AppRoutes.generating)
//               : null,
//           icon: Icons.auto_awesome_rounded,
//         ),
//       ),
//     );
//   }
// }

// // ─── Style card ───────────────────────────────────────────────────────────────
// class _StyleCard extends StatelessWidget {
//   const _StyleCard({
//     required this.data,
//     required this.isSelected,
//     required this.onTap,
//   });

//   final _StyleData data;
//   final bool isSelected;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     final gradient = LinearGradient(colors: data.gradient);
//     final accent = Color(data.accentHex);

//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppRadius.xl),
//           border: Border.all(
//             color: isSelected ? accent.withOpacity(0.8) : AppColors.cardBorder,
//             width: isSelected ? 1.5 : 1.0,
//           ),
//           boxShadow: isSelected
//               ? [
//                   BoxShadow(
//                     color: accent.withOpacity(0.3),
//                     blurRadius: 28,
//                     spreadRadius: -4,
//                     offset: const Offset(0, 8),
//                   ),
//                 ]
//               : AppShadows.cardShadow,
//           color: isSelected ? accent.withOpacity(0.06) : AppColors.surfaceLight,
//         ),
//         child: Column(
//           children: [
//             // Illustration area
//             Container(
//               height: 160,
//               decoration: BoxDecoration(
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(AppRadius.xl),
//                   topRight: Radius.circular(AppRadius.xl),
//                 ),
//                 gradient: LinearGradient(
//                   colors: [
//                     Color(data.accentHex).withOpacity(0.15),
//                     AppColors.surface,
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   // Background geometry
//                   Positioned.fill(
//                     child: CustomPaint(
//                       painter: _GeoPainter(color: accent),
//                     ),
//                   ),

//                   // House silhouette placeholder
//                   Center(
//                     child: _HouseIllustration(
//                       icon: data.icon,
//                       gradient: gradient,
//                       accent: accent,
//                       style: data.id,
//                     ),
//                   ),

//                   // Selected badge
//                   if (isSelected)
//                     Positioned(
//                       top: 12,
//                       right: 12,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 12, vertical: 5),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(100),
//                           gradient: gradient,
//                           boxShadow: [
//                             BoxShadow(
//                                 color: accent.withOpacity(0.5), blurRadius: 12),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(Icons.check_rounded,
//                                 color: Colors.white, size: 12),
//                             const SizedBox(width: 4),
//                             Text('SELECTED',
//                                 style: AppTextStyles.labelSmall.copyWith(
//                                   color: Colors.white,
//                                   fontSize: 9,
//                                 )),
//                           ],
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),

//             // Info
//             Padding(
//               padding: const EdgeInsets.all(18),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       ShaderMask(
//                         blendMode: BlendMode.srcIn,
//                         shaderCallback: (b) => gradient.createShader(
//                           Rect.fromLTWH(0, 0, b.width, b.height),
//                         ),
//                         child: Text(data.label,
//                             style: AppTextStyles.headlineMedium
//                                 .copyWith(color: Colors.white)),
//                       ),
//                       const Spacer(),
//                       Text(data.tagline,
//                           style:
//                               AppTextStyles.labelSmall.copyWith(fontSize: 10)),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Text(data.description,
//                       style: AppTextStyles.bodyMedium
//                           .copyWith(height: 1.6, fontSize: 13)),
//                   const SizedBox(height: 12),
//                   Wrap(
//                     spacing: 8,
//                     runSpacing: 6,
//                     children: data.features
//                         .map((f) => Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 10, vertical: 4),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(100),
//                                 border:
//                                     Border.all(color: accent.withOpacity(0.3)),
//                                 color: accent.withOpacity(0.06),
//                               ),
//                               child: Text(f,
//                                   style: AppTextStyles.labelSmall
//                                       .copyWith(color: accent, fontSize: 10)),
//                             ))
//                         .toList(),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── House illustration widget ────────────────────────────────────────────────
// class _HouseIllustration extends StatelessWidget {
//   const _HouseIllustration({
//     required this.icon,
//     required this.gradient,
//     required this.accent,
//     required this.style,
//   });

//   final IconData icon;
//   final LinearGradient gradient;
//   final Color accent;
//   final String style;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 90,
//       height: 90,
//       decoration: BoxDecoration(
//         borderRadius: style == 'minimal'
//             ? BorderRadius.circular(8)
//             : style == 'modern'
//                 ? BorderRadius.circular(20)
//                 : style == 'luxury'
//                     ? BorderRadius.circular(0)
//                     : const BorderRadius.only(
//                         topLeft: Radius.circular(40),
//                         topRight: Radius.circular(40),
//                       ),
//         gradient: gradient,
//         boxShadow: [
//           BoxShadow(
//               color: accent.withOpacity(0.5), blurRadius: 24, spreadRadius: -4),
//         ],
//       ),
//       child: Icon(icon, color: Colors.white, size: 44),
//     );
//   }
// }

// // ─── Geometry background painter ─────────────────────────────────────────────
// class _GeoPainter extends CustomPainter {
//   const _GeoPainter({required this.color});
//   final Color color;

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = color.withOpacity(0.08)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 0.8;

//     // Diagonal lines
//     for (int i = -5; i < 15; i++) {
//       canvas.drawLine(
//         Offset(i * 20.0, 0),
//         Offset(i * 20.0 + size.height, size.height),
//         paint,
//       );
//     }

//     // Corner circles
//     canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.2), 40,
//         paint..color = color.withOpacity(0.12));
//     canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.8), 25,
//         paint..color = color.withOpacity(0.08));
//   }

//   @override
//   bool shouldRepaint(_GeoPainter old) => old.color != color;
// }

// // ─── Data model ───────────────────────────────────────────────────────────────
// class _StyleData {
//   const _StyleData({
//     required this.id,
//     required this.label,
//     required this.tagline,
//     required this.description,
//     required this.icon,
//     required this.gradient,
//     required this.accentHex,
//     required this.features,
//   });

//   final String id;
//   final String label;
//   final String tagline;
//   final String description;
//   final IconData icon;
//   final List<Color> gradient;
//   final int accentHex;
//   final List<String> features;
// }

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/common_widgets.dart';

class StyleSelectionScreen extends StatelessWidget {
  const StyleSelectionScreen({super.key});

  static final _selected = ValueNotifier<String?>('modern');

  static const List<_StyleData> _styles = [
    _StyleData(
        id: 'modern',
        label: 'Modern',
        tagline: 'Clean lines · Open spaces',
        description:
            'Sleek geometric forms, open floor plans, industrial materials blended with warm accents.',
        icon: Icons.home_outlined,
        gradient: [Color(0xFF6C3AFF), Color(0xFF0096FF)],
        accentHex: 0xFF6C3AFF,
        features: [
          'Flat Roof',
          'Large Windows',
          'Open Plan',
          'Concrete & Steel'
        ]),
    _StyleData(
        id: 'luxury',
        label: 'Luxury',
        tagline: 'Grand · Opulent · Statement',
        description:
            'Palatial proportions, premium materials, and intricate architectural details.',
        icon: Icons.villa_outlined,
        gradient: [Color(0xFFB8860B), Color(0xFFFFD700)],
        accentHex: 0xFFB8860B,
        features: [
          'Double Height',
          'Grand Entrance',
          'Water Features',
          'Marble & Gold'
        ]),
    _StyleData(
        id: 'minimal',
        label: 'Minimal',
        tagline: 'Less is more · Calm',
        description:
            'Serene simplicity where every element serves a purpose — pure form, natural light.',
        icon: Icons.crop_square_rounded,
        gradient: [Color(0xFF00D4FF), Color(0xFF005F80)],
        accentHex: 0xFF00D4FF,
        features: [
          'Neutral Tones',
          'Hidden Storage',
          'Natural Light',
          'Simple Forms'
        ]),
    _StyleData(
        id: 'colonial',
        label: 'Colonial',
        tagline: 'Timeless · Heritage',
        description:
            'Classic European-inspired grandeur with symmetrical facades and ornate details.',
        icon: Icons.account_balance_outlined,
        gradient: [Color(0xFFBB00FF), Color(0xFF6600AA)],
        accentHex: 0xFFBB00FF,
        features: ['Arched Windows', 'Columns', 'Brick Facade', 'Symmetry']),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(title: 'Design Style', subtitle: 'Step 3 of 4'),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: const Padding(
                padding: EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: StepProgressBar(currentStep: 2, totalSteps: 4),
              ).animate().fadeIn(duration: 400.ms),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AiBadge(label: 'AESTHETIC AI')
                        .animate(delay: 100.ms)
                        .fadeIn(duration: 400.ms)
                        .scale(begin: const Offset(0.7, 0.7)),
                    const SizedBox(height: 12),
                    GlowText(
                      'Choose Your\nArchitecture Style',
                      style: AppTextStyles.displayMedium,
                      gradient: AppColors.primaryGradient,
                    )
                        .animate(delay: 200.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    const SizedBox(height: 8),
                    Text(
                      'Your chosen style becomes the creative DNA of your AI design.',
                      style: AppTextStyles.bodyMedium,
                    ).animate(delay: 300.ms).fadeIn(duration: 400.ms),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: ValueListenableBuilder<String?>(
                      valueListenable: _selected,
                      builder: (_, sel, __) => _StyleCard(
                        data: _styles[i],
                        isSelected: sel == _styles[i].id,
                        onTap: () => _selected.value = _styles[i].id,
                      ),
                    )
                        .animate(delay: Duration(milliseconds: 400 + i * 120))
                        .fadeIn(duration: 500.ms)
                        .slideY(
                            begin: 0.25, end: 0, curve: Curves.easeOutCubic),
                  ),
                  childCount: _styles.length,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 16,
          bottom: MediaQuery.of(context).padding.bottom + 16,
        ),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        child: ValueListenableBuilder<String?>(
          valueListenable: _selected,
          builder: (_, sel, __) => PrimaryButton(
            label: sel != null ? 'Generate My Design' : 'Select a Style First',
            onPressed: sel != null
                ? () => Navigator.pushNamed(context, AppRoutes.generating)
                : null,
            icon: Icons.auto_awesome_rounded,
          )
              .animate()
              .fadeIn(duration: 300.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
        ),
      ),
    );
  }
}

class _StyleCard extends StatelessWidget {
  const _StyleCard(
      {required this.data, required this.isSelected, required this.onTap});
  final _StyleData data;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(colors: data.gradient);
    final accent = Color(data.accentHex);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 250.ms,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
            color: isSelected ? accent.withOpacity(0.8) : AppColors.cardBorder,
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                      color: accent.withOpacity(0.3),
                      blurRadius: 28,
                      spreadRadius: -4,
                      offset: const Offset(0, 8))
                ]
              : AppShadows.cardShadow,
          color: isSelected ? accent.withOpacity(0.06) : AppColors.surfaceLight,
        ),
        child: Column(
          children: [
            // Illustration
            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.xl),
                  topRight: Radius.circular(AppRadius.xl),
                ),
                gradient: LinearGradient(
                  colors: [
                    Color(data.accentHex).withOpacity(0.15),
                    AppColors.surface
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  CustomPaint(
                    painter: _GeoPainter(color: accent),
                    size: Size.infinite,
                  ),
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: gradient,
                        boxShadow: [
                          BoxShadow(
                              color: accent.withOpacity(0.5),
                              blurRadius: 24,
                              spreadRadius: -4),
                        ],
                      ),
                      child: Icon(data.icon, color: Colors.white, size: 42),
                    ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1.05, 1.05),
                          duration: 2000.ms,
                          curve: Curves.easeInOut,
                        ),
                  ),
                  if (isSelected)
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          gradient: gradient,
                          boxShadow: [
                            BoxShadow(
                                color: accent.withOpacity(0.5), blurRadius: 12)
                          ],
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.check_rounded,
                              color: Colors.white, size: 12),
                          const SizedBox(width: 4),
                          Text('SELECTED',
                              style: AppTextStyles.labelSmall
                                  .copyWith(color: Colors.white, fontSize: 9)),
                        ]),
                      )
                          .animate()
                          .fadeIn(duration: 200.ms)
                          .scale(begin: const Offset(0.7, 0.7)),
                    ),
                ],
              ),
            ),

            // Info
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    ShaderMask(
                      blendMode: BlendMode.srcIn,
                      shaderCallback: (b) => gradient
                          .createShader(Rect.fromLTWH(0, 0, b.width, b.height)),
                      child: Text(data.label,
                          style: AppTextStyles.headlineMedium
                              .copyWith(color: Colors.white)),
                    ),
                    const Spacer(),
                    Text(data.tagline,
                        style: AppTextStyles.labelSmall.copyWith(fontSize: 10)),
                  ]),
                  const SizedBox(height: 8),
                  Text(data.description,
                      style: AppTextStyles.bodyMedium
                          .copyWith(height: 1.6, fontSize: 13)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: data.features
                        .map((f) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border:
                                    Border.all(color: accent.withOpacity(0.3)),
                                color: accent.withOpacity(0.06),
                              ),
                              child: Text(f,
                                  style: AppTextStyles.labelSmall
                                      .copyWith(color: accent, fontSize: 10)),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GeoPainter extends CustomPainter {
  const _GeoPainter({required this.color});
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color.withOpacity(0.07)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;
    for (int i = -5; i < 15; i++) {
      canvas.drawLine(
          Offset(i * 20.0, 0), Offset(i * 20.0 + size.height, size.height), p);
    }
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.2), 40,
        p..color = color.withOpacity(0.1));
  }

  @override
  bool shouldRepaint(_) => false;
}

class _StyleData {
  const _StyleData(
      {required this.id,
      required this.label,
      required this.tagline,
      required this.description,
      required this.icon,
      required this.gradient,
      required this.accentHex,
      required this.features});
  final String id;
  final String label;
  final String tagline;
  final String description;
  final IconData icon;
  final List<Color> gradient;
  final int accentHex;
  final List<String> features;
}
