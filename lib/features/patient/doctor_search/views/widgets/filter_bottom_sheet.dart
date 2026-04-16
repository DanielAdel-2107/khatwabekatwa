import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class FilterBottomSheet extends StatefulWidget {
  final String? initialSpecialty;
  final String? initialLocation;
  final double? initialRating;
  final Function(String? specialty, String? location, double? rating) onApply;

  const FilterBottomSheet({
    super.key,
    this.initialSpecialty,
    this.initialLocation,
    this.initialRating,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  String? _selectedSpecialty;
  String? _selectedLocation;
  double? _selectedRating;

  @override
  void initState() {
    super.initState();
    _selectedSpecialty = widget.initialSpecialty;
    _selectedLocation = widget.initialLocation;
    _selectedRating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    final specialties = ['All', ...AppConstants.medicalSpecialties];
    final locations = ['All', 'Cairo', 'Alexandria', 'Giza', 'Mansoura'];
    final ratings = [4.5, 4.0, 3.5, 3.0];

    return Container(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.width * 0.06,
        SizeConfig.height * 0.02,
        SizeConfig.width * 0.06,
        SizeConfig.height * 0.04,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.03),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filters', style: AppTextStyles.title22BlackW600),
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedSpecialty = null;
                    _selectedLocation = null;
                    _selectedRating = null;
                  });
                },
                child: Text('Reset', style: AppTextStyles.title14PrimaryColor),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.03),
          
          _buildFilterSection('Specialty', specialties, _selectedSpecialty, (val) {
            setState(() => _selectedSpecialty = val);
          }),
          
          SizedBox(height: SizeConfig.height * 0.03),
          
          _buildFilterSection('Location', locations, _selectedLocation, (val) {
            setState(() => _selectedLocation = val);
          }),
          
          SizedBox(height: SizeConfig.height * 0.03),
          
          Text('Minimum Rating', style: AppTextStyles.title16BlackBold),
          SizedBox(height: SizeConfig.height * 0.015),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ratings.map((r) {
              bool isSelected = _selectedRating == r;
              return GestureDetector(
                onTap: () => setState(() => _selectedRating = isSelected ? null : r),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1)),
                    boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : [],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.star_rounded, color: isSelected ? Colors.white : Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        '$r+',
                        style: isSelected ? AppTextStyles.title14WhiteW600 : AppTextStyles.title14BlackW600,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          
          SizedBox(height: SizeConfig.height * 0.05),
          
          SizedBox(
            width: double.infinity,
            height: SizeConfig.height * 0.065,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () => widget.onApply(_selectedSpecialty, _selectedLocation, _selectedRating),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 0,
                ),
                child: Text('Apply Filters', style: AppTextStyles.title18WhiteW600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(String title, List<String> items, String? selected, Function(String) onSelect) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.title16BlackBold),
        SizedBox(height: SizeConfig.height * 0.015),
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              bool isSelected = selected == item;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => onSelect(item),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1)),
                      boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))] : [],
                    ),
                    child: Center(
                      child: Text(
                        item,
                        style: isSelected ? AppTextStyles.title14WhiteW600 : AppTextStyles.title14BlackW600,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
