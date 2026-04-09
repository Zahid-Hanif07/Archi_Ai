import 'package:flutter/material.dart';
import '../utils/constants.dart';

// ─── Gradient / Glow Text ─────────────────────────────────────────────────────
class GlowText extends StatelessWidget {
  const GlowText(
    this.text, {
    super.key,
    this.style,
    this.gradient,
    this.textAlign,
    this.glowColor,
    this.glowBlur = 16.0,
  });

  final String text;
  final TextStyle? style;
  final Gradient? gradient;
  final TextAlign? textAlign;
  final Color? glowColor;
  final double glowBlur;

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? AppTextStyles.displayMedium;
    final usedGradient = gradient ?? AppColors.primaryGradient;

    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => usedGradient
          .createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child: Text(
        text,
        style: baseStyle.copyWith(color: Colors.white),
        textAlign: textAlign ?? TextAlign.start,
      ),
    );
  }
}

// ─── Section Header ───────────────────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.padding,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(title, style: AppTextStyles.headlineMedium),
              ),
              if (actionLabel != null)
                GestureDetector(
                  onTap: onAction,
                  child: Text(
                    actionLabel!,
                    style: AppTextStyles.accent.copyWith(fontSize: 13),
                  ),
                ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle!, style: AppTextStyles.bodyMedium),
          ],
        ],
      ),
    );
  }
}

// ─── Custom Input Field ───────────────────────────────────────────────────────
class GlassInputField extends StatelessWidget {
  const GlassInputField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.obscureText = false,
    this.readOnly = false,
    this.onTap,
  });

  final String label;
  final String? hint;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppTextStyles.labelSmall
              .copyWith(color: AppColors.accent, letterSpacing: 2),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.input,
            border: Border.all(color: AppColors.cardBorder, width: 1.0),
            color: AppColors.surfaceLight,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.06),
                blurRadius: 12,
                spreadRadius: -2,
              ),
            ],
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            readOnly: readOnly,
            onTap: onTap,
            onChanged: onChanged,
            validator: validator,
            style:
                AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimary),
            cursorColor: AppColors.accent,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle:
                  AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
              prefixIcon: prefixIcon != null
                  ? Icon(prefixIcon, color: AppColors.textMuted, size: 20)
                  : null,
              suffixIcon: suffixIcon,
              filled: false,
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Stepper Number Control ───────────────────────────────────────────────────
class StepperControl extends StatelessWidget {
  const StepperControl({
    super.key,
    required this.label,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
    this.icon,
    this.min = 0,
    this.max = 20,
  });

  final String label;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final IconData? icon;
  final int min;
  final int max;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.cardBorder, width: 1.0),
        color: AppColors.surfaceLight,
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: AppColors.accent, size: 20),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(label,
                style: AppTextStyles.bodyLarge
                    .copyWith(color: AppColors.textPrimary)),
          ),
          _controlButton(
            icon: Icons.remove,
            onTap: value > min ? onDecrement : null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              value.toString(),
              style: AppTextStyles.headlineMedium
                  .copyWith(color: AppColors.accent),
            ),
          ),
          _controlButton(
            icon: Icons.add,
            onTap: value < max ? onIncrement : null,
          ),
        ],
      ),
    );
  }

  Widget _controlButton({required IconData icon, VoidCallback? onTap}) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: active ? AppColors.primaryGradient : null,
          color: active ? null : AppColors.surface,
          boxShadow: active ? AppShadows.primaryGlow : null,
        ),
        child: Icon(icon,
            color: active ? Colors.white : AppColors.textMuted, size: 16),
      ),
    );
  }
}

// ─── AI Status Badge ─────────────────────────────────────────────────────────
class AiBadge extends StatelessWidget {
  const AiBadge({super.key, this.label = 'AI POWERED'});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.accent.withOpacity(0.5), width: 1),
        gradient: LinearGradient(
          colors: [
            AppColors.accent.withOpacity(0.12),
            AppColors.primary.withOpacity(0.08),
          ],
        ),
        boxShadow: [
          BoxShadow(
              color: AppColors.accent.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: -4),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accent,
              boxShadow: [
                BoxShadow(
                    color: AppColors.accent.withOpacity(0.8), blurRadius: 6)
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.labelSmall
                .copyWith(color: AppColors.accent, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

// ─── App Bar Widget ───────────────────────────────────────────────────────────
class ArchiAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ArchiAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.showBack = true,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final bool showBack;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.background, AppColors.background.withOpacity(0.9)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        border: const Border(
            bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              if (showBack) ...[
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.cardBorder, width: 1),
                      color: AppColors.surfaceLight,
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: AppColors.textPrimary, size: 16),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title, style: AppTextStyles.titleLarge),
                    if (subtitle != null)
                      Text(subtitle!,
                          style:
                              AppTextStyles.bodyMedium.copyWith(fontSize: 12)),
                  ],
                ),
              ),
              if (actions != null) ...actions!,
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Progress Step Indicator ─────────────────────────────────────────────────
class StepProgressBar extends StatelessWidget {
  const StepProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (i) {
        final done = i < currentStep;
        final active = i == currentStep;
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            height: 3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: done || active ? AppColors.primaryGradient : null,
              color: done || active ? null : AppColors.cardBorder,
              boxShadow: done || active ? AppShadows.accentGlow : null,
            ),
          ),
        );
      }),
    );
  }
}
