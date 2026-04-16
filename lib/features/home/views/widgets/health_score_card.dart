import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';

class HealthScoreCard extends StatelessWidget {
  const HealthScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(SizeConfig.width * 0.08),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.all(SizeConfig.width * 0.06),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withOpacity(0.9),
                AppColors.primaryLight.withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withOpacity(0.25)),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.35),
                blurRadius: 25,
                offset: const Offset(0, 15),
              )
            ],
          ),
          child: Row(
            children: [
              CircularPercentIndicator(
                radius: SizeConfig.width * 0.12,
                lineWidth: 8.0,
                percent: 0.88,
                center: Text(
                  "88",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: SizeConfig.width * 0.06,
                  ),
                ),
                footer: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    "Points",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: SizeConfig.width * 0.025,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                progressColor: Colors.white,
                backgroundColor: Colors.white24,
                circularStrokeCap: CircularStrokeCap.round,
                animation: true,
                animationDuration: 1500,
              ),
              SizedBox(width: SizeConfig.width * 0.06),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Health Status',
                      style: AppTextStyles.title18WhiteBold.copyWith(
                        fontSize: SizeConfig.width * 0.045,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your vitals are looking great today. Stay hydrated!',
                      style: AppTextStyles.title12White70.copyWith(
                        height: 1.4,
                        fontSize: SizeConfig.width * 0.03,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: const Text(
                        '✨ EXCELLENT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.2, curve: Curves.easeOutCubic);
  }
}
