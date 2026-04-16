import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_list_cubit/chat_list_cubit.dart';
import 'package:khatwabekatwa/features/home/view_models/home_cubit/home_cubit.dart';
import 'package:khatwabekatwa/features/home/view_models/home_cubit/home_state.dart';
import 'package:khatwabekatwa/features/home/views/widgets/home_bottom_nav.dart';
import 'package:khatwabekatwa/features/home/views/widgets/home_screen_shimmer.dart';
import 'package:khatwabekatwa/features/home/views/widgets/home_screen_body.dart';
import 'package:khatwabekatwa/features/patient/appointments/view_models/patient_appointments_cubit/patient_appointments_cubit.dart';

import 'package:khatwabekatwa/features/patient/doctor_search/views/widgets/doctor_search_body.dart';
import 'package:khatwabekatwa/features/patient/appointments/views/widgets/appointments_screen_body.dart';
import 'package:khatwabekatwa/features/chat/views/widgets/chat_list_body.dart';
import 'package:khatwabekatwa/features/settings/views/widgets/settings_screen_body.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:khatwabekatwa/features/settings/view_models/settings_cubit/settings_cubit.dart';
import 'package:khatwabekatwa/features/settings/view_models/settings_cubit/settings_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => HomeCubit()..getUserData()),
        BlocProvider(create: (context) => SettingsCubit()..loadSettings()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<SettingsCubit, SettingsState>(
            listener: (context, state) {
              if (state is SettingsLoggedOut) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RouteNames.signInScreen,
                  (route) => false,
                );
              }
            },
          ),
        ],
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Scaffold(body: HomeScreenShimmer());
            }

            final user = state is HomeLoaded ? state.user : null;
            final currentIndex = state is HomeLoaded ? state.currentIndex : 0;

            return Scaffold(
              backgroundColor: AppColors.background,
              body: Stack(
                children: [
                  IndexedStack(
                    index: currentIndex,
                    children: [
                      HomeScreenBody(user: user),
                      const DoctorSearchBody(),
                      BlocProvider(
                        create: (context) =>
                            PatientAppointmentsCubit(getIt<SupabaseClient>())
                              ..fetchAppointments(),
                        child: const AppointmentsScreenBody(),
                      ),
                      BlocProvider(
                        create: (context) => ChatListCubit(),
                        child: const ChatListBody(),
                      ),
                      const SettingsScreenBody(),
                    ],
                  ),

                  // Floating Bottom Nav
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: HomeBottomNav(
                      currentIndex: currentIndex,
                      onTap: (index) {
                        context.read<HomeCubit>().changeTab(index);
                      },
                    ),
                  ).animate().slideY(
                    begin: 1.0,
                    end: 0,
                    duration: 800.ms,
                    curve: Curves.easeOutCubic,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
