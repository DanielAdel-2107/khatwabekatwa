import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/appointments/view_models/patient_appointments_cubit/patient_appointments_cubit.dart';
import 'package:khatwabekatwa/features/patient/appointments/view_models/patient_appointments_cubit/patient_appointments_state.dart';
import 'package:khatwabekatwa/features/patient/appointments/views/widgets/appointment_card.dart';

class AppointmentsScreenBody extends StatelessWidget {
  const AppointmentsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('My Appointments', style: AppTextStyles.title20BlackW600),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<PatientAppointmentsCubit, PatientAppointmentsState>(
        builder: (context, state) {
          if (state is PatientAppointmentsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PatientAppointmentsFailure) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline_rounded, size: 60, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(state.message, 
                         textAlign: TextAlign.center,
                         style: AppTextStyles.title16BlackBold),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<PatientAppointmentsCubit>().fetchAppointments(),
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is PatientAppointmentsSuccess) {
            if (state.appointments.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 80, color: AppColors.textLight),
                    const SizedBox(height: 16),
                    Text('No appointments yet', style: AppTextStyles.title18BlackW600),
                    const SizedBox(height: 8),
                    Text('Your booked sessions will appear here', style: AppTextStyles.title14Grey),
                  ],
                ),
              );
            }
            
            return ListView.builder(
              padding: EdgeInsets.fromLTRB(
                SizeConfig.width * 0.05, 
                0, 
                SizeConfig.width * 0.05, 
                100, // Padding for bottom nav
              ),
              itemCount: state.appointments.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return AppointmentCard(appointment: state.appointments[index]);
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
