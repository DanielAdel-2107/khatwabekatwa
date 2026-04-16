import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class SignInHeader extends StatelessWidget {
  const SignInHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // App icon wrapper with subtle animation
        Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.primary.withOpacity(0.15)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.05),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.health_and_safety_rounded,
                color: AppColors.primary,
                size: 38,
              ),
            )
            .animate()
            .shimmer(duration: 2000.ms, delay: 1000.ms, color: Colors.white)
            .scaleXY(
              begin: 0.9,
              end: 1.0,
              duration: 600.ms,
              curve: Curves.easeOutBack,
            ),

        SizedBox(height: SizeConfig.height * 0.03),

        // Greeting texts
        Text(
          "Welcome Back",
          style: AppTextStyles.title32BlackBold.copyWith(
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
            height: 1.1,
          ),
        ),
        SizedBox(height: SizeConfig.height * 0.01),
        Text(
          "Sign in to continue your journey to better health.",
          style: AppTextStyles.body15Secondary.copyWith(
            height: 1.4,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
