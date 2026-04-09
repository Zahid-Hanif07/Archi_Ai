import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../controllers/location_controller.dart';
import '../../widgets/common_widgets.dart';
import 'map_widgets.dart';

class SelectLocationScreen extends StatelessWidget {
  const SelectLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LocationController(),
      child: const _SelectLocationBody(),
    );
  }
}

class _SelectLocationBody extends StatelessWidget {
  const _SelectLocationBody();

  void _onConfirm(BuildContext context) {
    final loc = context.read<LocationController>();
    if (!loc.hasSelection) return;

    // Return the selected location to previous screen
    Navigator.pop(context, loc.selected);
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocationController>();

    // Show error if any
    if (loc.errorMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showMapError(context, loc.errorMessage!);
        context.read<LocationController>().clearError();
      });
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── Google Map ───────────────────────────────────────────────
          _MapView(onConfirm: () => _onConfirm(context)),

          // ── Top safe area: search bar ────────────────────────────────
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _TopOverlay(),
          ),

          // ── Right: Zoom + Location buttons ────────────────────────────
          const _RightControls(),

          // ── Bottom: Confirm Card ───────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _BottomArea(onConfirm: () => _onConfirm(context)),
          ),

          // ── Center crosshair (jab koi selection nahi) ─────────────────
          if (!loc.hasSelection) const Center(child: CenterCrosshair()),

          // ── Hint banner ────────────────────────────────────────────────
          if (!loc.hasSelection)
            const Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: TapHintBanner(),
            ),

          // ── Loading overlay ──────────────────────────────────────────
          const MapLoadingOverlay(),

          // ── OSM Attribution (OSM license mein zaruri hai) ──────────────
          const Positioned(
            bottom: 8,
            left: 8,
            child: OsmAttribution(),
          ),
        ],
      ),
    );
  }
}

// ─── Map View — StatelessWidget ───────────────────────────────────────────────
class _MapView extends StatelessWidget {
  const _MapView({required this.onConfirm});
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocationController>();

    return FlutterMap(
      // MapController controller mein hai — StatelessWidget mein nahi!
      mapController: loc.mapController,
      options: MapOptions(
        initialCenter: LocationController.kDefaultCenter,
        initialZoom: LocationController.kDefaultZoom,
        minZoom: 3.0,
        maxZoom: 18.0,
        onTap: (tapPos, latLng) {
          context.read<LocationController>().hideSuggestions();
          context.read<LocationController>().onMapTap(latLng);
        },
      ),
      children: [
        // ── Dark CartoDB tile layer ──────────────────────────────────────
        TileLayer(
          urlTemplate:
              'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
          subdomains: const ['a', 'b', 'c', 'd'],
          userAgentPackageName: 'com.archiai.app',
          maxZoom: 20,
        ),

        // ── Marker layer ─────────────────────────────────────────────────
        if (loc.markerPosition != null)
          MarkerLayer(
            markers: [
              Marker(
                point: loc.markerPosition!,
                width: 60,
                height: 70,
                child: const CustomMapMarker(),
              ),
            ],
          ),
      ],
    );
  }
}

// ─── Top overlay: back + search bar ──────────────────────────────────────────
class _TopOverlay extends StatelessWidget {
  const _TopOverlay();

  @override
  Widget build(BuildContext context) {
    final hasLoc =
        context.select<LocationController, bool>((l) => l.hasSelection);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.background,
            AppColors.background.withOpacity(0.9),
            Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 0.72, 1],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
          child: Column(
            children: [
              // ── Header row ──────────────────────────────────────────
              Row(
                children: [
                  const AiBadge(label: 'SELECT LOCATION'),
                  const Spacer(),
                  if (hasLoc) _LocationSetBadge(),
                ],
              ),
              const SizedBox(height: 10),
              // ── Search bar ──────────────────────────────────────────
              const MapSearchBar(),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Location Set Badge — StatelessWidget ────────────────────────────────────
class _LocationSetBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        gradient: AppColors.primaryGradient,
        boxShadow: AppShadows.primaryGlow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_rounded, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text('Location Set',
              style: AppTextStyles.labelSmall.copyWith(color: Colors.white)),
        ],
      ),
    );
  }
}

// ─── Right Controls — StatelessWidget ────────────────────────────────────────
class _RightControls extends StatelessWidget {
  const _RightControls();

  @override
  Widget build(BuildContext context) {
    final hasSelection =
        context.select<LocationController, bool>((l) => l.hasSelection);

    return Positioned(
      right: 16,
      bottom: hasSelection ? 240 : 110,
      child: const Column(
        children: [
          CurrentLocationButton(),
          SizedBox(height: 10),
          ZoomInButton(),
          SizedBox(height: 8),
          ZoomOutButton(),
        ],
      ),
    );
  }
}

// ─── Bottom area ──────────────────────────────────────────────────────────────
class _BottomArea extends StatelessWidget {
  const _BottomArea({required this.onConfirm});
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.transparent, AppColors.background.withOpacity(0.97)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 20),
          MapLocationCard(onConfirm: onConfirm),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
        ],
      ),
    );
  }
}

// // ─── Center crosshair ─────────────────────────────────────────────────────────
// class _CenterCrosshair extends StatelessWidget {
//   const _CenterCrosshair();

//   @override
//   Widget build(BuildContext context) {
//     return IgnorePointer(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 2,
//             height: 24,
//             color: AppColors.accent.withOpacity(0.5),
//           ),
//           Container(
//             width: 14,
//             height: 14,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: AppColors.accent, width: 2),
//               boxShadow: [
//                 BoxShadow(
//                     color: AppColors.accent.withOpacity(0.5), blurRadius: 10),
//               ],
//             ),
//           ),
//           Container(
//             width: 2,
//             height: 24,
//             color: AppColors.accent.withOpacity(0.5),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Tap hint banner ──────────────────────────────────────────────────────────
// class _TapHintBanner extends StatelessWidget {
//   const _TapHintBanner();

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(100),
//           color: AppColors.surface.withOpacity(0.92),
//           border: Border.all(color: AppColors.accent.withOpacity(0.3)),
//           boxShadow: [
//             BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 12),
//           ],
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(Icons.touch_app_rounded, color: AppColors.accent, size: 16),
//             const SizedBox(width: 8),
//             Text(
//               'Tap anywhere on map to pin location',
//               style: AppTextStyles.bodyMedium
//                   .copyWith(fontSize: 12, color: AppColors.textPrimary),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── Map style toggle button (satellite / normal) ────────────────────────────
// class _MapStyleToggle extends StatefulWidget {
//   @override
//   State<_MapStyleToggle> createState() => _MapStyleToggleState();
// }

// class _MapStyleToggleState extends State<_MapStyleToggle> {
//   bool _satellite = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         setState(() => _satellite = !_satellite);
//         // Note: MapType is read by GoogleMap widget through state
//         // For now this is a visual toggle only —
//         // full implementation would require a ValueNotifier
//       },
//       child: Container(
//         width: 52,
//         height: 52,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: AppColors.surface,
//           border: Border.all(
//             color: _satellite
//                 ? AppColors.primary.withOpacity(0.5)
//                 : AppColors.cardBorder,
//             width: 1.2,
//           ),
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.5),
//                 blurRadius: 12,
//                 spreadRadius: -4),
//           ],
//         ),
//         child: Icon(
//           _satellite ? Icons.map_rounded : Icons.satellite_alt_rounded,
//           color: _satellite ? AppColors.primary : AppColors.textMuted,
//           size: 22,
//         ),
//       ),
//     );
//   }
// }

// // ─── Location counter badge ───────────────────────────────────────────────────
// class _LocationCounterBadge extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final hasLoc =
//         context.select<LocationController, bool>((l) => l.hasSelection);
//     if (!hasLoc) return const SizedBox.shrink();

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(100),
//         gradient: AppColors.primaryGradient,
//         boxShadow: AppShadows.primaryGlow,
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Icon(Icons.check_rounded, color: Colors.white, size: 12),
//           const SizedBox(width: 4),
//           Text('Location Set',
//               style: AppTextStyles.labelSmall.copyWith(color: Colors.white)),
//         ],
//       ),
//     );
//   }
// }
