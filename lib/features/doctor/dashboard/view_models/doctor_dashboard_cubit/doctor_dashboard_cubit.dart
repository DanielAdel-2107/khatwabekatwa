import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'doctor_dashboard_state.dart';

class DoctorDashboardCubit extends Cubit<DoctorDashboardState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();

  DoctorDashboardCubit() : super(DoctorDashboardInitial());

  Future<void> loadDashboard() async {
    emit(DoctorDashboardLoading());

    try {
      final String? userId = _supabase.auth.currentUser?.id;

      if (userId == null) {
        emit(DoctorDashboardError('User not authenticated'));
        return;
      }

      // Concurrently fetch appointments and doctor profile
      final results = await Future.wait([
        _supabase
            .from('appointments')
            .select('*, users!patient_id(full_name, image, email)')
            .eq('doctor_id', userId)
            .order('appointment_date', ascending: true)
            .order('appointment_time', ascending: true),
        _supabase
            .from('doctors')
            .select('*, users!id(full_name, image)')
            .eq('id', userId)
            .single(),
      ]);

      final List<dynamic> appointmentsResponse = results[0] as List<dynamic>;
      final Map<String, dynamic> doctorResponse = results[1] as Map<String, dynamic>;

      final List<AppointmentModel> appointments = appointmentsResponse
          .map((data) => AppointmentModel.fromJson(data as Map<String, dynamic>))
          .toList();

      final doctor = DoctorModel.fromJson(doctorResponse);

      final today = appointments.where((a) => a.isToday).toList();
      final upcoming = appointments.where((a) => !a.isToday).toList();

      emit(DoctorDashboardLoaded(
        todayAppointments: today,
        upcomingAppointments: upcoming,
        doctor: doctor,
      ));
    } catch (e) {
      emit(DoctorDashboardError('Failed to load dashboard: ${e.toString()}'));
    }
  }

  void changeTab(int index) {
    if (state is DoctorDashboardLoaded) {
      emit((state as DoctorDashboardLoaded).copyWith(selectedTabIndex: index));
    }
  }
}
