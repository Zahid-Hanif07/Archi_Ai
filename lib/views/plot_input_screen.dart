import 'package:arch_ai_app/controllers/location_controller.dart';
import 'package:arch_ai_app/routes/navigation_provider.dart';
import 'package:arch_ai_app/views/map/select_location_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/common_widgets.dart';

class PlotInputScreen extends StatefulWidget {
  const PlotInputScreen({super.key});

  @override
  State<PlotInputScreen> createState() => _PlotInputScreenState();
}

class _PlotInputScreenState extends State<PlotInputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _sizeCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();

  String? _selectedPlotType;
  String? _selectedUnit;

  // Stored from map picker
  double? _selectedLat;
  double? _selectedLng;
  bool _locationFromMap = false;

  static const _plotTypes = [
    'Corner Plot',
    'Center Plot',
    'End Plot',
    'Irregular'
  ];
  static const _units = ['Marla', 'Kanal', 'Sq. Ft.', 'Sq. Yard', 'Sq. Meter'];

  @override
  void dispose() {
    _sizeCtrl.dispose();
    _locationCtrl.dispose();
    super.dispose();
  }

  void _proceed() {
    if (_formKey.currentState?.validate() ?? false) {
      // Store in provider
      context.read<NavigationProvider>().setPlotDetails(
            size: _sizeCtrl.text,
            type: _selectedPlotType,
            location: _locationCtrl.text,
          );
      Navigator.pushNamed(context, AppRoutes.requirements);
    }
  }

  // ── Open map picker ─────────────────────────────────────────────────────────
  Future<void> _openMapPicker() async {
    final result = await Navigator.push<SelectedLocation>(
      context,
      MaterialPageRoute(builder: (_) => const SelectLocationScreen()),
    );

    if (result != null && mounted) {
      setState(() {
        _locationCtrl.text = result.address;
        _selectedLat = result.latLng.latitude;
        _selectedLng = result.latLng.longitude;
        _locationFromMap = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
        title: 'Plot Details',
        subtitle: 'Step 1 of 4',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Form(
          key: _formKey,
          child: CustomScrollView(
            slivers: [
              // Progress
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24, 20, 24, 0),
                  child: StepProgressBar(currentStep: 0, totalSteps: 4),
                ),
              ),

              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AiBadge(label: 'PLOT CONFIGURATION'),
                      const SizedBox(height: 12),
                      GlowText(
                        'Tell us about\nyour plot',
                        style: AppTextStyles.displayMedium,
                        gradient: AppColors.primaryGradient,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'This helps our AI understand your land to design the perfect layout.',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),

              // Form fields
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Plot size + unit ────────────────────────────────
                      Text(
                        'PLOT SIZE',
                        style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.accent, letterSpacing: 2),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: _buildInput(
                              controller: _sizeCtrl,
                              hint: 'e.g. 5, 10, 20',
                              prefix: Icons.straighten_rounded,
                              keyboard: TextInputType.number,
                              validator: (v) =>
                                  (v?.isEmpty ?? true) ? 'Required' : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: _buildDropdown(
                              value: _selectedUnit,
                              items: _units,
                              hint: 'Unit',
                              onChanged: (v) =>
                                  setState(() => _selectedUnit = v),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // ── Plot type ───────────────────────────────────────
                      Text(
                        'PLOT TYPE',
                        style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.accent, letterSpacing: 2),
                      ),
                      const SizedBox(height: 12),
                      _buildPlotTypeGrid(),

                      const SizedBox(height: 24),

                      // ── Location ────────────────────────────────────────
                      GlassInputField(
                        label: 'Location / Address',
                        hint: 'e.g. DHA Phase 6, Lahore',
                        controller: _locationCtrl,
                        prefixIcon: Icons.location_on_outlined,
                        suffixIcon: _locationFromMap
                            ? const Icon(Icons.check_circle_rounded,
                                color: AppColors.success, size: 20)
                            : null,
                      ),

                      const SizedBox(height: 24),

                      // ── Map placeholder ─────────────────────────────────
                      _buildMapPickerCard(),

                      // ── Lat/Lng display (after picking) ───────────────
                      if (_locationFromMap && _selectedLat != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: _buildLatLngCard(),
                        ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // ── Bottom action ────────────────────────────────────────────────────
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  // ── Map picker card ─────────────────────────────────────────────────────────
  Widget _buildMapPickerCard() {
    return GestureDetector(
      onTap: _openMapPicker,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: _locationFromMap ? 130 : 160,
        decoration: BoxDecoration(
          borderRadius: AppRadius.card,
          border: Border.all(
            color: _locationFromMap
                ? AppColors.primary.withOpacity(0.5)
                : AppColors.accent.withOpacity(0.3),
            width: _locationFromMap ? 1.5 : 1.0,
          ),
          gradient: LinearGradient(
            colors: _locationFromMap
                ? [AppColors.primary.withOpacity(0.08), AppColors.surface]
                : [AppColors.accent.withOpacity(0.04), AppColors.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: _locationFromMap ? AppShadows.primaryGlow : null,
        ),
        child: Stack(
          children: [
            // Dot grid background
            ClipRRect(
              borderRadius: AppRadius.card,
              child: CustomPaint(
                painter: _DotGridPainter(
                  color:
                      _locationFromMap ? AppColors.primary : AppColors.accent,
                ),
                size: Size.infinite,
              ),
            ),

            // Content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient:
                          _locationFromMap ? AppColors.primaryGradient : null,
                      color: _locationFromMap
                          ? null
                          : AppColors.accent.withOpacity(0.1),
                      border: _locationFromMap
                          ? null
                          : Border.all(
                              color: AppColors.accent.withOpacity(0.3)),
                      boxShadow:
                          _locationFromMap ? AppShadows.primaryGlow : null,
                    ),
                    child: Icon(
                      _locationFromMap
                          ? Icons.pin_drop_rounded
                          : Icons.map_outlined,
                      color: _locationFromMap ? Colors.white : AppColors.accent,
                      size: 28,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    _locationFromMap
                        ? 'Location Selected ✓'
                        : 'Tap to select on map',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: _locationFromMap
                          ? AppColors.primaryLight
                          : AppColors.accent,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  if (_locationFromMap)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        'Tap to change location',
                        style: AppTextStyles.labelSmall.copyWith(fontSize: 10),
                      ),
                    ),
                ],
              ),
            ),

            // Corner badge
            if (!_locationFromMap)
              Positioned(
                top: 10,
                right: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColors.accent.withOpacity(0.12),
                    border:
                        Border.all(color: AppColors.accent.withOpacity(0.3)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.explore_outlined,
                        color: AppColors.accent, size: 10),
                    const SizedBox(width: 4),
                    Text('AI MAPS',
                        style: AppTextStyles.labelSmall
                            .copyWith(color: AppColors.accent, fontSize: 9)),
                  ]),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ── Lat/Lng info card ───────────────────────────────────────────────────────
  Widget _buildLatLngCard() {
    return GlassCard(
      glowColor: AppColors.success,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.success.withOpacity(0.12),
              border: Border.all(color: AppColors.success.withOpacity(0.3)),
            ),
            child: const Icon(Icons.gps_fixed_rounded,
                color: AppColors.success, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('GPS Coordinates Captured',
                    style: AppTextStyles.labelSmall
                        .copyWith(color: AppColors.success, letterSpacing: 1)),
                const SizedBox(height: 3),
                Text(
                  'Lat: ${_selectedLat!.toStringAsFixed(6)}  '
                  'Lng: ${_selectedLng!.toStringAsFixed(6)}',
                  style: AppTextStyles.bodyMedium.copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => setState(() {
              _locationFromMap = false;
              _selectedLat = null;
              _selectedLng = null;
              _locationCtrl.clear();
            }),
            child: const Icon(Icons.close_rounded,
                color: AppColors.textMuted, size: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    IconData? prefix,
    TextInputType? keyboard,
    String? Function(String?)? validator,
  }) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: AppRadius.input,
        border: Border.all(color: AppColors.cardBorder),
        color: AppColors.surfaceLight,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        validator: validator,
        style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimary),
        cursorColor: AppColors.accent,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
              AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
          prefixIcon: prefix != null
              ? Icon(prefix, color: AppColors.textMuted, size: 20)
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: AppRadius.input,
        border: Border.all(color: AppColors.cardBorder),
        color: AppColors.surfaceLight,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Text(hint,
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.textMuted)),
          ),
          dropdownColor: AppColors.surfaceLight,
          iconSize: 20,
          iconEnabledColor: AppColors.textMuted,
          isExpanded: true,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          items: items
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e,
                        style: AppTextStyles.bodyLarge
                            .copyWith(color: AppColors.textPrimary)),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildPlotTypeGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 2.4,
      children: _plotTypes.map((type) {
        final selected = _selectedPlotType == type;
        return GestureDetector(
          onTap: () => setState(() => _selectedPlotType = type),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              borderRadius: AppRadius.card,
              gradient: selected ? AppColors.primaryGradient : null,
              color: selected ? null : AppColors.surfaceLight,
              border: Border.all(
                color: selected ? Colors.transparent : AppColors.cardBorder,
                width: 1.0,
              ),
              boxShadow: selected ? AppShadows.primaryGlow : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _plotTypeIcon(type),
                  size: 18,
                  color: selected ? Colors.white : AppColors.textMuted,
                ),
                const SizedBox(width: 8),
                Text(
                  type,
                  style: AppTextStyles.labelLarge.copyWith(
                    fontSize: 13,
                    color: selected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  IconData _plotTypeIcon(String type) {
    switch (type) {
      case 'Corner Plot':
        return Icons.crop_din_rounded;
      case 'Center Plot':
        return Icons.select_all_rounded;
      case 'End Plot':
        return Icons.last_page_rounded;
      default:
        return Icons.pentagon_outlined;
    }
  }

  // Widget _buildMapPlaceholder() {
  //   return GlassCard(
  //     padding: EdgeInsets.zero,
  //     height: 160,
  //     glowColor: AppColors.accent,
  //     child: Stack(
  //       children: [
  //         // Grid dots
  //         Container(
  //           decoration: BoxDecoration(
  //             borderRadius: AppRadius.card,
  //             gradient: LinearGradient(
  //               colors: [AppColors.accent.withOpacity(0.04), AppColors.surface],
  //               begin: Alignment.topLeft,
  //               end: Alignment.bottomRight,
  //             ),
  //           ),
  //           child: CustomPaint(
  //             painter: _DotGridPainter(),
  //             size: Size.infinite,
  //           ),
  //         ),
  //         Center(
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Container(
  //                 padding: const EdgeInsets.all(12),
  //                 decoration: BoxDecoration(
  //                   shape: BoxShape.circle,
  //                   color: AppColors.accent.withOpacity(0.1),
  //                   border:
  //                       Border.all(color: AppColors.accent.withOpacity(0.3)),
  //                 ),
  //                 child: const Icon(Icons.map_outlined,
  //                     color: AppColors.accent, size: 28),
  //               ),
  //               const SizedBox(height: 8),
  //               Text('Tap to select on map',
  //                   style: AppTextStyles.bodyMedium
  //                       .copyWith(color: AppColors.accent, fontSize: 13)),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildBottomBar() {
    return Container(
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
        label: 'Continue to Requirements',
        onPressed: _proceed,
        icon: Icons.arrow_forward_rounded,
      ),
    );
  }
}

// ─── Dot grid painter ─────────────────────────────────────────────────────────
class _DotGridPainter extends CustomPainter {
  final Color color;

  const _DotGridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    const step = 20.0;
    for (double x = step; x < size.width; x += step) {
      for (double y = step; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotGridPainter oldDelegate) =>
      oldDelegate.color != color;
}
