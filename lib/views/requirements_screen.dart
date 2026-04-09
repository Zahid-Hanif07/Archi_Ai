import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/common_widgets.dart';

class RequirementsScreen extends StatefulWidget {
  const RequirementsScreen({super.key});

  @override
  State<RequirementsScreen> createState() => _RequirementsScreenState();
}

class _RequirementsScreenState extends State<RequirementsScreen> {
  int _floors = 1;
  int _rooms = 3;
  int _bathrooms = 2;
  bool _parking = true;
  bool _garden = false;
  bool _basement = false;
  bool _roofTop = false;

  final List<String> _selectedFeatures = [];

  static const List<Map<String, dynamic>> _extras = [
    {'label': 'Drawing Room', 'icon': Icons.weekend_outlined},
    {'label': 'Kitchen', 'icon': Icons.kitchen_outlined},
    {'label': 'Laundry', 'icon': Icons.local_laundry_service_outlined},
    {'label': 'Study Room', 'icon': Icons.menu_book_outlined},
    {'label': 'Prayer Room', 'icon': Icons.circle_outlined},
    {'label': 'Store Room', 'icon': Icons.inventory_outlined},
    {'label': 'Servant Qtrs', 'icon': Icons.house_outlined},
    {'label': 'Open Courtyard', 'icon': Icons.nature_people_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(title: 'Requirements', subtitle: 'Step 2 of 4'),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // Progress
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: StepProgressBar(currentStep: 1, totalSteps: 4),
              ),
            ),

            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AiBadge(label: 'SPACE PLANNING'),
                    const SizedBox(height: 12),
                    GlowText(
                      'Configure Your\nSpace',
                      style: AppTextStyles.displayMedium,
                      gradient: AppColors.primaryGradient,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tell our AI what you need — rooms, floors, and special features.',
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),

            // ── Core counters ─────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  children: [
                    StepperControl(
                      label: 'Number of Floors',
                      value: _floors,
                      icon: Icons.layers_outlined,
                      min: 1,
                      max: 5,
                      onIncrement: () => setState(() => _floors++),
                      onDecrement: () => setState(() => _floors--),
                    ),
                    const SizedBox(height: 12),
                    StepperControl(
                      label: 'Bedrooms',
                      value: _rooms,
                      icon: Icons.bed_outlined,
                      min: 1,
                      max: 10,
                      onIncrement: () => setState(() => _rooms++),
                      onDecrement: () => setState(() => _rooms--),
                    ),
                    const SizedBox(height: 12),
                    StepperControl(
                      label: 'Bathrooms',
                      value: _bathrooms,
                      icon: Icons.bathtub_outlined,
                      min: 1,
                      max: 8,
                      onIncrement: () => setState(() => _bathrooms++),
                      onDecrement: () => setState(() => _bathrooms--),
                    ),
                  ],
                ),
              ),
            ),

            // ── Toggle features ───────────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: SectionHeader(title: 'Special Features'),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Column(
                  children: [
                    _ToggleRow(
                      icon: Icons.directions_car_outlined,
                      label: 'Car Parking',
                      subtitle: 'Include covered parking area',
                      value: _parking,
                      onToggle: () => setState(() => _parking = !_parking),
                    ),
                    const SizedBox(height: 10),
                    _ToggleRow(
                      icon: Icons.park_outlined,
                      label: 'Garden / Lawn',
                      subtitle: 'Include an outdoor green space',
                      value: _garden,
                      onToggle: () => setState(() => _garden = !_garden),
                    ),
                    const SizedBox(height: 10),
                    _ToggleRow(
                      icon: Icons.arrow_downward_rounded,
                      label: 'Basement',
                      subtitle: 'Add underground floor',
                      value: _basement,
                      onToggle: () => setState(() => _basement = !_basement),
                    ),
                    const SizedBox(height: 10),
                    _ToggleRow(
                      icon: Icons.roofing_rounded,
                      label: 'Rooftop Area',
                      subtitle: 'Usable roof terrace',
                      value: _roofTop,
                      onToggle: () => setState(() => _roofTop = !_roofTop),
                    ),
                  ],
                ),
              ),
            ),

            // ── Extra rooms (chips) ───────────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: SectionHeader(
                  title: 'Additional Rooms',
                  subtitle: 'Select all that apply',
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _extras.map((e) {
                    final label = e['label'] as String;
                    final icon = e['icon'] as IconData;
                    final selected = _selectedFeatures.contains(label);
                    return PillButton(
                      label: label,
                      icon: icon,
                      isSelected: selected,
                      onTap: () => setState(() {
                        selected
                            ? _selectedFeatures.remove(label)
                            : _selectedFeatures.add(label);
                      }),
                    );
                  }).toList(),
                ),
              ),
            ),

            // ── Summary card ──────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
                child: GlassCard(
                  glowColor: AppColors.accent,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.summarize_outlined,
                              color: AppColors.accent, size: 20),
                          const SizedBox(width: 8),
                          Text('Summary',
                              style: AppTextStyles.titleLarge
                                  .copyWith(color: AppColors.accent)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _summaryItem('$_floors', 'Floors'),
                          _summaryItem('$_rooms', 'Rooms'),
                          _summaryItem('$_bathrooms', 'Baths'),
                          _summaryItem(
                            '${(_parking ? 1 : 0) + (_garden ? 1 : 0) + (_basement ? 1 : 0) + _selectedFeatures.length}',
                            'Extras',
                          ),
                        ],
                      ),
                    ],
                  ),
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
        child: PrimaryButton(
          label: 'Choose Design Style',
          onPressed: () =>
              Navigator.pushNamed(context, AppRoutes.styleSelection),
          icon: Icons.arrow_forward_rounded,
        ),
      ),
    );
  }

  Widget _summaryItem(String value, String label) {
    return Column(
      children: [
        Text(value,
            style:
                AppTextStyles.headlineLarge.copyWith(color: AppColors.accent)),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.labelSmall),
      ],
    );
  }
}

// ─── Toggle row widget ────────────────────────────────────────────────────────
class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onToggle,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final bool value;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: AppRadius.card,
        border: Border.all(
          color:
              value ? AppColors.primary.withOpacity(0.5) : AppColors.cardBorder,
          width: 1.0,
        ),
        color: value
            ? AppColors.primary.withOpacity(0.06)
            : AppColors.surfaceLight,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: value ? AppColors.primaryGradient : null,
              color: value ? null : AppColors.surface,
            ),
            child: Icon(icon,
                color: value ? Colors.white : AppColors.textMuted, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: AppTextStyles.titleLarge.copyWith(fontSize: 15)),
                Text(subtitle,
                    style: AppTextStyles.bodyMedium.copyWith(fontSize: 12)),
              ],
            ),
          ),
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 52,
              height: 28,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                gradient: value ? AppColors.primaryGradient : null,
                color: value ? null : AppColors.surface,
                border: Border.all(
                  color: value ? Colors.transparent : AppColors.cardBorder,
                  width: 1.0,
                ),
                boxShadow: value ? AppShadows.primaryGlow : null,
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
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
