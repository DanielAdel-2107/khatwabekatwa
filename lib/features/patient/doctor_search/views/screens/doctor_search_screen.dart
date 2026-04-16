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
import 'package:khatwabekatwa/features/home/views/widgets/home_bottom_nav.dart';

class DoctorSearchScreen extends StatefulWidget {
  const DoctorSearchScreen({super.key});

  @override
  State<DoctorSearchScreen> createState() => _DoctorSearchScreenState();
}

class _DoctorSearchScreenState extends State<DoctorSearchScreen> {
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
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            SafeArea(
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
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (Navigator.canPop(context)) {
                                      Navigator.pop(context);
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.05),
                                          blurRadius: 10,
                                        )
                                      ],
                                    ),
                                    child: Icon(Icons.arrow_back_ios_new_rounded,
                                        size: 20, color: AppColors.textPrimary),
                                  ),
                                ),
                                SizedBox(width: SizeConfig.width * 0.04),
                                Text(
                                  'Find Your Doctor',
                                  style: AppTextStyles.title22BlackW600,
                                ),
                              ],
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

                        // Active Filters Chips
                        BlocBuilder<DoctorSearchCubit, DoctorSearchState>(
                          builder: (context, state) {
                            if (state is DoctorSearchSuccess &&
                                ((state.location != null && state.location != 'All') ||
                                    state.minRating != null)) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: SizedBox(
                                  height: 35,
                                  child: ListView(
                                    scrollDirection: Axis.horizontal,
                                    children: [
                                      if (state.location != null && state.location != 'All')
                                        _buildActiveFilterChip(state.location!, () {
                                          context.read<DoctorSearchCubit>().filterDoctors(location: 'All');
                                        }),
                                      if (state.minRating != null && state.minRating! > 0)
                                        _buildActiveFilterChip('⭐ ${state.minRating!}+', () {
                                          context.read<DoctorSearchCubit>().filterDoctors(minRating: 0);
                                        }),
                                    ],
                                  ),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),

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
                                  SizedBox(height: 8),
                                  Text('Try adjusting your search or filters', style: AppTextStyles.title14Grey),
                                ],
                              ).animate().fade().scale(),
                            );
                          }
                          return ListView.builder(
                            padding: EdgeInsets.fromLTRB(SizeConfig.width * 0.05, 0, SizeConfig.width * 0.05, SizeConfig.height * 0.12),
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
                        } else if (state is DoctorSearchFailure) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.error_outline_rounded, size: 60, color: Colors.red.shade300),
                                SizedBox(height: 16),
                                Text(state.message, style: AppTextStyles.title16Grey),
                                TextButton(
                                  onPressed: () => context.read<DoctorSearchCubit>().loadInitialDoctors(),
                                  child: const Text('Try Again'),
                                ),
                              ],
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            // Floating Bottom Nav
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: HomeBottomNav(
                currentIndex: 1,
                onTap: (index) {
                  if (index == 0) {
                    Navigator.pushNamedAndRemoveUntil(context, RouteNames.dashboardScreen, (route) => false);
                  } else if (index == 2) {
                    Navigator.pushNamed(context, RouteNames.patientAppointmentsScreen);
                  } else if (index == 3) {
                    Navigator.pushNamed(context, RouteNames.chatListScreen);
                  } else if (index == 4) {
                    Navigator.pushNamed(context, RouteNames.settingsScreen);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveFilterChip(String label, VoidCallback onDelete) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTextStyles.title12PrimaryColorW500),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onDelete,
            child: Icon(Icons.close_rounded, size: 14, color: AppColors.primary.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }
}
