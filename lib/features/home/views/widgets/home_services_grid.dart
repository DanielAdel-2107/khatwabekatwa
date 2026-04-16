import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';

class HomeServicesGrid extends StatelessWidget {
  const HomeServicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Text(
            'Main Services',
            style: AppTextStyles.title20BlackBold.copyWith(
              fontSize: SizeConfig.width * 0.05,
            ),
          ),
        ),
        SizedBox(height: SizeConfig.height * 0.025),
        // FIXED OVERFLOW: Using Wrap instead of Row for horizontal flexibility
        Wrap(
          spacing: SizeConfig.width * 0.04,
          runSpacing: SizeConfig.height * 0.02,
          alignment: WrapAlignment.spaceBetween,
          children: [
            _buildServiceIcon(
              context,
              'Sugar Log',
              Icons.bloodtype_outlined,
              const Color(0xFFEF4444),
              RouteNames.sugarMeasurementScreen,
            ),
            _buildServiceIcon(
              context,
              'Medicine',
              Icons.medication_outlined,
              const Color(0xFF3B82F6),
              RouteNames.insulinCalculatorScreen,
            ),
            _buildServiceIcon(
              context,
              'Expertise',
              Icons.health_and_safety_outlined,
              const Color(0xFF10B981),
              RouteNames.medicalTipsScreen,
            ),
            _buildServiceIcon(
              context,
              'Alarms',
              Icons.notification_important_outlined,
              const Color(0xFFF59E0B),
              RouteNames.reminderScreen,
            ),
          ],
        ),
      ],
    ).animate().fade(delay: 600.ms);
  }

  Widget _buildServiceIcon(BuildContext context, String label, IconData icon, Color color, String route) {
    final double itemSize = (SizeConfig.width - (SizeConfig.width * 0.1) - (SizeConfig.width * 0.04 * 3)) / 4;

    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: SizedBox(
        width: itemSize > 0 ? itemSize : SizeConfig.width * 0.18,
        child: Column(
          children: [
            Container(
              width: SizeConfig.width * 0.17,
              height: SizeConfig.width * 0.17,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(SizeConfig.width * 0.05),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.12),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
                border: Border.all(color: color.withOpacity(0.05)),
              ),
              child: Icon(icon, color: color, size: SizeConfig.width * 0.075),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.title12GreyShade600.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: SizeConfig.width * 0.028,
              ),
            ),
          ],
        ),
      ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
    );
  }
}
