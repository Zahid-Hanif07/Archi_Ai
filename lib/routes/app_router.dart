import 'package:arch_ai_app/views/interior/interior_detail_screen.dart';
import 'package:arch_ai_app/views/interior/interior_generating_screen.dart';
import 'package:arch_ai_app/views/interior/interior_home_screen.dart';
import 'package:arch_ai_app/views/interior/interior_results_screen.dart';
import 'package:arch_ai_app/views/interior/interior_style_screen.dart';
import 'package:arch_ai_app/views/interior/photo_upload_screen.dart';
import 'package:arch_ai_app/views/interior/room_type_select_screen.dart';
import 'package:arch_ai_app/views/profile/design_preferences_screen.dart';
import 'package:arch_ai_app/views/profile/edit_profile_screen.dart';
import 'package:arch_ai_app/views/profile/help_support_screen.dart';
import 'package:arch_ai_app/views/profile/notifications_screen.dart';
import 'package:arch_ai_app/views/profile/privacy_security_screen.dart';
import 'package:arch_ai_app/views/profile/subscription_screen.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../views/splash_screen.dart';
import '../views/onboarding_screen.dart';
import '../views/home_screen.dart';
import '../views/plot_input_screen.dart';
import '../views/requirements_screen.dart';
import '../views/style_selection_screen.dart';
import '../views/generating_screen.dart';
import '../views/results_screen.dart';
import '../views/design_detail_screen.dart';
import '../views/profile_screen.dart';
// Auth screens
import '../views/auth/login_screen.dart';
import '../views/auth/register_screen.dart';
import '../views/auth/forgot_password_screen.dart';
import '../views/auth/otp_verification_screen.dart';
import '../views/auth/reset_password_screen.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _buildRoute(const SplashScreen(), settings);
      case AppRoutes.onboarding:
        return _buildRoute(const OnboardingScreen(), settings);
      case AppRoutes.home:
        return _buildRoute(const HomeScreen(), settings);
      case AppRoutes.plotInput:
        return _buildRoute(const PlotInputScreen(), settings);
      case AppRoutes.requirements:
        return _buildRoute(const RequirementsScreen(), settings);
      case AppRoutes.styleSelection:
        return _buildRoute(const StyleSelectionScreen(), settings);
      case AppRoutes.generating:
        return _buildRoute(const GeneratingScreen(), settings);
      case AppRoutes.results:
        return _buildRoute(const ResultsScreen(), settings);
      case AppRoutes.designDetail:
        final index = settings.arguments as int? ?? 0;
        return _buildRoute(DesignDetailScreen(designIndex: index), settings);
      case AppRoutes.profile:
        return _buildRoute(const ProfileScreen(), settings);
      // ── Auth ──────────────────────────────────────────────────────────────
      case AppRoutes.login:
        return _buildRoute(const LoginScreen(), settings);
      case AppRoutes.register:
        return _buildRoute(const RegisterScreen(), settings);
      case AppRoutes.forgotPassword:
        return _buildRoute(const ForgotPasswordScreen(), settings);
      case AppRoutes.otpVerification:
        return _buildRoute(const OtpVerificationScreen(), settings);
      case AppRoutes.resetPassword:
        return _buildRoute(const ResetPasswordScreen(), settings);
      // Profile sub-screens
      case AppRoutes.editProfile:
        return _buildRoute(const EditProfileScreen(), settings);
      case AppRoutes.subscription:
        return _buildRoute(const SubscriptionScreen(), settings);
      case AppRoutes.notifications:
        return _buildRoute(const NotificationsScreen(), settings);
      case AppRoutes.designPreferences:
        return _buildRoute(const DesignPreferencesScreen(), settings);
      case AppRoutes.privacySecurity:
        return _buildRoute(const PrivacySecurityScreen(), settings);
      case AppRoutes.helpSupport:
        return _buildRoute(const HelpSupportScreen(), settings);
      // Interior Design
      case AppRoutes.interiorHome:
        return _buildRoute(const InteriorHomeScreen(), settings);
      case AppRoutes.roomTypeSelect:
        return _buildRoute(const RoomTypeSelectScreen(), settings);
      case AppRoutes.photoUpload:
        return _buildRoute(const PhotoUploadScreen(), settings);
      case AppRoutes.interiorStyle:
        return _buildRoute(const InteriorStyleScreen(), settings);
      case AppRoutes.interiorGenerating:
        return _buildRoute(const InteriorGeneratingScreen(), settings);
      case AppRoutes.interiorResults:
        return _buildRoute(const InteriorResultsScreen(), settings);
      case AppRoutes.interiorDetail:
        final i = settings.arguments as int? ?? 0;
        return _buildRoute(InteriorDetailScreen(designIndex: i), settings);
      default:
        return _buildRoute(const SplashScreen(), settings);
    }
  }

  static PageRouteBuilder<dynamic> _buildRoute(
      Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionDuration: const Duration(milliseconds: 400),
      reverseTransitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeOutCubic;
        final tween =
            Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
    );
  }
}
