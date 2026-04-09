import 'package:arch_ai_app/routes/navigation_provider.dart';
import 'package:arch_ai_app/utils/constants.dart';
import 'package:arch_ai_app/widgets/common_widgets.dart';
import 'package:arch_ai_app/widgets/custom_button.dart';
import 'package:arch_ai_app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DesignPreferencesScreen extends StatelessWidget {
  const DesignPreferencesScreen({super.key});

  static const List<String> _styles = [
    'Modern',
    'Luxury',
    'Minimal',
    'Colonial'
  ];
  static const List<String> _units = [
    'Marla',
    'Kanal',
    'Sq. Ft.',
    'Sq. Yard',
    'Sq. Meter'
  ];
  static const List<String> _languages = ['English', 'Urdu', 'Arabic', 'Hindi'];
  static const List<String> _currencies = ['PKR', 'USD', 'AED', 'SAR', 'GBP'];
  static const List<String> _qualities = ['Draft', 'Normal', 'High', 'Ultra'];
  static const List<Color> _qualColors = [
    AppColors.textMuted,
    AppColors.textSecondary,
    AppColors.accent,
    AppColors.neonPurple,
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
        title: 'Design Preferences',
        subtitle: 'Customize your AI experience',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Default Style ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'Default Design Style',
                      subtitle: 'Auto-selected when you start a new design',
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _styles
                          .map((s) => PillButton(
                                label: s,
                                isSelected: prov.prefStyle == s,
                                onTap: () => context
                                    .read<NavigationProvider>()
                                    .setDesignPref(style: s),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ── Measurement unit ───────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'Measurement Unit',
                      subtitle: 'Default unit for plot size inputs',
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _units
                          .map((u) => PillButton(
                                label: u,
                                isSelected: prov.prefUnit == u,
                                onTap: () => context
                                    .read<NavigationProvider>()
                                    .setDesignPref(unit: u),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ── Language & Currency ────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _DropSection(
                        title: 'Language',
                        items: _languages,
                        selected: prov.prefLanguage,
                        onSelect: (v) => context
                            .read<NavigationProvider>()
                            .setDesignPref(language: v),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _DropSection(
                        title: 'Currency',
                        items: _currencies,
                        selected: prov.prefCurrency,
                        onSelect: (v) => context
                            .read<NavigationProvider>()
                            .setDesignPref(currency: v),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Render quality ─────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'Render Quality',
                      subtitle: 'Higher quality takes longer to generate',
                    ),
                    const SizedBox(height: 16),
                    GlassCard(
                      child: Column(
                        children: List.generate(_qualities.length, (i) {
                          final selected = prov.prefQuality == i;
                          return GestureDetector(
                            onTap: () => context
                                .read<NavigationProvider>()
                                .setDesignPref(quality: i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: AppRadius.card,
                                gradient:
                                    selected ? AppColors.primaryGradient : null,
                                color: selected ? null : AppColors.surface,
                                border: Border.all(
                                  color: selected
                                      ? Colors.transparent
                                      : AppColors.cardBorder,
                                ),
                                boxShadow:
                                    selected ? AppShadows.primaryGlow : null,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selected
                                          ? Colors.white
                                          : _qualColors[i],
                                      boxShadow: [
                                        BoxShadow(
                                          color:
                                              _qualColors[i].withOpacity(0.6),
                                          blurRadius: 8,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _qualities[i],
                                      style: AppTextStyles.titleLarge.copyWith(
                                        fontSize: 14,
                                        color: selected
                                            ? Colors.white
                                            : AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    _qualityDesc(i),
                                    style: AppTextStyles.labelSmall.copyWith(
                                      color: selected
                                          ? Colors.white70
                                          : AppColors.textMuted,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Toggle preferences ─────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: SectionHeader(title: 'Display & Saving'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(children: [
                    _PrefToggleRow(
                      icon: Icons.grid_view_rounded,
                      color: AppColors.accent,
                      title: 'Grid View',
                      subtitle: 'Show designs in grid layout by default',
                      value: prov.prefGridView,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .setDesignPref(gridView: !prov.prefGridView),
                    ),
                    const Divider(
                        color: AppColors.divider,
                        thickness: 1,
                        height: 1,
                        indent: 56,
                        endIndent: 16),
                    _PrefToggleRow(
                      icon: Icons.save_outlined,
                      color: AppColors.primary,
                      title: 'Auto-Save Designs',
                      subtitle: 'Automatically save every generated design',
                      value: prov.prefAutoSave,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .setDesignPref(autoSave: !prov.prefAutoSave),
                    ),
                    const Divider(
                        color: AppColors.divider,
                        thickness: 1,
                        height: 1,
                        indent: 56,
                        endIndent: 16),
                    _PrefToggleRow(
                      icon: Icons.hd_rounded,
                      color: AppColors.neonPurple,
                      title: 'HD Rendering',
                      subtitle: 'Use high-definition output when available',
                      value: prov.prefHdRender,
                      onToggle: () => context
                          .read<NavigationProvider>()
                          .setDesignPref(hdRender: !prov.prefHdRender),
                    ),
                  ]),
                ),
              ),
            ),

            // ── Reset to defaults ──────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
                child: OutlineButton(
                  label: 'Reset to Defaults',
                  icon: Icons.restore_rounded,
                  onPressed: () {
                    context.read<NavigationProvider>().setDesignPref(
                          style: 'Modern',
                          unit: 'Marla',
                          language: 'English',
                          currency: 'PKR',
                          gridView: false,
                          autoSave: true,
                          hdRender: true,
                          quality: 2,
                        );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _qualityDesc(int i) {
    const desc = [
      'Fast • Low detail',
      'Balanced',
      'Crisp • 1080p',
      'Ultra • 4K'
    ];
    return desc[i];
  }
}

// ─── Dropdown selector section ────────────────────────────────────────────────
class _DropSection extends StatelessWidget {
  const _DropSection({
    required this.title,
    required this.items,
    required this.selected,
    required this.onSelect,
  });
  final String title;
  final List<String> items;
  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: AppTextStyles.labelSmall
              .copyWith(color: AppColors.accent, letterSpacing: 2),
        ),
        const SizedBox(height: 8),
        Container(
          height: 52,
          decoration: BoxDecoration(
            borderRadius: AppRadius.input,
            border: Border.all(color: AppColors.cardBorder),
            color: AppColors.surfaceLight,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selected,
              dropdownColor: AppColors.surfaceLight,
              isExpanded: true,
              iconSize: 18,
              iconEnabledColor: AppColors.textMuted,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              style: AppTextStyles.bodyLarge
                  .copyWith(color: AppColors.textPrimary),
              items: items
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e,
                            style: AppTextStyles.bodyMedium
                                .copyWith(color: AppColors.textPrimary)),
                      ))
                  .toList(),
              onChanged: (v) {
                if (v != null) onSelect(v);
              },
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Preference toggle row ────────────────────────────────────────────────────
class _PrefToggleRow extends StatelessWidget {
  const _PrefToggleRow({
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
