import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class BookingTimeSlots extends StatelessWidget {
  final List<String> availableTimes;
  final String selectedTime;
  final Function(String) onTimeSelected;

  const BookingTimeSlots({
    super.key,
    required this.availableTimes,
    required this.selectedTime,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Time', style: AppTextStyles.title18BlackW600),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: availableTimes.map((time) {
            bool isSelected = selectedTime == time;
            return GestureDetector(
              onTap: () => onTimeSelected(time),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: isSelected ? AppColors.primary : AppColors.divider),
                ),
                child: Text(
                  time,
                  style: isSelected ? AppTextStyles.title14WhiteW600 : AppTextStyles.title14BlackW600,
                ),
              ),
            );
          }).toList(),
        ).animate().fade(delay: 200.ms).slideY(begin: 0.1, end: 0),
      ],
    );
  }
}
