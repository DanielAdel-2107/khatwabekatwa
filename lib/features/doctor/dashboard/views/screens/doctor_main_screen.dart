import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/doctor/appointments_list/views/screens/doctor_appointments_screen.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/view_models/doctor_dashboard_cubit/doctor_dashboard_cubit.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/views/screens/doctor_dashboard_screen.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/views/widgets/doctor_bottom_nav.dart';
import 'package:khatwabekatwa/features/doctor/appointments_list/view_models/doctor_appointments_cubit/doctor_appointments_cubit.dart';
import 'package:khatwabekatwa/features/doctor/profile/view_models/doctor_profile_cubit/doctor_profile_cubit.dart';
import 'package:khatwabekatwa/features/doctor/profile/views/screens/doctor_profile_screen.dart';

import 'package:khatwabekatwa/features/chat/view_models/chat_list_cubit/chat_list_cubit.dart';
import 'package:khatwabekatwa/features/chat/views/widgets/chat_list_body.dart';

class DoctorMainScreen extends StatefulWidget {
  const DoctorMainScreen({super.key});

  @override
  State<DoctorMainScreen> createState() => _DoctorMainScreenState();
}

class _DoctorMainScreenState extends State<DoctorMainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DoctorDashboardScreen(),
    const DoctorAppointmentsScreen(),
    const ChatListBody(),
    const DoctorProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => DoctorDashboardCubit()..loadDashboard()),
        BlocProvider(create: (context) => DoctorAppointmentsListCubit()..loadAppointments()),
        BlocProvider(create: (context) => DoctorProfileCubit()..loadProfile()),
        BlocProvider(create: (context) => ChatListCubit()),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: DoctorBottomNav(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
        extendBody: true,
      ),
    );
  }
}
