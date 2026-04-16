import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class BookingTypeSelector extends StatelessWidget {
  final String currentType;
  final Function(String) onTypeSelected;

  const BookingTypeSelector({
    super.key,
    required this.currentType,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Type', style: AppTextStyles.title18BlackW600),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildTypeOption('Online', Icons.videocam_rounded, currentType == 'Online'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTypeOption('Offline', Icons.location_on_rounded, currentType == 'Offline'),
            ),
          ],
        ).animate().fade(delay: 300.ms).slideY(begin: 0.1, end: 0),
      ],
    );
  }

  Widget _buildTypeOption(String type, IconData icon, bool isSelected) {
    return GestureDetector(
      onTap: () => onTypeSelected(type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.divider, width: 2),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? AppColors.primary : AppColors.textLight, size: 30),
            const SizedBox(height: 8),
            Text(type, style: isSelected ? AppTextStyles.title16PrimaryColorBold : AppTextStyles.title16BlackBold),
          ],
        ),
      ),
    );
  }
}
