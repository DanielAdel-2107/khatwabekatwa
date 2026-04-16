import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';

class DoctorProfileActions extends StatelessWidget {
  final DoctorModel doctor;

  const DoctorProfileActions({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.all(SizeConfig.width * 0.06),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            )
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(
                  context,
                  RouteNames.bookingSessionScreen,
                  arguments: {'doctor': doctor, 'type': 'Online'},
                ),
                child: _buildBookingButton(
                  'Book Online',
                  AppColors.primary.withOpacity(0.1),
                  AppColors.primary,
                  false,
                ),
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.04),
            Expanded(
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(
                  context,
                  RouteNames.bookingSessionScreen,
                  arguments: {'doctor': doctor, 'type': 'Offline'},
                ),
                child: _buildBookingButton(
                  'Book Offline',
                  AppColors.primary,
                  Colors.white,
                  true,
                ),
              ),
            ),
          ],
        ),
      ).animate().fade(delay: 400.ms).slideY(begin: 0.2, end: 0),
    );
  }

  Widget _buildBookingButton(String text, Color bgColor, Color textColor, bool hasShadow) {
    return Container(
      height: SizeConfig.height * 0.065,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                )
              ]
            : [],
      ),
      child: Center(
        child: Text(
          text,
          style: AppTextStyles.title16WhiteBold.copyWith(color: textColor),
        ),
      ),
    );
  }
}
