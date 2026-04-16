import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';

class SocialSignUp extends StatelessWidget {
  const SocialSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.divider, thickness: 1.5)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Or sign up with",
                style: AppTextStyles.title14Grey.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(child: Divider(color: AppColors.divider, thickness: 1.5)),
          ],
        ),

        SizedBox(height: SizeConfig.height * 0.035),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(
              icon: Icons.g_mobiledata_rounded,
              color: AppColors.error,
              onTap: () {},
            ),
            SizedBox(width: SizeConfig.width * 0.05),
            _buildSocialButton(
              icon: Icons.apple_rounded,
              color: AppColors.textPrimary,
              onTap: () {},
            ),
            SizedBox(width: SizeConfig.width * 0.05),
            _buildSocialButton(
              icon: Icons.facebook_rounded,
              color: AppColors.primary,
              onTap: () {},
            ),
          ],
        ),

        SizedBox(height: SizeConfig.height * 0.04),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Already have an account?",
              style: AppTextStyles.body15Secondary,
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: () {
                Navigator.pushReplacementNamed(context, RouteNames.signInScreen);
              },
              child: Text(
                "Sign In",
                style: AppTextStyles.title15PrimaryW600.copyWith(
                  color: AppColors.secondary,
                ),
              ),
            ).animate().shimmer(
              duration: 2000.ms,
              delay: 1000.ms,
              color: AppColors.primary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: color.withOpacity(0.1),
        highlightColor: color.withOpacity(0.05),
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.divider.withOpacity(0.8),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.textPrimary.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              icon,
              color: color,
              size: icon == Icons.g_mobiledata_rounded ? 46 : 32,
            ),
          ),
        ),
      ).animate(target: 1).scaleXY(end: 1, curve: Curves.easeOutBack, duration: 400.ms),
    );
  }
}
