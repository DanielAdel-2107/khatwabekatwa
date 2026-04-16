import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;
  final int index;
  final VoidCallback? onAccept;
  final VoidCallback? onCancel;

  const AppointmentCard({
    super.key,
    required this.appointment,
    required this.index,
    this.onAccept,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      delay: Duration(milliseconds: 100 * index),
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(
          context,
          RouteNames.doctorAppointmentDetailsScreen,
          arguments: appointment,
        ),
        child: Container(
          margin: EdgeInsets.only(bottom: SizeConfig.height * 0.02),
          padding: EdgeInsets.all(SizeConfig.width * 0.04),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary.withOpacity(0.1), width: 2),
                    ),
                    child: Hero(
                      tag: 'patient_${appointment.id}',
                      child: CircleAvatar(
                        radius: SizeConfig.width * 0.07,
                        backgroundImage: NetworkImage(appointment.patientImage),
                      ),
                    ),
                  ),
                  SizedBox(width: SizeConfig.width * 0.04),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment.patientName,
                          style: AppTextStyles.title18BlackW600,
                        ),
                        SizedBox(height: SizeConfig.height * 0.005),
                        Wrap(
                          spacing: SizeConfig.width * 0.04,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.access_time_rounded, size: 14, color: AppColors.textLight),
                                const SizedBox(width: 4),
                                Text(
                                  _formatTime(appointment.dateTime),
                                  style: AppTextStyles.title12Grey.copyWith(fontSize: 12),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.medical_services_outlined, size: 14, color: AppColors.textLight),
                                const SizedBox(width: 4),
                                Text(
                                  appointment.type,
                                  style: AppTextStyles.title12Grey.copyWith(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(appointment.status),
                ],
              ),
              if (appointment.status == AppointmentStatus.pending && (onAccept != null || onCancel != null)) ...[
                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (onCancel != null)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onCancel,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.error),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: Text('Cancel', style: AppTextStyles.title14BlackColorW400.copyWith(color: AppColors.error, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    if (onAccept != null && onCancel != null) const SizedBox(width: 12),
                    if (onAccept != null)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onAccept,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.success,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            elevation: 0,
                          ),
                          child: Text('Accept', style: AppTextStyles.title14BlackColorW400.copyWith(fontWeight: FontWeight.bold)),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour > 12 ? dateTime.hour - 12 : (dateTime.hour == 0 ? 12 : dateTime.hour);
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute $period';
  }

  Widget _buildStatusBadge(AppointmentStatus status) {
    Color color;
    String text;

    switch (status) {
      case AppointmentStatus.confirmed:
        color = AppColors.success;
        text = 'Confirmed';
        break;
      case AppointmentStatus.pending:
        color = AppColors.warning;
        text = 'Pending';
        break;
      case AppointmentStatus.cancelled:
        color = AppColors.error;
        text = 'Cancelled';
        break;
      case AppointmentStatus.completed:
        color = AppColors.primary;
        text = 'Completed';
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: AppTextStyles.title12BlackColorW400.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
