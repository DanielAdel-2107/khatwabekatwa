import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';

class DoctorProfileHeader extends StatelessWidget {
  final DoctorModel doctor;

  const DoctorProfileHeader({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
       height: SizeConfig.height * 0.45,
      child: Stack(
        children: [
          Hero(
            tag: 'doctor_image_${doctor.id}',
            child: Container(
              decoration: BoxDecoration(
                image: doctor.image != null
                    ? DecorationImage(
                        image: doctor.image!.startsWith('http')
                            ? NetworkImage(doctor.image!)
                            : AssetImage(doctor.image!) as ImageProvider,
                        fit: BoxFit.cover,
                      )
                    : null,
                color: AppColors.primary.withOpacity(0.1),
              ),
              child: doctor.image == null
                  ? Icon(Icons.person_rounded,
                      size: 100, color: AppColors.primary)
                  : null,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                  AppColors.background,
                ],
                stops: const [0.0, 0.4, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
