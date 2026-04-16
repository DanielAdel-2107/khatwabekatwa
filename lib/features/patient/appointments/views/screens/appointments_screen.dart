import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/appointments/view_models/patient_appointments_cubit/patient_appointments_cubit.dart';
import 'package:khatwabekatwa/features/patient/appointments/views/widgets/appointments_screen_body.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PatientAppointmentsCubit(getIt<SupabaseClient>())..fetchAppointments(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text('My Appointments', style: AppTextStyles.title20BlackW600),
          centerTitle: true,
        ),
        body: const AppointmentsScreenBody(),
      ),
    );
  }
}
