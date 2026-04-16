import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.secondary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.secondary.withOpacity(0.15)),
            boxShadow: [
              BoxShadow(
                color: AppColors.secondary.withOpacity(0.05),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(
            Icons.person_add_alt_1_rounded,
            color: AppColors.secondary,
            size: 38,
          ),
        )
        .animate()
        .shimmer(duration: 2000.ms, delay: 1000.ms, color: Colors.white)
        .scaleXY(
          begin: 0.8,
          end: 1.0,
          duration: 700.ms,
          curve: Curves.bounceOut,
        ),

        SizedBox(height: SizeConfig.height * 0.03),

        Text(
          "Create Account",
          style: AppTextStyles.title32BlackBold.copyWith(
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
            height: 1.1,
          ),
        ),
        SizedBox(height: SizeConfig.height * 0.01),
        Text(
          "Join Khatwabekatwa and start your healthy journey today.",
          style: AppTextStyles.body15Secondary.copyWith(
            height: 1.4,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
