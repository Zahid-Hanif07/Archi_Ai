import 'package:flutter/material.dart';
import 'dart:ui';
import '../utils/constants.dart';

/// A glassmorphic card with subtle border glow and blur.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.glowColor,
    this.blurSigma = 12.0,
    this.opacity = 0.06,
    this.borderOpacity = 0.12,
    this.shadows,
    this.height,
    this.width,
    this.gradient,
    this.onTap,
  });

  final Widget  child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final Color?  glowColor;
  final double  blurSigma;
  final double  opacity;
  final double  borderOpacity;
  final List<BoxShadow>? shadows;
  final double? height;
  final double? width;
  final Gradient? gradient;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppRadius.card;
    final glow   = glowColor ?? AppColors.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width:  width,
        margin: margin,
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: shadows ?? AppShadows.cardShadow,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
            child: Container(
              padding: padding ?? AppSpacing.cardPadding,
              decoration: BoxDecoration(
                gradient: gradient ??
                    LinearGradient(
                      colors: [
                        Colors.white.withOpacity(opacity),
                        Colors.white.withOpacity(opacity * 0.4),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                borderRadius: radius,
                border: Border.all(
                  color: glow.withOpacity(borderOpacity),
                  width: 1.0,
                ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Glowing neon container — use for highlighted sections.
class GlowContainer extends StatelessWidget {
  const GlowContainer({
    super.key,
    required this.child,
    this.glowColor,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
  });

  final Widget  child;
  final Color?  glowColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final glow   = glowColor ?? AppColors.accent;
    final radius = borderRadius ?? BorderRadius.circular(AppRadius.md);

    return Container(
      width:  width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: glow.withOpacity(0.5), width: 1.0),
        boxShadow: [
          BoxShadow(color: glow.withOpacity(0.25), blurRadius: 16, spreadRadius: -4),
        ],
        gradient: LinearGradient(
          colors: [glow.withOpacity(0.08), glow.withOpacity(0.03)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: child,
    );
  }
}
