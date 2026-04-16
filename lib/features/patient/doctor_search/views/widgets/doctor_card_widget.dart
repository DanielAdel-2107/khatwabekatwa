import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';

class DoctorCardWidget extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback onTap;

  const DoctorCardWidget({
    super.key,
    required this.doctor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: SizeConfig.height * 0.02),
        padding: EdgeInsets.all(SizeConfig.width * 0.04),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(color: AppColors.primary.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            // Doctor Image
            Hero(
              tag: 'doctor_image_${doctor.id}',
              child: Container(
                width: SizeConfig.width * 0.22,
                height: SizeConfig.width * 0.22,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.primary.withOpacity(0.1),
                  image: doctor.image != null
                      ? DecorationImage(
                          image: doctor.image!.startsWith('http')
                              ? NetworkImage(doctor.image!)
                              : AssetImage(doctor.image!) as ImageProvider,
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: doctor.image == null
                    ? Icon(Icons.person_rounded,
                        size: 40, color: AppColors.primary)
                    : null,
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.04),
            // Doctor Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          doctor.name,
                          style: AppTextStyles.title18BlackW600,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.verified_rounded,
                          color: AppColors.primary,
                          size: SizeConfig.width * 0.05),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.005),
                  Text(
                    doctor.specialty,
                    style: AppTextStyles.title14Grey
                        .copyWith(color: AppColors.primary, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: SizeConfig.height * 0.005),
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded,
                          color: AppColors.textLight.withOpacity(0.6), size: 14),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          doctor.clinicAddress,
                          style: AppTextStyles.title12Grey,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  Row(
                    children: [
                      Icon(Icons.star_rounded,
                          color: Colors.amber, size: SizeConfig.width * 0.045),
                      SizedBox(width: 4),
                      Text(
                        doctor.rating.toString(),
                        style: AppTextStyles.title14BlackW600,
                      ),
                      SizedBox(width: 4),
                      Text(
                        '(${doctor.reviewCount} Reviews)',
                        style: AppTextStyles.title12Grey,
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.height * 0.012),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${doctor.price.toInt()} EGP ',
                              style: AppTextStyles.title16PrimaryColorBold,
                            ),
                            TextSpan(
                              text: '/ hr',
                              style: AppTextStyles.title12Grey,
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RouteNames.doctorProfileScreen,
                            arguments: doctor,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Text(
                            'Book Now',
                            style: AppTextStyles.title12WhiteW600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn().slideX(begin: 0.1),
    );
  }
}
