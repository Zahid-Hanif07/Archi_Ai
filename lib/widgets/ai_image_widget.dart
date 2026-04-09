import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/constants.dart';

// ─────────────────────────────────────────────────────────────────────────────
// AiImageWidget
// Base64 encoded image display karta hai
// Real AI image ya placeholder dono handle karta hai
// ─────────────────────────────────────────────────────────────────────────────
class AiImageWidget extends StatelessWidget {
  const AiImageWidget({
    super.key,
    required this.base64Image,
    this.height = 200,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
  });

  final String base64Image;
  final double height;
  final double? width;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;

  @override
  Widget build(BuildContext context) {
    // Check if it's a real base64 image or placeholder
    final isPlaceholder =
        base64Image.startsWith('placeholder://') || base64Image.isEmpty;

    if (isPlaceholder) {
      return _buildPlaceholder();
    }

    try {
      final bytes = base64Decode(base64Image);
      return ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.zero,
        child: Image.memory(
          bytes,
          height: height,
          width: width ?? double.infinity,
          fit: fit,
          errorBuilder: (_, __, ___) => _buildPlaceholder(),
        ),
      ).animate().fadeIn(duration: 600.ms);
    } catch (_) {
      return _buildPlaceholder();
    }
  }

  Widget _buildPlaceholder() {
    return placeholder ??
        Container(
          height: height,
          width: width ?? double.infinity,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withOpacity(0.15),
                AppColors.surface,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.home_work_rounded,
                size: 60,
                color: AppColors.primary.withOpacity(0.5),
              ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1.05, 1.05),
                  duration: 2000.ms),
              const SizedBox(height: 8),
              Text(
                'AI Design Preview',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.primary.withOpacity(0.6),
                ),
              ),
            ],
          ),
        );
  }
}

// ─── Interior AI Image Widget ─────────────────────────────────────────────────
class InteriorAiImageWidget extends StatelessWidget {
  const InteriorAiImageWidget({
    super.key,
    required this.base64Image,
    this.height = 200,
    this.borderRadius,
  });

  final String base64Image;
  final double height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final isPlaceholder =
        base64Image.startsWith('placeholder://') || base64Image.isEmpty;

    if (isPlaceholder) {
      return _placeholder();
    }

    try {
      final bytes = base64Decode(base64Image);
      return ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.zero,
        child: Image.memory(
          bytes,
          height: height,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder(),
        ),
      ).animate().fadeIn(duration: 600.ms);
    } catch (_) {
      return _placeholder();
    }
  }

  Widget _placeholder() => Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          gradient: LinearGradient(
            colors: [
              const Color(0xFF00D4FF).withOpacity(0.15),
              AppColors.surface,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.weekend_rounded,
                    size: 60, color: const Color(0xFF00D4FF).withOpacity(0.5))
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1.05, 1.05),
                    duration: 2000.ms),
            const SizedBox(height: 8),
            Text('AI Interior Preview',
                style: AppTextStyles.labelSmall
                    .copyWith(color: const Color(0xFF00D4FF).withOpacity(0.6))),
          ],
        ),
      );
}
