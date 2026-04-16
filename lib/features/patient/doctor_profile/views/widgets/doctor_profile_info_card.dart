import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';

class DoctorProfileInfoCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback? onChatPressed;
  final VoidCallback? onRatePressed;

  const DoctorProfileInfoCard({
    super.key,
    required this.doctor,
    this.onChatPressed,
    this.onRatePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Dr. ${doctor.name}',
                      style: AppTextStyles.title22BlackW600,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // TOP ACTION: Chat Button
                  GestureDetector(
                    onTap: onChatPressed,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.chat_bubble_outline_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                doctor.specialty,
                style: AppTextStyles.title16PrimaryColorBold,
              ),
            ],
          ),
        ),
        const SizedBox(width: 15),
        // TOP ACTION: Rating Badge (Clickable)
        InkWell(
          onTap: onRatePressed,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.rating.toStringAsFixed(1),
                      style: AppTextStyles.title16BlackBold,
                    ),
                    const Text(
                      'Rate now',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    ).animate().fade().slideY(begin: 0.1, end: 0);
  }
}
