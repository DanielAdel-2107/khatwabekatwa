import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/view_models/doctor_search_cubit/doctor_search_cubit.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/view_models/doctor_search_cubit/doctor_search_state.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/views/widgets/search_bar_widget.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/views/widgets/doctor_card_widget.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/views/widgets/filter_bottom_sheet.dart';

class DoctorSearchBody extends StatefulWidget {
  const DoctorSearchBody({super.key});

  @override
  State<DoctorSearchBody> createState() => _DoctorSearchBodyState();
}

class _DoctorSearchBodyState extends State<DoctorSearchBody> {
  final List<String> _specialties = [
    'All',
    ...AppConstants.medicalSpecialties,
  ];

  void _showFilters(BuildContext context, DoctorSearchSuccess? state) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FilterBottomSheet(
        initialSpecialty: state?.specialty,
        initialLocation: state?.location,
        initialRating: state?.minRating,
        onApply: (specialty, location, rating) {
          context.read<DoctorSearchCubit>().filterDoctors(
                specialty: specialty,
                location: location,
                minRating: rating,
              );
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DoctorSearchCubit()..loadInitialDoctors(),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: SizeConfig.height * 0.02),
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Find Your Doctor',
                        style: AppTextStyles.title22BlackW600,
                      ),
                      BlocBuilder<DoctorSearchCubit, DoctorSearchState>(
                        builder: (context, state) {
                          return IconButton(
                            onPressed: () => context.read<DoctorSearchCubit>().resetFilters(),
                            icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
                          );
                        },
                      ),
                    ],
                  ).animate().fade().slideX(begin: -0.1, end: 0),

                  SizedBox(height: SizeConfig.height * 0.03),

                  // Search Bar
                  BlocBuilder<DoctorSearchCubit, DoctorSearchState>(
                    builder: (context, state) {
                      final successState = state is DoctorSearchSuccess ? state : null;
                      return SearchBarWidget(
                        onSearch: (query) {
                          context.read<DoctorSearchCubit>().filterDoctors(query: query);
                        },
                        onFilterTap: () => _showFilters(context, successState),
                      );
                    },
                  ).animate().fade(delay: 100.ms).slideY(begin: 0.1, end: 0),

                  SizedBox(height: SizeConfig.height * 0.025),

                  // Specialty Filter
                  SizedBox(
                    height: 45,
                    child: BlocBuilder<DoctorSearchCubit, DoctorSearchState>(
                      builder: (context, state) {
                        final currentSpecialty =
                            state is DoctorSearchSuccess ? (state.specialty ?? 'All') : 'All';
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: _specialties.length,
                          itemBuilder: (context, index) {
                            final specialty = _specialties[index];
                            final isSelected = currentSpecialty == specialty;
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: GestureDetector(
                                onTap: () {
                                  context
                                      .read<DoctorSearchCubit>()
                                      .filterDoctors(specialty: specialty);
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppColors.primary : Colors.white,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: AppColors.primary.withOpacity(0.3),
                                              blurRadius: 8,
                                              offset: const Offset(0, 4),
                                            )
                                          ]
                                        : [],
                                  ),
                                  child: Center(
                                    child: Text(
                                      specialty,
                                      style: isSelected
                                          ? AppTextStyles.title14WhiteW600
                                          : AppTextStyles.title14BlackW600.copyWith(color: AppColors.textLight),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ).animate().fade(delay: 200.ms).slideX(begin: 0.1, end: 0),

                  SizedBox(height: SizeConfig.height * 0.025),

                  // Results Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Available Doctors',
                        style: AppTextStyles.title18BlackW600,
                      ),
                      BlocBuilder<DoctorSearchCubit, DoctorSearchState>(
                        builder: (context, state) {
                          if (state is DoctorSearchSuccess) {
                            return Text(
                              '${state.doctors.length} results',
                              style: AppTextStyles.title12Grey,
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ).animate().fade(delay: 300.ms),

                  SizedBox(height: SizeConfig.height * 0.02),
                ],
              ),
            ),

            // Doctors List
            Expanded(
              child: BlocBuilder<DoctorSearchCubit, DoctorSearchState>(
                builder: (context, state) {
                  if (state is DoctorSearchLoading) {
                    return Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    );
                  } else if (state is DoctorSearchSuccess) {
                    if (state.doctors.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off_rounded,
                                size: 80, color: AppColors.textLight.withOpacity(0.3)),
                            SizedBox(height: 16),
                            Text('No doctors found', style: AppTextStyles.title18BlackW600.copyWith(color: AppColors.textLight)),
                          ],
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: EdgeInsets.fromLTRB(SizeConfig.width * 0.05, 0, SizeConfig.width * 0.05, 100),
                      physics: const BouncingScrollPhysics(),
                      itemCount: state.doctors.length,
                      itemBuilder: (context, index) {
                        final doctor = state.doctors[index];
                        return DoctorCardWidget(
                          doctor: doctor,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              RouteNames.doctorProfileScreen,
                              arguments: doctor,
                            );
                          },
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
