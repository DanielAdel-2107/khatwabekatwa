import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/auth/sign_in/views/widgets/login_form.dart';
import 'package:khatwabekatwa/features/auth/sign_in/views/widgets/sign_in_header.dart';
import 'package:khatwabekatwa/features/auth/sign_in/views/widgets/social_login_section.dart';

class SignInBody extends StatelessWidget {
  const SignInBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildBackgroundBlobs(),
        SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.06,
              vertical: SizeConfig.height * 0.04,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: SizeConfig.height * 0.03),
                const SignInHeader()
                    .animate()
                    .fade(duration: 800.ms, curve: Curves.easeOut)
                    .slideY(begin: -0.2, curve: Curves.easeOut),
                SizedBox(height: SizeConfig.height * 0.05),
                const LoginForm()
                    .animate()
                    .fade(duration: 900.ms, delay: 300.ms, curve: Curves.easeOut)
                    .slideY(begin: 0.1, curve: Curves.easeOut),
                SizedBox(height: SizeConfig.height * 0.04),
                const SocialLoginSection()
                    .animate()
                    .fade(duration: 800.ms, delay: 500.ms, curve: Curves.easeOut)
                    .slideY(begin: 0.1, curve: Curves.easeOut),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackgroundBlobs() {
    return Stack(
      children: [
        Positioned(
          top: -SizeConfig.height * 0.1,
          right: -SizeConfig.width * 0.2,
          child: Container(
            width: SizeConfig.width * 0.8,
            height: SizeConfig.width * 0.8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withOpacity(0.12),
                  AppColors.primary.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 1200.ms).scale(curve: Curves.easeOutExpo),
        Positioned(
          bottom: SizeConfig.height * 0.1,
          left: -SizeConfig.width * 0.3,
          child: Container(
            width: SizeConfig.width * 0.9,
            height: SizeConfig.width * 0.9,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.secondary.withOpacity(0.1),
                  AppColors.secondary.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 1500.ms, delay: 300.ms).scale(curve: Curves.easeOutQuad),
      ],
    );
  }
}
