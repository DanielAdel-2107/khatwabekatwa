import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/home/views/widgets/blood_sugar_chart.dart';

class BloodSugarSummaryCard extends StatelessWidget {
  const BloodSugarSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.width * 0.05),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.width * 0.08),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 35,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: AppColors.primary.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Level Statistics',
                    style: AppTextStyles.title18BlackBold.copyWith(
                      fontSize: SizeConfig.width * 0.045,
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.005),
                  Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Current: 110 mg/dL',
                        style: AppTextStyles.title12Grey.copyWith(
                          fontSize: SizeConfig.width * 0.03,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.show_chart_rounded,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          const BloodSugarChart(),
        ],
      ),
    ).animate().fade(delay: 400.ms).slideY(begin: 0.1);
  }
}
