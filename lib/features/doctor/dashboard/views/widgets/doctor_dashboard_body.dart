import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/view_models/doctor_dashboard_cubit/doctor_dashboard_cubit.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/view_models/doctor_dashboard_cubit/doctor_dashboard_state.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/views/widgets/appointment_card.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/views/widgets/doctor_header.dart';
import 'package:khatwabekatwa/core/widgets/loading_widget.dart';

import 'dart:math' as math;
import 'dart:ui';

class DoctorDashboardBody extends StatefulWidget {
  const DoctorDashboardBody({super.key});

  @override
  State<DoctorDashboardBody> createState() => _DoctorDashboardBodyState();
}

class _DoctorDashboardBodyState extends State<DoctorDashboardBody> with SingleTickerProviderStateMixin {
  late AnimationController _bgAnimationController;

  @override
  void initState() {
    super.initState();
    _bgAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _bgAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildAnimatedBackground(),
        BlocBuilder<DoctorDashboardCubit, DoctorDashboardState>(
          builder: (context, state) {
            if (state is DoctorDashboardLoading) {
              return const Center(child: LoadingWidget());
            } else if (state is DoctorDashboardLoaded) {
              return Column(
                children: [
                  DoctorHeader(doctor: state.doctor),
                  SizedBox(height: SizeConfig.height * 0.01),
                  _buildTabSwitcher(context, state.selectedTabIndex),
                  SizedBox(height: SizeConfig.height * 0.02),
                  Expanded(
                    child: _buildAppointmentList(state),
                  ),
                ],
              );
            } else if (state is DoctorDashboardError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _bgAnimationController,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: -100 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 60),
              right: -100 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 60),
              child: _buildBlurCircle(AppColors.primary.withOpacity(0.1), 300),
            ),
            Positioned(
              bottom: 120 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 50),
              left: -60 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 50),
              child: _buildBlurCircle(const Color(0xFFC084FC).withOpacity(0.08), 260),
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

  Widget _buildTabSwitcher(BuildContext context, int selectedIndex) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.divider.withOpacity(0.5),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          _buildTabItem(context, 'Today', 0, selectedIndex),
          _buildTabItem(context, 'Upcoming', 1, selectedIndex),
        ],
      ),
    );
  }

  Widget _buildTabItem(BuildContext context, String title, int index, int selectedIndex) {
    final isSelected = index == selectedIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () => context.read<DoctorDashboardCubit>().changeTab(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.background : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    )
                  ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: isSelected
                ? AppTextStyles.title16BlackBold.copyWith(color: AppColors.primary)
                : AppTextStyles.title16Grey.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  Widget _buildAppointmentList(DoctorDashboardLoaded state) {
    final appointments = state.selectedTabIndex == 0 
        ? state.todayAppointments 
        : state.upcomingAppointments;

    return RefreshIndicator(
      onRefresh: () => context.read<DoctorDashboardCubit>().loadDashboard(),
      color: AppColors.primary,
      child: appointments.isEmpty
          ? ListView(
              children: [
                SizedBox(height: SizeConfig.height * 0.2),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 64, color: AppColors.textLight.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No appointments found',
                        style: AppTextStyles.title18Grey,
                      ),
                    ],
                  ),
                ),
              ],
            )
          : ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05, vertical: 10),
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                return AppointmentCard(
                  appointment: appointments[index],
                  index: index,
                );
              },
            ),
    );
  }
}

// Minimal extension to handle transparent color if not defined
extension ColorExtension on AppColors {
  static const Color white = Colors.white;
}
