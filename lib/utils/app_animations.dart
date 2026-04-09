import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

// ─────────────────────────────────────────────────────────────────────────────
// app_animations.dart
// Sab animation constants + reusable extension methods yahan hain
// flutter_animate use karta hai — StatelessWidget ke saath kaam karta hai
// ─────────────────────────────────────────────────────────────────────────────

// ─── Durations ────────────────────────────────────────────────────────────────
class AppDurations {
  AppDurations._();
  static const Duration fast    = Duration(milliseconds: 250);
  static const Duration normal  = Duration(milliseconds: 400);
  static const Duration medium  = Duration(milliseconds: 600);
  static const Duration slow    = Duration(milliseconds: 800);
  static const Duration xslow   = Duration(milliseconds: 1000);
  static const Duration stagger = Duration(milliseconds: 100);
}

// ─── Curves ───────────────────────────────────────────────────────────────────
class AppCurves {
  AppCurves._();
  static const Curve enter  = Curves.easeOutCubic;
  static const Curve exit   = Curves.easeInCubic;
  static const Curve bounce = Curves.elasticOut;
  static const Curve spring = Curves.easeOutBack;
}

// ─────────────────────────────────────────────────────────────────────────────
// ANIMATION EXTENSIONS — Widget par seedha .animate() lagao
// ─────────────────────────────────────────────────────────────────────────────

extension AppAnimationExtension on Widget {

  // ── Fade + Slide Up (most common — cards, list items) ────────────────────
  Widget fadeSlideUp({
    Duration delay    = Duration.zero,
    Duration duration = const Duration(milliseconds: 500),
    double   offset   = 30,
  }) {
    return animate(delay: delay)
        .fadeIn(duration: duration, curve: AppCurves.enter)
        .slideY(
          begin: offset / 100,
          end:   0,
          duration: duration,
          curve: AppCurves.enter,
        );
  }

  // ── Fade + Slide Down (header, top elements) ──────────────────────────────
  Widget fadeSlideDown({
    Duration delay    = Duration.zero,
    Duration duration = const Duration(milliseconds: 500),
    double   offset   = 30,
  }) {
    return animate(delay: delay)
        .fadeIn(duration: duration, curve: AppCurves.enter)
        .slideY(
          begin: -offset / 100,
          end:   0,
          duration: duration,
          curve: AppCurves.enter,
        );
  }

  // ── Fade + Slide Left (right se ata hai) ─────────────────────────────────
  Widget fadeSlideLeft({
    Duration delay    = Duration.zero,
    Duration duration = const Duration(milliseconds: 450),
    double   offset   = 40,
  }) {
    return animate(delay: delay)
        .fadeIn(duration: duration, curve: AppCurves.enter)
        .slideX(
          begin: offset / 100,
          end:   0,
          duration: duration,
          curve: AppCurves.enter,
        );
  }

  // ── Fade + Slide Right (left se ata hai) ─────────────────────────────────
  Widget fadeSlideRight({
    Duration delay    = Duration.zero,
    Duration duration = const Duration(milliseconds: 450),
  }) {
    return animate(delay: delay)
        .fadeIn(duration: duration, curve: AppCurves.enter)
        .slideX(
          begin: -0.3,
          end:   0,
          duration: duration,
          curve: AppCurves.enter,
        );
  }

  // ── Scale + Fade (logo, icons, badges) ───────────────────────────────────
  Widget scaleFadeIn({
    Duration delay    = Duration.zero,
    Duration duration = const Duration(milliseconds: 500),
    double   begin    = 0.8,
  }) {
    return animate(delay: delay)
        .fadeIn(duration: duration, curve: AppCurves.enter)
        .scale(
          begin: Offset(begin, begin),
          end:   const Offset(1, 1),
          duration: duration,
          curve: AppCurves.spring,
        );
  }

  // ── Bounce Scale (buttons, important elements) ────────────────────────────
  Widget bounceIn({
    Duration delay    = Duration.zero,
    Duration duration = const Duration(milliseconds: 600),
  }) {
    return animate(delay: delay)
        .fadeIn(duration: duration)
        .scale(
          begin: const Offset(0.5, 0.5),
          end:   const Offset(1, 1),
          duration: duration,
          curve: AppCurves.bounce,
        );
  }

  // ── Shimmer (loading states) ──────────────────────────────────────────────
  Widget shimmer({
    Duration delay = Duration.zero,
    Color? color,
  }) {
    return animate(
      delay:  delay,
      onPlay: (ctrl) => ctrl.repeat(),
    ).shimmer(
      duration: const Duration(milliseconds: 1500),
      color:    color ?? const Color(0xFF6C3AFF),
      angle:    0.3,
    );
  }

  // ── Pulse (live dot, active indicators) ──────────────────────────────────
  Widget pulse({
    Duration delay = Duration.zero,
  }) {
    return animate(
      delay:  delay,
      onPlay: (ctrl) => ctrl.repeat(reverse: true),
    ).scale(
      begin:    const Offset(0.95, 0.95),
      end:      const Offset(1.05, 1.05),
      duration: const Duration(milliseconds: 1000),
      curve:    Curves.easeInOut,
    );
  }

  // ── Glow Pulse (neon elements) ────────────────────────────────────────────
  Widget glowPulse({Duration delay = Duration.zero}) {
    return animate(
      delay:  delay,
      onPlay: (ctrl) => ctrl.repeat(reverse: true),
    ).fadeIn(
      begin:    0.6,
      duration: const Duration(milliseconds: 1200),
      curve:    Curves.easeInOut,
    );
  }

  // ── Rotate (loading spinners) ─────────────────────────────────────────────
  Widget rotateLoop({Duration delay = Duration.zero}) {
    return animate(
      delay:  delay,
      onPlay: (ctrl) => ctrl.repeat(),
    ).rotate(duration: const Duration(seconds: 2));
  }

  // ── Flip (card reveal) ────────────────────────────────────────────────────
  Widget flipIn({
    Duration delay    = Duration.zero,
    Duration duration = const Duration(milliseconds: 600),
  }) {
    return animate(delay: delay)
        .fadeIn(duration: duration)
        .flipH(
          begin: -0.5,
          duration: duration,
          curve: AppCurves.spring,
        );
  }

  // ── Stagger helper — list item ke index ke saath ─────────────────────────
  Widget staggered(int index, {
    Widget Function(Widget)? animation,
    Duration base = const Duration(milliseconds: 100),
    Duration duration = const Duration(milliseconds: 450),
  }) {
    final delay = Duration(milliseconds: base.inMilliseconds * index);
    if (animation != null) return animation(this);
    return fadeSlideUp(delay: delay, duration: duration);
  }
}

// ─── Page Route Animation Helper ─────────────────────────────────────────────
class AnimatedPageRoute<T> extends PageRouteBuilder<T> {
  AnimatedPageRoute({required Widget page})
      : super(
          pageBuilder: (_, __, ___) => page,
          transitionDuration:        const Duration(milliseconds: 400),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (ctx, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve:  AppCurves.enter,
              ),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.05, 0),
                  end:   Offset.zero,
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve:  AppCurves.enter,
                )),
                child: child,
              ),
            );
          },
        );
}
