import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class DoctorProfileTimeSlots extends StatelessWidget {
  final List<String> availableTimes;
  final String? selectedTime;
  final Function(String) onTimeSelected;

  const DoctorProfileTimeSlots({
    super.key,
    required this.availableTimes,
    this.selectedTime,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Available Time', style: AppTextStyles.title18BlackW600),
        SizedBox(height: SizeConfig.height * 0.02),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: availableTimes.map((time) {
              bool isSelected = selectedTime == time;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => onTimeSelected(time),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: isSelected ? AppColors.primary : AppColors.divider,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              )
                            ]
                          : [],
                    ),
                    child: Text(
                      time,
                      style: isSelected
                          ? AppTextStyles.title14WhiteW600
                          : AppTextStyles.title14BlackW600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ).animate().fade(delay: 200.ms).slideX(begin: 0.1, end: 0),
      ],
    );
  }
}
