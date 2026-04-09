import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/navigation_provider.dart';

class RoomTypeSelectScreen extends StatelessWidget {
  const RoomTypeSelectScreen({super.key});

  static const List<_RoomData> _rooms = [
    _RoomData(
        type: 'TV Lounge',
        icon: Icons.weekend_rounded,
        color: Color(0xFF6C3AFF),
        desc: 'Entertainment & family gathering space'),
    _RoomData(
        type: 'Bedroom',
        icon: Icons.bed_rounded,
        color: Color(0xFF00D4FF),
        desc: 'Your personal relaxation sanctuary'),
    _RoomData(
        type: 'Kitchen',
        icon: Icons.kitchen_rounded,
        color: Color(0xFF00E5A0),
        desc: 'Cooking & dining area'),
    _RoomData(
        type: 'Bathroom',
        icon: Icons.bathtub_rounded,
        color: Color(0xFFBB00FF),
        desc: 'Washroom & grooming space'),
    _RoomData(
        type: 'Living Room',
        icon: Icons.chair_rounded,
        color: Color(0xFFFFD700),
        desc: 'Main social gathering area'),
    _RoomData(
        type: 'Home Office',
        icon: Icons.computer_rounded,
        color: Color(0xFFFF6B00),
        desc: 'Work from home setup'),
    _RoomData(
        type: 'Kids Room',
        icon: Icons.child_care_rounded,
        color: Color(0xFFFF69B4),
        desc: 'Playful & creative space for kids'),
    _RoomData(
        type: 'Dining Room',
        icon: Icons.restaurant_rounded,
        color: Color(0xFF8A9BC5),
        desc: 'Formal dining & meals'),
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
        title: 'Select Room Type',
        subtitle: 'Step 1 of 3',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // Progress
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: const StepProgressBar(currentStep: 0, totalSteps: 3)
                    .animate()
                    .fadeIn(duration: 400.ms),
              ),
            ),

            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AiBadge(label: 'ROOM SELECTION')
                        .animate(delay: 100.ms)
                        .fadeIn(duration: 400.ms)
                        .scale(begin: const Offset(0.7, 0.7)),
                    const SizedBox(height: 12),
                    GlowText(
                      'Which Room\nto Design?',
                      style: AppTextStyles.displayMedium,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                      ),
                    )
                        .animate(delay: 150.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    const SizedBox(height: 8),
                    Text('Select the room you want AI to redesign.',
                            style: AppTextStyles.bodyMedium)
                        .animate(delay: 250.ms)
                        .fadeIn(duration: 400.ms),
                  ],
                ),
              ),
            ),

            // Room grid
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) {
                    final room = _rooms[i];
                    final selected = prov.selectedRoomType == room.type;
                    return _RoomCard(
                      room: room,
                      selected: selected,
                      onTap: () => context
                          .read<NavigationProvider>()
                          .setRoomType(room.type),
                    )
                        .animate(delay: Duration(milliseconds: 300 + i * 80))
                        .fadeIn(duration: 400.ms)
                        .scale(
                            begin: const Offset(0.8, 0.8),
                            curve: Curves.easeOutBack);
                  },
                  childCount: _rooms.length,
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
          label: prov.selectedRoomType != null
              ? 'Upload Room Photo'
              : 'Select a Room First',
          onPressed: prov.selectedRoomType != null
              ? () => Navigator.pushNamed(context, AppRoutes.photoUpload)
              : null,
          gradient: const LinearGradient(
            colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
          ),
          shadows: [
            BoxShadow(
              color: const Color(0xFF00D4FF).withOpacity(0.4),
              blurRadius: 20,
              spreadRadius: -4,
              offset: const Offset(0, 6),
            ),
          ],
          icon: Icons.camera_alt_outlined,
        )
            .animate()
            .fadeIn(duration: 300.ms)
            .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard(
      {required this.room, required this.selected, required this.onTap});
  final _RoomData room;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 250.ms,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
            color:
                selected ? room.color.withOpacity(0.8) : AppColors.cardBorder,
            width: selected ? 1.5 : 1.0,
          ),
          gradient: selected
              ? LinearGradient(
                  colors: [room.color.withOpacity(0.15), AppColors.surface],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [AppColors.surfaceLight, AppColors.surface],
                ),
          boxShadow: selected
              ? [
                  BoxShadow(
                      color: room.color.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: -4)
                ]
              : AppShadows.cardShadow,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Room icon
                  AnimatedContainer(
                    duration: 250.ms,
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: selected
                          ? LinearGradient(
                              colors: [room.color, room.color.withOpacity(0.6)],
                            )
                          : null,
                      color: selected ? null : room.color.withOpacity(0.12),
                      border: Border.all(
                          color: room.color.withOpacity(selected ? 0 : 0.3)),
                      boxShadow: selected
                          ? [
                              BoxShadow(
                                  color: room.color.withOpacity(0.5),
                                  blurRadius: 12)
                            ]
                          : null,
                    ),
                    child: Icon(
                      room.icon,
                      color: selected ? Colors.white : room.color,
                      size: 22,
                    ),
                  ),
                  const Spacer(),
                  // Selected check
                  if (selected)
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [room.color, room.color.withOpacity(0.7)],
                        ),
                      ),
                      child: const Icon(Icons.check_rounded,
                          color: Colors.white, size: 14),
                    ).animate().scale(
                        begin: const Offset(0.0, 0.0),
                        curve: Curves.elasticOut),
                ],
              ),
              const Spacer(),
              Text(
                room.type,
                style: AppTextStyles.titleLarge.copyWith(
                  color: selected ? room.color : AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                room.desc,
                style: AppTextStyles.bodyMedium.copyWith(fontSize: 11),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoomData {
  const _RoomData(
      {required this.type,
      required this.icon,
      required this.color,
      required this.desc});
  final String type;
  final IconData icon;
  final Color color;
  final String desc;
}
