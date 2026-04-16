import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'doctor_appointments_state.dart';

class DoctorAppointmentsListCubit extends Cubit<DoctorAppointmentsListState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  
  DoctorAppointmentsListCubit() : super(DoctorAppointmentsListInitial());

  Future<void> loadAppointments({String status = 'all', bool silent = false}) async {
    // If silent is true, we don't emit Loading to avoid full-screen spinner
    if (!silent && state is! DoctorAppointmentsListLoaded) {
      emit(DoctorAppointmentsListLoading());
    }

    try {
      final String? userId = _supabase.auth.currentUser?.id;

      if (userId == null) {
        emit(DoctorAppointmentsListError('User not authenticated'));
        return;
      }

      // Start building the query
      var query = _supabase
          .from('appointments')
          .select('*, users!patient_id(full_name, image, email)')
          .eq('doctor_id', userId);

      if (status != 'all') {
        query = query.eq('status', status);
      }

      // Execute with ordering
      final List<dynamic> response = await query
          .order('appointment_date', ascending: true)
          .order('appointment_time', ascending: true);

      final appointments = response
          .map((item) => AppointmentModel.fromJson(item as Map<String, dynamic>))
          .toList();

      emit(DoctorAppointmentsListLoaded(appointments, status));
    } catch (e) {
      emit(DoctorAppointmentsListError('Failed to load appointments: ${e.toString()}'));
    }
  }

  void filterByStatus(String status) {
    loadAppointments(status: status);
  }

  Future<void> updateAppointmentStatus({
    required String appointmentId,
    required AppointmentStatus newStatus,
    required String currentFilter,
  }) async {
    try {
      // Show global loading overlay via UI Listener
      emit(DoctorAppointmentsListStatusLoading());

      // Perform the update
      await _supabase
          .from('appointments')
          .update({'status': newStatus.name})
          .eq('id', appointmentId);

      // Signal success to the UI (dismiss loading + show success alert)
      emit(DoctorAppointmentsListStatusUpdated(newStatus));

      // Refresh the list silently (background only)
      await loadAppointments(status: currentFilter, silent: true);
    } catch (e) {
      emit(DoctorAppointmentsListError('Failed to update status: ${e.toString()}'));
    }
  }
}
