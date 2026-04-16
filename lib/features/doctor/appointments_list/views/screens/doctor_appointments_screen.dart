import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/appointments_list/view_models/doctor_appointments_cubit/doctor_appointments_cubit.dart';
import 'package:khatwabekatwa/features/doctor/appointments_list/view_models/doctor_appointments_cubit/doctor_appointments_state.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/views/widgets/appointment_card.dart';
import 'package:khatwabekatwa/core/widgets/loading_widget.dart';
import 'dart:ui';
import 'dart:math' as math;

class DoctorAppointmentsScreen extends StatefulWidget {
  const DoctorAppointmentsScreen({super.key});

  @override
  State<DoctorAppointmentsScreen> createState() =>
      _DoctorAppointmentsScreenState();
}

class _DoctorAppointmentsScreenState extends State<DoctorAppointmentsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _bgAnimationController;

  final List<Map<String, String>> statuses = [
    {'label': 'All', 'value': 'all'},
    {'label': 'Pending', 'value': 'pending'},
    {'label': 'Accepted', 'value': 'confirmed'},
    {'label': 'Completed', 'value': 'completed'},
    {'label': 'Cancelled', 'value': 'cancelled'},
  ];

  @override
  void initState() {
    super.initState();
    _bgAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
  }

  @override
  void dispose() {
    _bgAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child:
          BlocListener<
            DoctorAppointmentsListCubit,
            DoctorAppointmentsListState
          >(
            listener: (context, state) {
              if (state is DoctorAppointmentsListStatusLoading) {
                CustomQuickAlert.loading();
              } else if (state is DoctorAppointmentsListStatusUpdated) {
                CustomQuickAlert.dismiss();
                CustomQuickAlert.success(
                  message:
                      'Appointment status updated to ${state.newStatus.name}',
                );
              } else if (state is DoctorAppointmentsListError) {
                CustomQuickAlert.dismiss();
                CustomQuickAlert.error(message: state.message);
              }
            },
            child: Stack(
              children: [
                _buildAnimatedBackground(),
                Column(
                  children: [
                    _buildHeader(),
                    _buildFilterBar(),
                    Expanded(child: _buildAppointmentsList()),
                  ],
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _bgAnimationController,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top:
                  200 +
                  (math.sin(_bgAnimationController.value * 2 * math.pi) * 50),
              right:
                  -50 +
                  (math.cos(_bgAnimationController.value * 2 * math.pi) * 50),
              child: _buildBlurCircle(
                const Color(0xFF818CF8).withOpacity(0.05),
                320,
              ),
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
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(color: Colors.transparent),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.width * 0.05,
        SizeConfig.height * 0.02,
        SizeConfig.width * 0.05,
        SizeConfig.height * 0.01,
      ),
      child: Row(
        children: [
          FadeInDown(
            child: Text('Appointments', style: AppTextStyles.title28BlackW700),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return BlocBuilder<
      DoctorAppointmentsListCubit,
      DoctorAppointmentsListState
    >(
      buildWhen: (previous, current) => current is DoctorAppointmentsListLoaded,
      builder: (context, state) {
        final currentFilter = state is DoctorAppointmentsListLoaded
            ? state.selectedStatus
            : 'all';

        return Container(
          height: 60,
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
            itemCount: statuses.length,
            itemBuilder: (context, index) {
              final status = statuses[index];
              final isSelected = currentFilter == status['value'];

              return GestureDetector(
                onTap: () => context
                    .read<DoctorAppointmentsListCubit>()
                    .filterByStatus(status['value']!),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 0,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.divider.withOpacity(0.3),
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                  ),
                  child: Text(
                    status['label']!,
                    style: AppTextStyles.title16BlackBold.copyWith(
                      color: isSelected ? Colors.white : AppColors.textLight,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildAppointmentsList() {
    return BlocBuilder<
      DoctorAppointmentsListCubit,
      DoctorAppointmentsListState
    >(
      builder: (context, state) {
        if (state is DoctorAppointmentsListLoading) {
          return const Center(child: LoadingWidget());
        } else if (state is DoctorAppointmentsListLoaded) {
          if (state.appointments.isEmpty) {
            return _buildEmptyState();
          }
          return RefreshIndicator(
            onRefresh: () => context
                .read<DoctorAppointmentsListCubit>()
                .loadAppointments(status: state.selectedStatus),
            color: AppColors.primary,
            child: ListView.builder(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.05,
                vertical: 10,
              ),
              itemCount: state.appointments.length,
              itemBuilder: (context, index) {
                final appointment = state.appointments[index];
                return AppointmentCard(
                  appointment: appointment,
                  index: index,
                  onAccept: () {
                    context
                        .read<DoctorAppointmentsListCubit>()
                        .updateAppointmentStatus(
                          appointmentId: appointment.id,
                          newStatus: AppointmentStatus.confirmed,
                          currentFilter: state.selectedStatus,
                        );
                  },
                  onCancel: () {
                    _showCancelConfirmation(
                      context,
                      appointment.id,
                      state.selectedStatus,
                    );
                  },
                );
              },
            ),
          );
        } else if (state is DoctorAppointmentsListError) {
          return Center(
            child: Text(state.message, style: AppTextStyles.title16Grey),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  void _showCancelConfirmation(
    BuildContext context,
    String appointmentId,
    String currentFilter,
  ) {
    CustomQuickAlert.warning(
      message: 'Are you sure you want to cancel this appointment?',
      confirmText: 'Yes, Cancel',
      onConfirm: () {
        context.read<DoctorAppointmentsListCubit>().updateAppointmentStatus(
          appointmentId: appointmentId,
          newStatus: AppointmentStatus.cancelled,
          currentFilter: currentFilter,
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_busy_rounded,
            size: 80,
            color: AppColors.textLight.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No appointments found for this status',
            style: AppTextStyles.title16Grey,
          ),
        ],
      ),
    );
  }
}
