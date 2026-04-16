import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class SearchBarWidget extends StatelessWidget {
  final Function(String) onSearch;
  final VoidCallback onFilterTap;

  const SearchBarWidget({
    super.key,
    required this.onSearch,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.06),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        onChanged: onSearch,
        decoration: InputDecoration(
          hintText: 'Search for doctors, specialties...',
          hintStyle: AppTextStyles.title14Grey.copyWith(color: AppColors.textLight.withOpacity(0.5)),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.primary,
            size: SizeConfig.width * 0.06,
          ),
          suffixIcon: GestureDetector(
            onTap: onFilterTap,
            child: Container(
              margin: EdgeInsets.all(SizeConfig.width * 0.02),
              padding: EdgeInsets.all(SizeConfig.width * 0.02),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: SizeConfig.width * 0.05,
              ),
            ),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.04,
            vertical: SizeConfig.height * 0.02,
          ),
        ),
      ),
    );
  }
}
