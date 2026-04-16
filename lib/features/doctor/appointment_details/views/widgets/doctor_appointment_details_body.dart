import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import 'package:intl/intl.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/appointment_details/view_models/doctor_appointment_details_cubit/doctor_appointment_details_cubit.dart';
import 'package:khatwabekatwa/features/doctor/appointment_details/view_models/doctor_appointment_details_cubit/doctor_appointment_details_state.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';
import 'dart:ui';
import 'dart:math' as math;
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_cubit.dart';

class DoctorAppointmentDetailsBody extends StatefulWidget {
  const DoctorAppointmentDetailsBody({super.key});

  @override
  State<DoctorAppointmentDetailsBody> createState() => _DoctorAppointmentDetailsBodyState();
}

class _DoctorAppointmentDetailsBodyState extends State<DoctorAppointmentDetailsBody> with SingleTickerProviderStateMixin {
  late AnimationController _bgAnimationController;

  @override
  void initState() {
    super.initState();
    _bgAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    _bgAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DoctorAppointmentDetailsCubit, DoctorAppointmentDetailsState>(
      listener: (context, state) {
        if (state is DoctorAppointmentDetailsStatusLoading) {
          CustomQuickAlert.loading();
        } else if (state is DoctorAppointmentDetailsStatusUpdated) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.success(
            message: 'Appointment status updated to ${state.newStatus.name}',
          );
        } else if (state is DoctorAppointmentDetailsError) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.error(
            message: state.message,
          );
        }
      },
      builder: (context, state) {
        if (state is DoctorAppointmentDetailsLoaded) {
          return Stack(
            children: [
              _buildAnimatedBackground(),
              _buildContent(context, state.appointment),
              _buildHeader(context),
            ],
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _bgAnimationController,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: -100 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 80),
              left: -100 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 80),
              child: _buildBlurCircle(AppColors.primary.withOpacity(0.07), 400),
            ),
            Positioned(
              bottom: -50 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 70),
              right: -50 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 70),
              child: _buildBlurCircle(const Color(0xFFC084FC).withOpacity(0.06), 350),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBlurCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
        child: Container(color: Colors.transparent),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, AppointmentModel appointment) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          SizedBox(height: SizeConfig.height * 0.1),
          _buildPatientHero(appointment),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
            child: Column(
              children: [
                SizedBox(height: SizeConfig.height * 0.03),
                _buildStatusSection(appointment),
                SizedBox(height: SizeConfig.height * 0.03),
                _buildInfoGrid(appointment),
                SizedBox(height: SizeConfig.height * 0.03),
                _buildNotesSection(appointment),
                SizedBox(height: SizeConfig.height * 0.05),
                _buildActionButtons(context, appointment),
                SizedBox(height: SizeConfig.height * 0.05),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientHero(AppointmentModel appointment) {
    return Column(
      children: [
        FadeInDown(
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
            ),
            child: Hero(
              tag: 'patient_${appointment.id}',
              child: CircleAvatar(
                radius: SizeConfig.width * 0.18,
                backgroundImage: NetworkImage(appointment.patientImage),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        FadeInUp(
          child: Text(
            appointment.patientName,
            style: AppTextStyles.title24BlackBold,
          ),
        ),
        const SizedBox(height: 4),
        FadeInUp(
          delay: const Duration(milliseconds: 200),
          child: Text(
            appointment.patientEmail,
            style: AppTextStyles.title16Grey,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusSection(AppointmentModel appointment) {
    final statusColor = _getStatusColor(appointment.status);
    return FadeIn(
      delay: const Duration(milliseconds: 300),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: statusColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: statusColor.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(
              appointment.status.name.toUpperCase(),
              style: AppTextStyles.title14BlackBold.copyWith(color: statusColor, letterSpacing: 1.2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoGrid(AppointmentModel appointment) {
    return FadeInUp(
      delay: const Duration(milliseconds: 400),
      child: Row(
        children: [
          Expanded(child: _buildInfoCard(Icons.calendar_month_rounded, 'Date', DateFormat('dd MMM, yyyy').format(appointment.dateTime))),
          const SizedBox(width: 15),
          Expanded(child: _buildInfoCard(Icons.access_time_filled_rounded, 'Time', DateFormat('hh:mm a').format(appointment.dateTime))),
        ],
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 12),
          Text(label, style: AppTextStyles.title14Grey),
          const SizedBox(height: 4),
          Text(value, style: AppTextStyles.title16BlackBold),
        ],
      ),
    );
  }

  Widget _buildNotesSection(AppointmentModel appointment) {
    return FadeInUp(
      delay: const Duration(milliseconds: 500),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.6),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white.withOpacity(0.8)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.description_rounded, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text('Patient Notes', style: AppTextStyles.title18BlackBold),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              appointment.notes,
              style: AppTextStyles.title16Grey.copyWith(height: 1.5),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Divider(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Consultation Fee', style: AppTextStyles.title16Grey),
                Text('${appointment.pricePaid} EGP', style: AppTextStyles.title18BlackBold.copyWith(color: AppColors.primary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, AppointmentModel appointment) {
    if (appointment.status == AppointmentStatus.completed || appointment.status == AppointmentStatus.cancelled) {
      return const SizedBox.shrink();
    }

    return FadeIn(
      delay: const Duration(milliseconds: 600),
      child: Column(
        children: [
          if (appointment.status == AppointmentStatus.pending)
            _buildPrimaryButton(
              context,
              'Confirm Appointment',
              Colors.green,
              Icons.check_circle_rounded,
              () => context.read<DoctorAppointmentDetailsCubit>().updateAppointmentStatus(AppointmentStatus.confirmed),
            ),
          if (appointment.status == AppointmentStatus.confirmed)
            _buildPrimaryButton(
              context,
              'Mark as Completed',
              AppColors.primary,
              Icons.done_all_rounded,
              () => context.read<DoctorAppointmentDetailsCubit>().updateAppointmentStatus(AppointmentStatus.completed),
            ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _buildSecondaryButton(
                  'Cancel',
                  Colors.redAccent,
                  Icons.cancel_rounded,
                  () => _showCancelConfirmation(context),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildSecondaryButton(
                  'Chat',
                  Colors.blueAccent,
                  Icons.chat_bubble_rounded,
                  () {
                    context.read<ChatCubit>().getOrCreateChat(
                          patientId: appointment.patientId,
                          doctorId: context.read<ChatCubit>().currentUserId ?? '',
                        );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton(BuildContext context, String title, Color color, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Text(title, style: AppTextStyles.title18WhiteBold),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(String title, Color color, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(title, style: AppTextStyles.title16BlackBold.copyWith(color: color)),
          ],
        ),
      ),
    );
  }

  void _showCancelConfirmation(BuildContext context) {
    CustomQuickAlert.warning(
      message: 'Are you sure you want to cancel this appointment?',
      confirmText: 'Yes, Cancel',
      onConfirm: () {
        context.read<DoctorAppointmentDetailsCubit>().updateAppointmentStatus(AppointmentStatus.cancelled);
      },
    );
  }

  Color _getStatusColor(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.pending:
        return Colors.orange;
      case AppointmentStatus.confirmed:
        return Colors.green;
      case AppointmentStatus.completed:
        return AppColors.primary;
      case AppointmentStatus.cancelled:
        return Colors.red;
    }
  }
}
