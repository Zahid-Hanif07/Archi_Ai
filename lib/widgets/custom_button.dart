import 'package:flutter/material.dart';
import '../utils/constants.dart';

// ─── Primary Gradient Button ──────────────────────────────────────────────────
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.width,
    this.height = 56.0,
    this.isLoading = false,
    this.gradient,
    this.shadows,
  });

  final String   label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double?  width;
  final double   height;
  final bool     isLoading;
  final Gradient? gradient;
  final List<BoxShadow>? shadows;

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        gradient:     gradient ?? AppColors.primaryGradient,
        borderRadius: AppRadius.button,
        boxShadow:    shadows  ?? AppShadows.glowButton,
      ),
      child: Material(
        color:        Colors.transparent,
        borderRadius: AppRadius.button,
        child: InkWell(
          onTap:        isLoading ? null : onPressed,
          borderRadius: AppRadius.button,
          splashColor:  Colors.white.withOpacity(0.1),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, color: Colors.white, size: 20),
                        const SizedBox(width: 10),
                      ],
                      Text(
                        label.toUpperCase(),
                        style: AppTextStyles.labelLarge.copyWith(
                          color: Colors.white,
                          letterSpacing: 1.5,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ─── Outline / Ghost Button ───────────────────────────────────────────────────
class OutlineButton extends StatelessWidget {
  const OutlineButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.width,
    this.height = 52.0,
    this.borderColor,
    this.textColor,
  });

  final String   label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double?  width;
  final double   height;
  final Color?   borderColor;
  final Color?   textColor;

  @override
  Widget build(BuildContext context) {
    final border = borderColor ?? AppColors.primary;
    final text   = textColor  ?? AppColors.primaryLight;

    return Container(
      width:  width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        borderRadius: AppRadius.button,
        border: Border.all(color: border.withOpacity(0.7), width: 1.5),
        boxShadow: [
          BoxShadow(color: border.withOpacity(0.15), blurRadius: 16, spreadRadius: -4),
        ],
      ),
      child: Material(
        color:        Colors.transparent,
        borderRadius: AppRadius.button,
        child: InkWell(
          onTap:        onPressed,
          borderRadius: AppRadius.button,
          splashColor:  border.withOpacity(0.1),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: text, size: 20),
                  const SizedBox(width: 8),
                ],
                Text(
                  label.toUpperCase(),
                  style: AppTextStyles.labelLarge.copyWith(
                    color: text,
                    letterSpacing: 1.5,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Icon Action Button ────────────────────────────────────────────────────────
class IconActionButton extends StatelessWidget {
  const IconActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.glowColor,
    this.size = 56,
  });

  final IconData icon;
  final String   label;
  final VoidCallback onPressed;
  final Color?   glowColor;
  final double   size;

  @override
  Widget build(BuildContext context) {
    final glow = glowColor ?? AppColors.accent;

    return GestureDetector(
      onTap: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width:  size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: glow.withOpacity(0.5), width: 1.0),
              boxShadow: [
                BoxShadow(color: glow.withOpacity(0.3), blurRadius: 18, spreadRadius: -4),
              ],
              gradient: LinearGradient(
                colors: [glow.withOpacity(0.15), glow.withOpacity(0.05)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(icon, color: glow, size: 24),
          ),
          const SizedBox(height: 6),
          Text(label, style: AppTextStyles.labelSmall.copyWith(color: glow)),
        ],
      ),
    );
  }
}

// ─── Pill / Chip Button ────────────────────────────────────────────────────────
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.icon,
  });

  final String   label;
  final bool     isSelected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          gradient: isSelected ? AppColors.primaryGradient : null,
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : AppColors.cardBorder,
            width: 1.0,
          ),
          boxShadow: isSelected ? AppShadows.primaryGlow : null,
          color: isSelected ? null : AppColors.surfaceLight,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size:  16,
                color: isSelected ? Colors.white : AppColors.textMuted,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: AppTextStyles.labelLarge.copyWith(
                fontSize: 13,
                color:    isSelected ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
