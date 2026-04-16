import 'package:animate_do/animate_do.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/profile/view_models/doctor_profile_cubit/doctor_profile_cubit.dart';
import 'package:khatwabekatwa/features/doctor/profile/view_models/doctor_profile_cubit/doctor_profile_state.dart';
import 'package:khatwabekatwa/features/doctor/profile/views/widgets/clinic_location_view.dart';
import 'package:khatwabekatwa/features/doctor/profile/views/widgets/profile_info_card.dart';
import 'package:khatwabekatwa/core/widgets/loading_widget.dart';

import 'dart:math' as math;
import 'dart:ui';

class DoctorProfileBody extends StatefulWidget {
  const DoctorProfileBody({super.key});

  @override
  State<DoctorProfileBody> createState() => _DoctorProfileBodyState();
}

class _DoctorProfileBodyState extends State<DoctorProfileBody> with SingleTickerProviderStateMixin {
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
        BlocBuilder<DoctorProfileCubit, DoctorProfileState>(
          builder: (context, state) {
            if (state is DoctorProfileLoading) {
              return const Center(child: LoadingWidget());
            } else if (state is DoctorProfileLoaded) {
              final doctor = state.doctor;
              return RefreshIndicator(
                onRefresh: () => context.read<DoctorProfileCubit>().loadProfile(),
                color: AppColors.primary,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(doctor),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: SizeConfig.height * 0.03),
                          _buildStats(doctor),
                          SizedBox(height: SizeConfig.height * 0.04),
                          _buildBio(doctor),
                          SizedBox(height: SizeConfig.height * 0.04),
                          ClinicLocationView(
                            location: doctor.location,
                            address: doctor.clinicAddress,
                          ),
                          SizedBox(height: SizeConfig.height * 0.05), // Added spacing after map
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
                      child: Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.red.withOpacity(0.5)),
                        ),
                        child: TextButton.icon(
                          onPressed: () {
                            CustomQuickAlert.warning(
                              title: "Logout",
                              message: "Are you sure you want to log out?",
                              confirmText: "Logout",
                              cancelText: "Cancel",
                              onConfirm: () {
                                context.read<DoctorProfileCubit>().logout();
                              },
                            );
                          },
                          icon: const Icon(Icons.logout_rounded, color: Colors.red),
                          label: Text(
                            "Sign Out",
                            style: AppTextStyles.title16BlackBold.copyWith(color: Colors.red),
                          ),
                          style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: SizeConfig.height * 0.12), // Space for Bottom Nav
                  ],
                ),
                ),
              );
            } else if (state is DoctorProfileError) {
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
              top: 100 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 40),
              right: -80 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 40),
              child: _buildBlurCircle(AppColors.primary.withOpacity(0.05), 250),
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
        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
        child: Container(color: Colors.transparent),
      ),
    );
  }

  Widget _buildHeader(dynamic doctor) {
    return Stack(
      children: [
        Container(
          height: SizeConfig.height * 0.35,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primary,
                AppColors.primary.withOpacity(0.8),
              ],
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(50),
              bottomRight: Radius.circular(50),
            ),
          ),
        ),
        Positioned(
          bottom: 30,
          left: 0,
          right: 0,
          child: Column(
            children: [
              FadeInDown(
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: SizeConfig.width * 0.15,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: doctor.image != null && doctor.image!.isNotEmpty
                        ? (doctor.image!.startsWith('http')
                            ? NetworkImage(doctor.image!)
                            : AssetImage(doctor.image!) as ImageProvider)
                        : null,
                    child: doctor.image == null || doctor.image!.isEmpty
                        ? Icon(Icons.person, size: SizeConfig.width * 0.15, color: Colors.grey)
                        : null,
                  ),
                ),
              ),
              SizedBox(height: 16),
              FadeInUp(
                child: Text(
                  doctor.name,
                  style: AppTextStyles.title24WhiteBold,
                ),
              ),
              const SizedBox(height: 4),
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  doctor.specialty,
                  style: AppTextStyles.title16White70,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStats(dynamic doctor) {
    return FadeIn(
      delay: const Duration(milliseconds: 400),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ProfileInfoCard(
            icon: Icons.star_rounded,
            label: 'Rating',
            value: doctor.rating == 0 ? 'N/A' : doctor.rating.toStringAsFixed(1),
            iconColor: Colors.amber,
          ),
          ProfileInfoCard(
            icon: Icons.work_history_rounded,
            label: 'Experience',
            value: '${doctor.experience} Yrs',
            iconColor: Colors.blue,
          ),
          ProfileInfoCard(
            icon: Icons.people_alt_rounded,
            label: 'Patients',
            value: doctor.patientsCount == 0 ? '0' : '${doctor.patientsCount}+',
            iconColor: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildBio(dynamic doctor) {
    return FadeInUp(
      duration: const Duration(milliseconds: 600),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Doctor',
            style: AppTextStyles.title18BlackBold,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Text(
            doctor.bio,
            style: AppTextStyles.title16Grey.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}
