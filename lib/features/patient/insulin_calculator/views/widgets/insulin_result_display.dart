import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/models/insulin_calculator_result_model.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/view_models/insulin_calculator_cubit/insulin_calculator_cubit.dart';

class InsulinResultDisplay extends StatelessWidget {
  final InsulinCalculatorResult result;

  const InsulinResultDisplay({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildResultItem(
                title: 'Correction',
                value: '${result.correctionDose}',
                icon: Icons.analytics_outlined,
                color: Colors.purple,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _buildResultItem(
                title: 'Carbs',
                value: '${result.carbDose}',
                icon: Icons.flatware_rounded,
                color: Colors.orange,
              ),
            ),
          ],
        ).animate().fade().slideY(begin: 0.2, end: 0),
        const SizedBox(height: 20),
        _buildTotalDoseCard(),
        const SizedBox(height: 30),
        _buildSaveButton(context),
      ],
    );
  }

  Widget _buildResultItem({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.1), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: AppTextStyles.title24BlackBold.copyWith(color: color),
          ),
          Text(title, style: AppTextStyles.title12Grey),
        ],
      ),
    );
  }

  Widget _buildTotalDoseCard() {
    return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primary.withOpacity(0.9)],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Insulin Dose',
                    style: AppTextStyles.title16WhiteW500,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Calculated specifically for you',
                    style: AppTextStyles.title12White70,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${result.totalDose}',
                    style: AppTextStyles.title32WhiteColorW700,
                  ),
                  Text('Units', style: AppTextStyles.title12White70),
                ],
              ),
            ],
          ),
        )
        .animate()
        .shimmer(delay: 500.ms, duration: 1500.ms, color: Colors.white24)
        .scale(delay: 400.ms, duration: 400.ms, curve: Curves.easeOutBack);
  }

  Widget _buildSaveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () async {
          CustomQuickAlert.loading();
          await context.read<InsulinCalculatorCubit>().saveCalculation(result);
          if (context.mounted) {
            Navigator.pop(context); // Close loading
            CustomQuickAlert.success(
              title: 'Dose Saved!',
              message: 'The calculated dose has been recorded in your history.',
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.bookmark_added_rounded),
            const SizedBox(width: 10),
            Text('Save to History Log', style: AppTextStyles.title16WhiteW500),
          ],
        ),
      ),
    ).animate().fade(delay: 600.ms).slideY(begin: 0.2, end: 0);
  }
}
