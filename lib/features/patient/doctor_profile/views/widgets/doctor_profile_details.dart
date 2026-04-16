import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DoctorProfileDetails extends StatelessWidget {
  final DoctorModel doctor;

  const DoctorProfileDetails({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Clinic Info & Price
        Row(
          children: [
            _buildInfoItem(Icons.location_on_rounded, 'Clinic', doctor.clinicAddress),
            const Spacer(),
            _buildInfoItem(Icons.wallet_rounded, 'Price', '${doctor.price} EGP'),
          ],
        ).animate().fade(delay: 100.ms).slideY(begin: 0.1, end: 0),

        SizedBox(height: SizeConfig.height * 0.03),

        // Clinic Address
        Text('Clinic Address', style: AppTextStyles.title18BlackW600),
        const SizedBox(height: 8),
        Text(
          doctor.clinicAddress,
          style: AppTextStyles.title14Grey,
        ),

        SizedBox(height: SizeConfig.height * 0.03),

        // About Section
        Text('About Doctor', style: AppTextStyles.title18BlackW600),
        const SizedBox(height: 8),
        Text(
          doctor.bio,
          style: AppTextStyles.title14Grey.copyWith(height: 1.5),
        ),

        SizedBox(height: SizeConfig.height * 0.04),

        // Clinic Location Map
        Text('Clinic Location', style: AppTextStyles.title18BlackW600),
        const SizedBox(height: 12),
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.primary.withOpacity(0.1)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: doctor.location,
                zoom: 15,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('clinic_pos'),
                  position: doctor.location,
                  infoWindow: InfoWindow(title: doctor.clinicAddress),
                ),
              },
              scrollGesturesEnabled: false,
              zoomGesturesEnabled: false,
              zoomControlsEnabled: false,
              mapToolbarEnabled: true,
              myLocationButtonEnabled: false,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.title12Grey),
            Text(value, style: AppTextStyles.title14BlackW600),
          ],
        ),
      ],
    );
  }
}
