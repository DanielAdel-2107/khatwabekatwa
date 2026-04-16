import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';

class HomeAIBanner extends StatelessWidget {
  const HomeAIBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.width * 0.07),
      decoration: BoxDecoration(
        color: AppColors.textPrimary,
        borderRadius: BorderRadius.circular(SizeConfig.width * 0.08),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
        gradient: LinearGradient(
          colors: [
            AppColors.textPrimary,
            AppColors.textPrimary.withBlue(60),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome, color: AppColors.primary, size: 12),
                    const SizedBox(width: 5),
                    Text(
                      'POWERED BY GEMINI',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: SizeConfig.width * 0.022,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ).animate().shimmer(duration: 2.seconds, color: Colors.white24),
              SizedBox(height: SizeConfig.height * 0.02),
              Text(
                'Smart Diagnosis\n& Assistance',
                style: AppTextStyles.title22WhiteColorBold.copyWith(
                  height: 1.2,
                  fontSize: SizeConfig.width * 0.055,
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              InkWell(
                onTap: () => Navigator.pushNamed(context, RouteNames.chatbotScreen),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Start Session',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: -SizeConfig.width * 0.05,
            bottom: -SizeConfig.height * 0.02,
            child: Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white.withOpacity(0.04),
              size: SizeConfig.width * 0.35,
            ).animate(onPlay: (controller) => controller.repeat(reverse: true)).rotate(begin: 0, end: 0.05, duration: 3.seconds),
          ),
        ],
      ),
    ).animate().fade(delay: 800.ms).slideY(begin: 0.1);
  }
}
