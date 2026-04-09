import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

// GoogleFonts-based text styles for consistent usage
class AppTextStyles {
  AppTextStyles._();

  static TextStyle displayLarge = GoogleFonts.roboto(
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: 1.2,
    height: 1.2,
  );
  static TextStyle displayMedium = GoogleFonts.roboto(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: 0.8,
    height: 1.3,
  );
  static TextStyle headlineLarge = GoogleFonts.roboto(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0.5,
  );
  static TextStyle headlineMedium = GoogleFonts.roboto(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0.3,
  );
  static TextStyle titleLarge = GoogleFonts.roboto(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0.2,
  );
  static TextStyle bodyLarge = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.6,
  );
  static TextStyle bodyMedium = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );
  static TextStyle labelLarge = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 1.0,
  );
  static TextStyle labelSmall = GoogleFonts.roboto(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
    letterSpacing: 1.5,
  );
  static TextStyle accent = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.accent,
    letterSpacing: 0.5,
  );
}

// ─── Colors ───────────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF080B14);
  static const Color surface = Color(0xFF0F1626);
  static const Color surfaceLight = Color(0xFF161F35);

  static const Color primary = Color(0xFF6C3AFF); // Deep purple
  static const Color primaryLight = Color(0xFF8F6FFF);
  static const Color accent = Color(0xFF00D4FF); // Cyan / electric blue
  static const Color accentGlow = Color(0xFF00AACC);
  static const Color neonBlue = Color(0xFF0096FF);
  static const Color neonPurple = Color(0xFFBB00FF);

  static const Color textPrimary = Color(0xFFEEF0FF);
  static const Color textSecondary = Color(0xFF8A9BC5);
  static const Color textMuted = Color(0xFF4A5580);

  static const Color cardBorder = Color(0xFF1E2D55);
  static const Color divider = Color(0xFF1A2440);
  static const Color error = Color(0xFFFF3B5C);
  static const Color success = Color(0xFF00E5A0);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C3AFF), Color(0xFF00D4FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF080B14), Color(0xFF0D1428), Color(0xFF080B14)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF161F3A), Color(0xFF0F1626)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF00D4FF), Color(0xFF0096FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// ─── Spacing ──────────────────────────────────────────────────────────────────
class AppSpacing {
  AppSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  static const EdgeInsets screenPadding =
      EdgeInsets.symmetric(horizontal: 24.0);
  static const EdgeInsets cardPadding = EdgeInsets.all(20.0);
}

// ─── Radius ───────────────────────────────────────────────────────────────────
class AppRadius {
  AppRadius._();

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;

  static BorderRadius card = BorderRadius.circular(lg);
  static BorderRadius button = BorderRadius.circular(xl);
  static BorderRadius input = BorderRadius.circular(md);
}

// ─── Shadows / Glows ─────────────────────────────────────────────────────────
class AppShadows {
  AppShadows._();

  static List<BoxShadow> primaryGlow = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.4),
      blurRadius: 24,
      spreadRadius: -4,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> accentGlow = [
    BoxShadow(
      color: AppColors.accent.withOpacity(0.35),
      blurRadius: 20,
      spreadRadius: -4,
      offset: const Offset(0, 6),
    ),
  ];

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.5),
      blurRadius: 20,
      spreadRadius: -2,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: AppColors.primary.withOpacity(0.08),
      blurRadius: 30,
      spreadRadius: 0,
      offset: const Offset(0, 0),
    ),
  ];

  static List<BoxShadow> glowButton = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.6),
      blurRadius: 32,
      spreadRadius: -4,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: AppColors.accent.withOpacity(0.2),
      blurRadius: 48,
      spreadRadius: -8,
      offset: const Offset(0, 12),
    ),
  ];
}

// ─── Route Names ─────────────────────────────────────────────────────────────
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String plotInput = '/plot-input';
  static const String requirements = '/requirements';
  static const String styleSelection = '/style-selection';
  static const String generating = '/generating';
  static const String results = '/results';
  static const String designDetail = '/design-detail';
  static const String profile = '/profile';

  // ── Auth ──────────────────────────────────────────────────────────────────
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String resetPassword = '/reset-password';

  // ── Profile Sub-screens ───────────────────────────────────────────────────
  static const String editProfile = '/edit-profile';
  static const String subscription = '/subscription';
  static const String notifications = '/notifications';
  static const String designPreferences = '/design-preferences';
  static const String privacySecurity = '/privacy-security';
  static const String helpSupport = '/help-support';

  // ── Interior Design ───────────────────────────────────────────────────────
  static const String interiorHome = '/interior-home';
  static const String roomTypeSelect = '/room-type-select';
  static const String photoUpload = '/photo-upload';
  static const String interiorStyle = '/interior-style';
  static const String interiorGenerating = '/interior-generating';
  static const String interiorResults = '/interior-results';
  static const String interiorDetail = '/interior-detail';
}

// ─── Assets (placeholder paths) ──────────────────────────────────────────────
class AppAssets {
  AppAssets._();

  static const String logo = 'assets/images/logo.png';
  static const String onboard1 = 'assets/images/onboard1.png';
  static const String onboard2 = 'assets/images/onboard2.png';
  static const String onboard3 = 'assets/images/onboard3.png';
  static const String design1 = 'assets/images/design1.jpg';
  static const String design2 = 'assets/images/design2.jpg';
  static const String design3 = 'assets/images/design3.jpg';
}
