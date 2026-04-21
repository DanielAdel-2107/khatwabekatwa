import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/auth/select_role/view_models/select_role_cubit/select_role_cubit.dart';

class RoleCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData iconData;
  final UserRole role;
  final bool isSelected;
  final VoidCallback onTap;

  const RoleCard({
    super.key,
    required this.title,
    required this.description,
    required this.iconData,
    required this.role,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.fastOutSlowIn,
        width: SizeConfig.width * 0.9,
        margin: EdgeInsets.only(bottom: SizeConfig.height * 0.02),
        padding: EdgeInsets.all(SizeConfig.width * 0.04),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected 
                  ? AppColors.primary.withOpacity(0.15) 
                  : Colors.black.withOpacity(0.05),
              blurRadius: isSelected ? 25 : 15,
              offset: const Offset(0, 8),
              spreadRadius: isSelected ? 2 : 0,
            ),
          ],
        ),
        child: Row(
          children: [
            // Image/Illustration Container
            Container(
              width: SizeConfig.width * 0.28,
              height: SizeConfig.width * 0.28,
              decoration: BoxDecoration(
                color: isSelected 
                    ? AppColors.primary.withOpacity(0.08) 
                    : AppColors.scaffoldBackground.withOpacity(0.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Icon(
                  iconData,
                  size: SizeConfig.width * 0.12,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                ).animate(target: isSelected ? 1 : 0)
                 .shimmer(duration: 1200.ms, color: Colors.white.withOpacity(0.2))
                 .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2)),
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.04),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.title20BlackW600.copyWith(
                          color: isSelected ? AppColors.primary : AppColors.textPrimary,
                          fontSize: 22,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.primary,
                          size: 24,
                        ).animate().scale(duration: 300.ms, curve: Curves.bounceInOut),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.008),
                  Text(
                    description,
                    style: AppTextStyles.title14Grey.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate(target: isSelected ? 1 : 0)
       .scaleXY(begin: 1, end: 1.02, duration: 400.ms, curve: Curves.fastOutSlowIn),
    );
  }
}
