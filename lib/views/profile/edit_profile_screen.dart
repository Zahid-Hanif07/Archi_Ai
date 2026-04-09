import 'package:arch_ai_app/routes/navigation_provider.dart';
import 'package:arch_ai_app/utils/constants.dart';
import 'package:arch_ai_app/widgets/common_widgets.dart';
import 'package:arch_ai_app/widgets/custom_button.dart';
import 'package:arch_ai_app/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  // Avatar gradient options
  static const List<List<Color>> _avatarGradients = [
    [Color(0xFF6C3AFF), Color(0xFF00D4FF)],
    [Color(0xFFBB00FF), Color(0xFF6C3AFF)],
    [Color(0xFF00D4FF), Color(0xFF0096FF)],
    [Color(0xFFFF6B00), Color(0xFFFF0080)],
    [Color(0xFF00E5A0), Color(0xFF00D4FF)],
    [Color(0xFFFFD700), Color(0xFFFF6B00)],
  ];

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<NavigationProvider>();

    // Local controllers pre-filled from provider
    final nameCtrl = TextEditingController(text: prov.profileName);
    final emailCtrl = TextEditingController(text: prov.profileEmail);
    final phoneCtrl = TextEditingController(text: prov.profilePhone);
    final bioCtrl = TextEditingController(text: prov.profileBio);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ArchiAppBar(
          title: 'Edit Profile', subtitle: 'Update your personal info'),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: CustomScrollView(
          slivers: [
            // ── Avatar picker ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: Column(
                  children: [
                    // Current avatar
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: _avatarGradients[prov.avatarIndex],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _avatarGradients[prov.avatarIndex][0]
                                    .withOpacity(0.5),
                                blurRadius: 28,
                                spreadRadius: -4,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.person_rounded,
                              color: Colors.white, size: 52),
                        ),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.accentGradient,
                            border: Border.all(
                                color: AppColors.background, width: 2),
                          ),
                          child: const Icon(Icons.camera_alt_outlined,
                              color: Colors.white, size: 16),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Avatar color picker
                    Text(
                      'CHOOSE AVATAR COLOR',
                      style: AppTextStyles.labelSmall
                          .copyWith(color: AppColors.accent, letterSpacing: 2),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_avatarGradients.length, (i) {
                        final selected = prov.avatarIndex == i;
                        return GestureDetector(
                          onTap: () => context
                              .read<NavigationProvider>()
                              .updateProfile(avatarIndex: i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            width: selected ? 42 : 36,
                            height: selected ? 42 : 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient:
                                  LinearGradient(colors: _avatarGradients[i]),
                              border: Border.all(
                                color: selected
                                    ? Colors.white
                                    : Colors.transparent,
                                width: 2.5,
                              ),
                              boxShadow: selected
                                  ? [
                                      BoxShadow(
                                        color: _avatarGradients[i][0]
                                            .withOpacity(0.6),
                                        blurRadius: 14,
                                      )
                                    ]
                                  : null,
                            ),
                            child: selected
                                ? const Icon(Icons.check_rounded,
                                    color: Colors.white, size: 18)
                                : null,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),

            // ── Form fields ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  children: [
                    GlassInputField(
                      label: 'Full Name',
                      hint: 'Your full name',
                      controller: nameCtrl,
                      prefixIcon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: 18),
                    GlassInputField(
                      label: 'Email Address',
                      hint: 'your@email.com',
                      controller: emailCtrl,
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),
                    GlassInputField(
                      label: 'Phone Number',
                      hint: '+92 300 0000000',
                      controller: phoneCtrl,
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 18),
                    // Bio multi-line
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'BIO',
                          style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.accent, letterSpacing: 2),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: AppRadius.input,
                            border: Border.all(color: AppColors.cardBorder),
                            color: AppColors.surfaceLight,
                          ),
                          child: TextField(
                            controller: bioCtrl,
                            maxLines: 3,
                            style: AppTextStyles.bodyLarge
                                .copyWith(color: AppColors.textPrimary),
                            cursorColor: AppColors.accent,
                            decoration: InputDecoration(
                              hintText: 'Tell us about yourself...',
                              hintStyle: AppTextStyles.bodyMedium
                                  .copyWith(color: AppColors.textMuted),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.all(16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ── Profile info card ──────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                child: GlassCard(
                  glowColor: AppColors.accent,
                  child: Row(
                    children: [
                      const Icon(Icons.verified_outlined,
                          color: AppColors.accent, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Your profile is verified. Changes will reflect across the app instantly.',
                          style:
                              AppTextStyles.bodyMedium.copyWith(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Save button ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
                child: Column(
                  children: [
                    PrimaryButton(
                      label: 'Save Changes',
                      icon: Icons.check_rounded,
                      onPressed: () {
                        context.read<NavigationProvider>().updateProfile(
                              name: nameCtrl.text,
                              email: emailCtrl.text,
                              phone: phoneCtrl.text,
                              bio: bioCtrl.text,
                            );
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                const Text('Profile updated successfully!'),
                            backgroundColor: AppColors.success,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    OutlineButton(
                      label: 'Cancel',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
