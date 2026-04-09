import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/common_widgets.dart';
import '../../routes/navigation_provider.dart';

class PhotoUploadScreen extends StatelessWidget {
  const PhotoUploadScreen({super.key});

  // ImagePicker instance
  static final _picker = ImagePicker();

  // Upload image from camera or gallery
  static Future<void> _pickImage(
      BuildContext context, ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1080,
        maxHeight: 1080,
      );
      if (image != null && context.mounted) {
        context.read<NavigationProvider>().setUploadedImage(image.path);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Image pick nahi hui: $e'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();
    final imagePath = prov.uploadedImagePath;
    final roomType = prov.selectedRoomType ?? 'Room';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ArchiAppBar(
        title: 'Upload Room Photo',
        subtitle: 'Step 2 of 3 — $roomType',
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // Progress
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: const StepProgressBar(currentStep: 1, totalSteps: 3)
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
                    AiBadge(label: '$roomType KI PHOTO'.toUpperCase())
                        .animate(delay: 100.ms)
                        .fadeIn(duration: 400.ms)
                        .scale(begin: const Offset(0.7, 0.7)),
                    const SizedBox(height: 12),
                    GlowText(
                      imagePath != null
                          ? 'Photo\nUpload Hui! ✓'
                          : 'Apni Room ki\nPhoto Lo',
                      style: AppTextStyles.displayMedium,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                      ),
                    )
                        .animate(delay: 150.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    const SizedBox(height: 8),
                    Text(
                      imagePath != null
                          ? 'Zabardast! AI teri photo se design banayega.'
                          : 'Camera ya Gallery se photo lo — AI usi room ko redesign karega.',
                      style: AppTextStyles.bodyMedium,
                    ).animate(delay: 250.ms).fadeIn(duration: 400.ms),
                  ],
                ),
              ),
            ),

            // Image preview OR upload area
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: imagePath != null
                    ? _ImagePreview(
                        imagePath: imagePath,
                        onRemove: () => context
                            .read<NavigationProvider>()
                            .setUploadedImage(''),
                      ).animate().fadeIn(duration: 500.ms).scale(
                        begin: const Offset(0.9, 0.9),
                        curve: Curves.easeOutBack)
                    : _UploadArea(
                        roomType: roomType,
                        onCamera: () => _pickImage(context, ImageSource.camera),
                        onGallery: () =>
                            _pickImage(context, ImageSource.gallery),
                      )
                        .animate(delay: 350.ms)
                        .fadeIn(duration: 500.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
              ),
            ),

            // Tips section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: _PhotoTipsCard()
                    .animate(delay: 500.ms)
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
              ),
            ),

            // If image uploaded — show change option
            if (imagePath != null && imagePath.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                  child: Row(children: [
                    Expanded(
                      child: OutlineButton(
                        label: 'Camera se lo',
                        icon: Icons.camera_alt_outlined,
                        onPressed: () =>
                            _pickImage(context, ImageSource.camera),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlineButton(
                        label: 'Gallery se lo',
                        icon: Icons.photo_library_outlined,
                        onPressed: () =>
                            _pickImage(context, ImageSource.gallery),
                        borderColor: AppColors.accent,
                        textColor: AppColors.accent,
                      ),
                    ),
                  ]).animate(delay: 400.ms).fadeIn(duration: 400.ms),
                ),
              ),

            const SliverToBoxAdapter(child: SizedBox(height: 40)),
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
          label: (imagePath != null && imagePath.isNotEmpty)
              ? 'Choose Interior Style'
              : 'Upload Photo First',
          onPressed: (imagePath != null && imagePath.isNotEmpty)
              ? () => Navigator.pushNamed(context, AppRoutes.interiorStyle)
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
          icon: Icons.palette_outlined,
        ),
      ),
    );
  }
}

// ─── Image Preview ────────────────────────────────────────────────────────────
class _ImagePreview extends StatelessWidget {
  const _ImagePreview({required this.imagePath, required this.onRemove});
  final String imagePath;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 280,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: AppColors.success.withOpacity(0.5),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.success.withOpacity(0.2),
                blurRadius: 24,
                spreadRadius: -4,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            child: imagePath.isNotEmpty
                ? Image.file(File(imagePath), fit: BoxFit.cover)
                : Container(
                    color: AppColors.surfaceLight,
                    child: const Center(
                      child: Icon(Icons.image_rounded,
                          color: AppColors.textMuted, size: 60),
                    ),
                  ),
          ),
        ),

        // Success badge
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: AppColors.success.withOpacity(0.9),
              boxShadow: [
                BoxShadow(
                    color: AppColors.success.withOpacity(0.4), blurRadius: 12),
              ],
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.check_circle_rounded,
                  color: Colors.white, size: 14),
              const SizedBox(width: 4),
              Text('Photo Ready!',
                  style:
                      AppTextStyles.labelSmall.copyWith(color: Colors.white)),
            ]),
          )
              .animate()
              .fadeIn(duration: 300.ms)
              .scale(begin: const Offset(0.7, 0.7)),
        ),

        // Remove button
        Positioned(
          top: 12,
          right: 12,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(0.6),
                border: Border.all(color: AppColors.error.withOpacity(0.5)),
              ),
              child: const Icon(Icons.close_rounded,
                  color: Colors.white, size: 16),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Upload Area ──────────────────────────────────────────────────────────────
class _UploadArea extends StatelessWidget {
  const _UploadArea(
      {required this.roomType,
      required this.onCamera,
      required this.onGallery});
  final String roomType;
  final VoidCallback onCamera;
  final VoidCallback onGallery;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Dashed upload box
        Container(
          height: 220,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: const Color(0xFF00D4FF).withOpacity(0.4),
              width: 1.5,
              // Note: Dashed border effect via BoxDecoration
            ),
            gradient: LinearGradient(
              colors: [
                const Color(0xFF00D4FF).withOpacity(0.05),
                AppColors.surface,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00D4FF).withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: const Icon(Icons.camera_alt_rounded,
                    color: Colors.white, size: 34),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1.05, 1.05),
                  duration: 2000.ms,
                  curve: Curves.easeInOut),
              const SizedBox(height: 16),
              Text('$roomType ki photo upload karo',
                  style: AppTextStyles.titleLarge.copyWith(fontSize: 15),
                  textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text('Camera ya Gallery se lo',
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: const Color(0xFF00D4FF), fontSize: 13)),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Two buttons
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: onCamera,
                child: Container(
                  height: 64,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00D4FF), Color(0xFF6C3AFF)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00D4FF).withOpacity(0.4),
                        blurRadius: 16,
                        spreadRadius: -4,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.camera_alt_rounded,
                          color: Colors.white, size: 24),
                      const SizedBox(height: 4),
                      Text('Camera',
                          style: AppTextStyles.labelLarge
                              .copyWith(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: GestureDetector(
                onTap: onGallery,
                child: Container(
                  height: 64,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(
                        color: const Color(0xFF00D4FF).withOpacity(0.5)),
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF00D4FF).withOpacity(0.1),
                        AppColors.surface,
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.photo_library_rounded,
                          color: Color(0xFF00D4FF), size: 24),
                      const SizedBox(height: 4),
                      Text('Gallery',
                          style: AppTextStyles.labelLarge.copyWith(
                              color: const Color(0xFF00D4FF), fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Photo Tips Card ─────────────────────────────────────────────────────────
class _PhotoTipsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tips = [
      '📸 Poora room frame mein aana chahiye',
      '💡 Achi lighting mein photo lo',
      '📐 Seedhi angle se photo lo',
      '🚫 Blurry ya dark photo mat lo',
    ];

    return GlassCard(
      glowColor: const Color(0xFF00D4FF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.lightbulb_outline,
                color: Color(0xFF00D4FF), size: 18),
            const SizedBox(width: 8),
            Text('Better Photo = Better Design',
                style: AppTextStyles.titleLarge
                    .copyWith(color: const Color(0xFF00D4FF), fontSize: 14)),
          ]),
          const SizedBox(height: 12),
          ...tips.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(t,
                    style: AppTextStyles.bodyMedium.copyWith(fontSize: 13)),
              )),
        ],
      ),
    );
  }
}
