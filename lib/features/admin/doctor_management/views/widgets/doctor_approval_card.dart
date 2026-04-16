import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';

class DoctorApprovalCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const DoctorApprovalCard({
    super.key,
    required this.doctor,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            RouteNames.doctorProfileScreen,
            arguments: {
              'doctor': doctor,
              'isAdmin': true,
            },
          );
        },
        child: Container(
          margin: EdgeInsets.only(bottom: 2.h),
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header Section
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Image
                  Container(
                    width: 16.w,
                    height: 16.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      image: doctor.image != null && doctor.image!.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(doctor.image!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: (doctor.image == null || doctor.image!.isEmpty)
                        ? const Icon(Icons.medical_services_rounded, color: AppColors.primary, size: 30)
                        : null,
                  ),
                  SizedBox(width: 4.w),
                  
                  // Info & Status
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
                                style: AppTextStyles.title18BlackBold,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            // Status Badge
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: doctor.status == 'approved'
                                    ? Colors.green.withOpacity(0.1)
                                    : doctor.status == 'rejected'
                                        ? Colors.red.withOpacity(0.1)
                                        : Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                doctor.status.toUpperCase(),
                                style: TextStyle(
                                  color: doctor.status == 'approved'
                                      ? Colors.green
                                      : doctor.status == 'rejected'
                                          ? Colors.red
                                          : Colors.orange,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          doctor.specialty,
                          style: AppTextStyles.title14Grey700,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.workspace_premium_rounded, size: 16, color: Colors.blue.shade300),
                            const SizedBox(width: 4),
                            Text(
                              '${doctor.experience} Experience',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              // Divider
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Divider(color: Colors.grey.shade100, height: 1),
              ),
              
              // Actions Section
              Row(
                children: [
                  if (doctor.status != 'rejected')
                    Expanded(
                      child: CustomElevatedButton(
                        onPressed: onReject,
                        name: doctor.status == 'approved' ? 'Revoke Approval' : 'Reject',
                        backgroundColor: Colors.red.withOpacity(0.1), 
                        forgroundColor: Colors.red,
                        textStyle: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  if (doctor.status == 'pending') const SizedBox(width: 12),
                  if (doctor.status != 'approved')
                    Expanded(
                      child: CustomElevatedButton(
                        onPressed: onApprove,
                        name: 'Approve',
                        backgroundColor: AppColors.primary,
                        textStyle: AppTextStyles.title14BlackW600.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
