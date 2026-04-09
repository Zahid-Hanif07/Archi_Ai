import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/common_widgets.dart';

class DesignDetailScreen extends StatefulWidget {
  const DesignDetailScreen({super.key, required this.designIndex});
  final int designIndex;

  @override
  State<DesignDetailScreen> createState() => _DesignDetailScreenState();
}

class _DesignDetailScreenState extends State<DesignDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _saved = false;
  int _selectedView = 0;

  static const List<_DesignData> _designs = [
    _DesignData(
      title: 'Vision Alpha',
      style: 'Modern',
      matchScore: 97,
      gradient: [Color(0xFF6C3AFF), Color(0xFF2D1B8E)],
      accentHex: 0xFF6C3AFF,
      description:
          'Vision Alpha is a contemporary architectural masterpiece that perfectly blends functionality with modern aesthetics. The design features sweeping horizontal lines, expansive glass facades, and a two-story open-plan layout that maximizes natural light.',
      specs: [
        {'label': 'Total Area', 'value': '2,400 sq ft'},
        {'label': 'Plot Size', 'value': '5 Marla'},
        {'label': 'Floors', 'value': '2'},
        {'label': 'Bedrooms', 'value': '4'},
        {'label': 'Bathrooms', 'value': '3'},
        {'label': 'Parking', 'value': '2 Cars'},
        {'label': 'Style', 'value': 'Modern'},
        {'label': 'Est. Cost', 'value': 'PKR 2.4 Cr'},
      ],
      rooms: [
        'Master Bedroom',
        'Bedroom 2',
        'Bedroom 3',
        'Bedroom 4',
        'Drawing Room',
        'Kitchen',
        'Dining',
        'Lounge'
      ],
    ),
    _DesignData(
      title: 'Vision Beta',
      style: 'Modern',
      matchScore: 94,
      gradient: [Color(0xFF00D4FF), Color(0xFF005F80)],
      accentHex: 0xFF00D4FF,
      description:
          'Vision Beta takes a more restrained approach while maintaining a premium feel. Clean concrete surfaces, strategic window placement, and a flowing single-floor layout create a serene living environment.',
      specs: [
        {'label': 'Total Area', 'value': '2,200 sq ft'},
        {'label': 'Plot Size', 'value': '5 Marla'},
        {'label': 'Floors', 'value': '2'},
        {'label': 'Bedrooms', 'value': '4'},
        {'label': 'Bathrooms', 'value': '2'},
        {'label': 'Parking', 'value': '1 Car'},
        {'label': 'Style', 'value': 'Modern'},
        {'label': 'Est. Cost', 'value': 'PKR 2.1 Cr'},
      ],
      rooms: [
        'Master Bedroom',
        'Bedroom 2',
        'Bedroom 3',
        'Bedroom 4',
        'Drawing Room',
        'Kitchen',
        'Lounge'
      ],
    ),
    _DesignData(
      title: 'Vision Gamma',
      style: 'Modern',
      matchScore: 89,
      gradient: [Color(0xFFBB00FF), Color(0xFF500080)],
      accentHex: 0xFFBB00FF,
      description:
          'Vision Gamma is the boldest of the three — a sculptural statement home with dramatic cantilevers, dramatic rooflines, and an expressive relationship between solid and void.',
      specs: [
        {'label': 'Total Area', 'value': '2,100 sq ft'},
        {'label': 'Plot Size', 'value': '5 Marla'},
        {'label': 'Floors', 'value': '2'},
        {'label': 'Bedrooms', 'value': '3'},
        {'label': 'Bathrooms', 'value': '2'},
        {'label': 'Parking', 'value': '2 Cars'},
        {'label': 'Style', 'value': 'Modern'},
        {'label': 'Est. Cost', 'value': 'PKR 2.0 Cr'},
      ],
      rooms: [
        'Master Bedroom',
        'Bedroom 2',
        'Bedroom 3',
        'Drawing Room',
        'Kitchen',
        'Dining'
      ],
    ),
  ];

  static const List<String> _views = [
    'Front',
    'Side',
    'Rear',
    'Floor Plan',
    '3D View'
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  _DesignData get _current =>
      _designs[widget.designIndex.clamp(0, _designs.length - 1)];

  @override
  Widget build(BuildContext context) {
    final design = _current;
    final gradient = LinearGradient(colors: design.gradient);
    final accent = Color(design.accentHex);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Hero image sliver ──────────────────────────────────────
            SliverAppBar(
              backgroundColor: Colors.transparent,
              expandedHeight: 320,
              pinned: true,
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.all(8),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.5),
                      border: Border.all(color: Colors.white.withOpacity(0.15)),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 18),
                  ),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: GestureDetector(
                    onTap: () => setState(() => _saved = !_saved),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withOpacity(0.5),
                        border:
                            Border.all(color: Colors.white.withOpacity(0.15)),
                      ),
                      child: Icon(
                        _saved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: _saved ? accent : Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 12, 8),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.5),
                      border: Border.all(color: Colors.white.withOpacity(0.15)),
                    ),
                    child: const Icon(Icons.share_outlined,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    // Gradient background
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(design.accentHex).withOpacity(0.25),
                            AppColors.surface,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    // Decorative geometry
                    CustomPaint(
                      painter: _BlueprintPainter(color: accent),
                      size: Size.infinite,
                    ),
                    // House illustration
                    Center(
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (b) => gradient.createShader(
                          Rect.fromLTWH(0, 0, b.width, b.height),
                        ),
                        child: const Icon(Icons.home_work_rounded,
                            size: 120, color: Colors.white),
                      ),
                    ),
                    // Match score overlay
                    Positioned(
                      bottom: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          gradient: gradient,
                          boxShadow: [
                            BoxShadow(
                                color: accent.withOpacity(0.5), blurRadius: 16),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.bolt_rounded,
                                color: Colors.white, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              '${design.matchScore}% AI Match',
                              style: AppTextStyles.labelSmall
                                  .copyWith(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── View selector ───────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(_views.length, (i) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: PillButton(
                          label: _views[i],
                          isSelected: _selectedView == i,
                          onTap: () => setState(() => _selectedView = i),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),

            // ── Title + description ─────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GlowText(
                                design.title,
                                style: AppTextStyles.displayMedium,
                                gradient: gradient,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${design.style} Architecture · ${design.specs[2]['value']} Floors',
                                style: AppTextStyles.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        GlassCard(
                          glowColor: accent,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          child: Column(
                            children: [
                              Text(
                                '${design.matchScore}%',
                                style: AppTextStyles.headlineLarge
                                    .copyWith(color: accent),
                              ),
                              Text('Match', style: AppTextStyles.labelSmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      design.description,
                      style: AppTextStyles.bodyLarge.copyWith(height: 1.8),
                    ),
                  ],
                ),
              ),
            ),

            // ── Specs grid ──────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Specifications'),
                    const SizedBox(height: 16),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 2.2,
                      children: design.specs
                          .map((s) => _SpecTile(
                                label: s['label']!,
                                value: s['value']!,
                                accent: accent,
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ── Room list ───────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Included Rooms'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: design.rooms
                          .map((r) => GlowContainer(
                                glowColor: accent,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 8),
                                borderRadius: BorderRadius.circular(100),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.room_outlined,
                                        size: 14, color: accent),
                                    const SizedBox(width: 6),
                                    Text(r,
                                        style:
                                            AppTextStyles.labelLarge.copyWith(
                                          fontSize: 12,
                                          color: accent,
                                        )),
                                  ],
                                ),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ── Action buttons ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 60),
                child: Column(
                  children: [
                    PrimaryButton(
                      label: 'Download Design',
                      gradient: gradient,
                      icon: Icons.download_rounded,
                      shadows: [
                        BoxShadow(
                          color: accent.withOpacity(0.5),
                          blurRadius: 24,
                          spreadRadius: -4,
                          offset: const Offset(0, 8),
                        ),
                      ],
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlineButton(
                            label: 'Save Design',
                            icon: Icons.bookmark_add_outlined,
                            onPressed: () => setState(() => _saved = true),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlineButton(
                            label: 'Regenerate',
                            icon: Icons.refresh_rounded,
                            borderColor: accent,
                            textColor: accent,
                            onPressed: () => Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.generating,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    OutlineButton(
                      label: 'Customize This Design',
                      icon: Icons.tune_rounded,
                      onPressed: () {},
                      borderColor: AppColors.primary,
                      textColor: AppColors.primaryLight,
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

// ─── Spec tile ────────────────────────────────────────────────────────────────
class _SpecTile extends StatelessWidget {
  const _SpecTile(
      {required this.label, required this.value, required this.accent});
  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.cardBorder),
        color: AppColors.surfaceLight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: AppTextStyles.labelSmall),
          const SizedBox(height: 4),
          Text(value,
              style: AppTextStyles.titleLarge
                  .copyWith(color: accent, fontSize: 15)),
        ],
      ),
    );
  }
}

// ─── Blueprint background painter ────────────────────────────────────────────
class _BlueprintPainter extends CustomPainter {
  const _BlueprintPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final light = Paint()
      ..color = color.withOpacity(0.06)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    final bold = Paint()
      ..color = color.withOpacity(0.12)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const sm = 20.0;
    const lg = 100.0;

    for (double x = 0; x <= size.width; x += sm) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), light);
    }
    for (double y = 0; y <= size.height; y += sm) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), light);
    }
    for (double x = 0; x <= size.width; x += lg) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), bold);
    }
    for (double y = 0; y <= size.height; y += lg) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), bold);
    }
  }

  @override
  bool shouldRepaint(_BlueprintPainter old) => old.color != color;
}

// ─── Data model ───────────────────────────────────────────────────────────────
class _DesignData {
  const _DesignData({
    required this.title,
    required this.style,
    required this.matchScore,
    required this.gradient,
    required this.accentHex,
    required this.description,
    required this.specs,
    required this.rooms,
  });

  final String title;
  final String style;
  final int matchScore;
  final List<Color> gradient;
  final int accentHex;
  final String description;
  final List<Map<String, String>> specs;
  final List<String> rooms;
}
