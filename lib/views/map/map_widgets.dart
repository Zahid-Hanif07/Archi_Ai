import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../controllers/location_controller.dart';

// ─────────────────────────────────────────────────────────────────────────────
// map_widgets.dart — Sab StatelessWidget
// Sara state LocationController (Provider) mein hai
// ─────────────────────────────────────────────────────────────────────────────

// ─── Search Bar ───────────────────────────────────────────────────────────────
// StatelessWidget — TextEditingController + FocusNode controller mein hain
class MapSearchBar extends StatelessWidget {
  const MapSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocationController>();

    return Column(
      children: [
        // ── Search Input ────────────────────────────────────────────────
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            color: AppColors.surface,
            border: Border.all(
              color: AppColors.primary.withOpacity(0.4),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: -4,
              ),
              BoxShadow(
                color: AppColors.primary.withOpacity(0.12),
                blurRadius: 24,
                spreadRadius: -6,
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 14),

              // ── Back / clear button ─────────────────────────────────
              GestureDetector(
                onTap: () {
                  if (loc.searchQuery.isNotEmpty) {
                    context.read<LocationController>().clearSearch();
                  } else {
                    Navigator.pop(context);
                  }
                },
                child: Icon(
                  loc.searchQuery.isNotEmpty
                      ? Icons.arrow_back_rounded
                      : Icons.arrow_back_ios_new_rounded,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
              ),

              const SizedBox(width: 10),

              // ── TextField — controller controller mein hai ──────────
              Expanded(
                child: TextField(
                  controller: loc.searchTextController,
                  focusNode: loc.searchFocusNode,
                  style: AppTextStyles.bodyLarge
                      .copyWith(color: AppColors.textPrimary),
                  cursorColor: AppColors.accent,
                  onChanged: (v) =>
                      context.read<LocationController>().onSearchChanged(v),
                  decoration: InputDecoration(
                    hintText: 'Search location (DHA Lahore, Karachi...)',
                    hintStyle: AppTextStyles.bodyMedium
                        .copyWith(color: AppColors.textMuted),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),

              // ── Right icon ──────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: loc.isSearching
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(AppColors.accent),
                        ),
                      )
                    : loc.searchQuery.isNotEmpty
                        ? GestureDetector(
                            onTap: () => context
                                .read<LocationController>()
                                .clearSearch(),
                            child: const Icon(Icons.close_rounded,
                                color: AppColors.textMuted, size: 18),
                          )
                        : Icon(Icons.search_rounded,
                            color: AppColors.accent.withOpacity(0.7), size: 20),
              ),
            ],
          ),
        ),

        // ── Suggestions Dropdown ─────────────────────────────────────────
        if (loc.showSuggestions && loc.suggestions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            constraints: const BoxConstraints(maxHeight: 300),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.primary.withOpacity(0.25)),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 24,
                    spreadRadius: -4),
              ],
            ),
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(vertical: 6),
              itemCount: loc.suggestions.length,
              separatorBuilder: (_, __) => const Divider(
                color: AppColors.divider,
                height: 1,
                thickness: 1,
                indent: 52,
                endIndent: 12,
              ),
              itemBuilder: (ctx, i) {
                final s = loc.suggestions[i];
                return InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  onTap: () =>
                      context.read<LocationController>().selectSuggestion(s),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        // Icon
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            color: AppColors.primary.withOpacity(0.12),
                            border: Border.all(
                                color: AppColors.primary.withOpacity(0.25)),
                          ),
                          child: const Icon(
                            Icons.location_on_outlined,
                            color: AppColors.primary,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Text
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.shortName,
                                style: AppTextStyles.bodyLarge.copyWith(
                                    color: AppColors.textPrimary, fontSize: 13),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                s.displayName,
                                style: AppTextStyles.bodyMedium
                                    .copyWith(fontSize: 11),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.north_west_rounded,
                            color: AppColors.textMuted, size: 14),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

// ─── Bottom Location Confirm Card ─────────────────────────────────────────────
class MapLocationCard extends StatelessWidget {
  const MapLocationCard({super.key, required this.onConfirm});
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocationController>();
    if (!loc.hasSelection) return const SizedBox.shrink();

    final sel = loc.selected!;
    final lat = sel.latLng.latitude.toStringAsFixed(5);
    final lng = sel.latLng.longitude.toStringAsFixed(5);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border:
            Border.all(color: AppColors.primary.withOpacity(0.4), width: 1.2),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.6),
              blurRadius: 24,
              spreadRadius: -4),
          BoxShadow(
              color: AppColors.primary.withOpacity(0.15),
              blurRadius: 32,
              spreadRadius: -8),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Address ────────────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: AppColors.primaryGradient,
                  boxShadow: AppShadows.primaryGlow,
                ),
                child: const Icon(Icons.location_on_rounded,
                    color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sel.shortAddress,
                      style: AppTextStyles.titleLarge.copyWith(fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      sel.address,
                      style: AppTextStyles.bodyMedium.copyWith(fontSize: 11),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Lat/Lng + Clear ─────────────────────────────────────────────
          Row(
            children: [
              _CoordChip(label: 'LAT', value: lat),
              const SizedBox(width: 8),
              _CoordChip(label: 'LNG', value: lng),
              const Spacer(),
              GestureDetector(
                onTap: () =>
                    context.read<LocationController>().clearSelection(),
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.error.withOpacity(0.1),
                    border:
                        Border.all(color: AppColors.error.withOpacity(0.35)),
                  ),
                  child: const Icon(Icons.close_rounded,
                      color: AppColors.error, size: 14),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ── Confirm Button ──────────────────────────────────────────────
          PrimaryButton(
            label: 'Confirm This Location',
            height: 50,
            icon: Icons.check_circle_outline_rounded,
            onPressed: onConfirm,
          ),
        ],
      ),
    );
  }
}

// ─── Coordinate Chip ──────────────────────────────────────────────────────────
class _CoordChip extends StatelessWidget {
  const _CoordChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: AppColors.accent.withOpacity(0.08),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
              style: AppTextStyles.labelSmall
                  .copyWith(color: AppColors.accent, fontSize: 9)),
          const SizedBox(width: 4),
          Text(value,
              style: AppTextStyles.labelSmall.copyWith(
                color: AppColors.textPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              )),
        ],
      ),
    );
  }
}

// ─── Current Location Button ──────────────────────────────────────────────────
class CurrentLocationButton extends StatelessWidget {
  const CurrentLocationButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading =
        context.select<LocationController, bool>((l) => l.isLoadingLoc);

    return GestureDetector(
      onTap: isLoading
          ? null
          : () => context.read<LocationController>().getCurrentLocation(),
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.surface,
          border:
              Border.all(color: AppColors.accent.withOpacity(0.5), width: 1.2),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 16,
                spreadRadius: -4),
            BoxShadow(
                color: AppColors.accent.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: -6),
          ],
        ),
        child: isLoading
            ? const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
                  ),
                ),
              )
            : const Icon(Icons.my_location_rounded,
                color: AppColors.accent, size: 22),
      ),
    );
  }
}

// ─── Zoom In Button ───────────────────────────────────────────────────────────
class ZoomInButton extends StatelessWidget {
  const ZoomInButton({super.key});

  @override
  Widget build(BuildContext context) {
    return _MapControlBtn(
      icon: Icons.add_rounded,
      onTap: () => context.read<LocationController>().zoomIn(),
    );
  }
}

// ─── Zoom Out Button ──────────────────────────────────────────────────────────
class ZoomOutButton extends StatelessWidget {
  const ZoomOutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return _MapControlBtn(
      icon: Icons.remove_rounded,
      onTap: () => context.read<LocationController>().zoomOut(),
    );
  }
}

// ─── Map Control Button Base ──────────────────────────────────────────────────
class _MapControlBtn extends StatelessWidget {
  const _MapControlBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.surface,
          border: Border.all(color: AppColors.cardBorder, width: 1),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 10,
                spreadRadius: -4),
          ],
        ),
        child: Icon(icon, color: AppColors.textSecondary, size: 20),
      ),
    );
  }
}

// ─── Map Loading Overlay ──────────────────────────────────────────────────────
class MapLoadingOverlay extends StatelessWidget {
  const MapLoadingOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading =
        context.select<LocationController, bool>((l) => l.isLoadingLoc);
    if (!isLoading) return const SizedBox.shrink();

    return Container(
      color: Colors.black.withOpacity(0.35),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            boxShadow: AppShadows.cardShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
              const SizedBox(width: 14),
              Text('Locating...',
                  style: AppTextStyles.bodyLarge
                      .copyWith(color: AppColors.textPrimary)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Custom Marker Widget ─────────────────────────────────────────────────────
class CustomMapMarker extends StatelessWidget {
  const CustomMapMarker({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.7),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
          ),
          child: const Icon(
            Icons.location_on_rounded,
            color: Colors.white,
            size: 26,
          ),
        ),
        Container(
          width: 3,
          height: 14,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withOpacity(0.4),
            boxShadow: [
              BoxShadow(
                  color: AppColors.primary.withOpacity(0.5),
                  blurRadius: 6,
                  spreadRadius: 2),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Center Crosshair ─────────────────────────────────────────────────────────
class CenterCrosshair extends StatelessWidget {
  const CenterCrosshair({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              width: 2, height: 22, color: AppColors.accent.withOpacity(0.6)),
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accent, width: 2),
              boxShadow: [
                BoxShadow(
                    color: AppColors.accent.withOpacity(0.6), blurRadius: 10),
              ],
            ),
          ),
          Container(
              width: 2, height: 22, color: AppColors.accent.withOpacity(0.6)),
        ],
      ),
    );
  }
}

// ─── Tap Hint Banner ──────────────────────────────────────────────────────────
class TapHintBanner extends StatelessWidget {
  const TapHintBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: AppColors.surface.withOpacity(0.92),
          border: Border.all(color: AppColors.accent.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 12),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.touch_app_rounded,
                color: AppColors.accent, size: 16),
            const SizedBox(width: 8),
            Text(
              'Map par tap karo — location pin hogi',
              style: AppTextStyles.bodyMedium
                  .copyWith(fontSize: 12, color: AppColors.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── OSM Attribution ──────────────────────────────────────────────────────────
class OsmAttribution extends StatelessWidget {
  const OsmAttribution({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.8),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '© OpenStreetMap contributors',
        style: AppTextStyles.labelSmall.copyWith(fontSize: 8),
      ),
    );
  }
}

// ─── Error Snackbar Helper ────────────────────────────────────────────────────
void showMapError(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(children: [
        const Icon(Icons.error_outline, color: Colors.white, size: 16),
        const SizedBox(width: 8),
        Expanded(
          child: Text(message,
              style: AppTextStyles.bodyMedium
                  .copyWith(color: Colors.white, fontSize: 13)),
        ),
      ]),
      backgroundColor: AppColors.error,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 3),
    ),
  );
}
