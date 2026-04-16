import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class DoctorHeader extends StatelessWidget {
  final DoctorModel doctor;
  const DoctorHeader({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
        vertical: SizeConfig.height * 0.02,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeInDown(
                    duration: const Duration(milliseconds: 500),
                    child: Text(
                      'Good Morning,',
                      style: AppTextStyles.title16Grey.copyWith(letterSpacing: 0.3),
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.005),
                  FadeInDown(
                    duration: const Duration(milliseconds: 600),
                    child: Text(
                      'Dr. ${doctor.name} 👋',
                      style: AppTextStyles.title28BlackW700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.15),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: SizeConfig.width * 0.07,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: (doctor.image != null && doctor.image!.isNotEmpty)
                      ? NetworkImage(doctor.image!)
                      : null,
                  child: (doctor.image == null || doctor.image!.isEmpty)
                      ? Icon(Icons.person, size: SizeConfig.width * 0.07, color: Colors.grey)
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
