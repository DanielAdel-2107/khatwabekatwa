import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/views/widgets/filter_chip_widget.dart';

class AnimatedFilterSection extends StatelessWidget {
  final bool isVisible;
  final String selectedCategory;
  final Function(String) onCategorySelected;

  const AnimatedFilterSection({
    super.key,
    required this.isVisible,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Diabetes', 'Endocrinology', 'Nutrition', 'Pediatrics'];

    return AnimatedSize(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
      child: isVisible
          ? Container(
              margin: EdgeInsets.only(top: SizeConfig.height * 0.02),
              padding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.01),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: categories.asMap().entries.map((entry) {
                        int index = entry.key;
                        String category = entry.value;
                        return Padding(
                          padding: EdgeInsets.only(
                            right: SizeConfig.width * 0.03,
                            left: index == 0 ? SizeConfig.width * 0.0 : 0,
                          ),
                          child: FilterChipWidget(
                            label: category,
                            isSelected: selectedCategory == category,
                            onTap: () => onCategorySelected(category),
                          ),
                        ).animate().fade(delay: (index * 50).ms).slideX(begin: 0.1, end: 0);
                      }).toList(),
                    ),
                  ),
                ],
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
