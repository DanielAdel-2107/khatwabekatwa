import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/features/patient/appointments/models/patient_appointment_model.dart';
import 'package:khatwabekatwa/features/patient/appointments/view_models/patient_appointments_cubit/patient_appointments_state.dart';

class PatientAppointmentsCubit extends Cubit<PatientAppointmentsState> {
  final SupabaseClient _supabase;

  PatientAppointmentsCubit(this._supabase) : super(PatientAppointmentsInitial());

  Future<void> fetchAppointments() async {
    emit(PatientAppointmentsLoading());

    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      emit(PatientAppointmentsFailure('You must be logged in to view appointments.'));
      return;
    }

    try {
      final response = await _supabase
          .from('appointments')
          .select('*, doctor_info:users!appointments_doctor_id_fkey(full_name, image, doctors(specialty))')
          .eq('patient_id', userId)
          .order('appointment_date', ascending: false);

      log('Appointments Response: $response');

      final appointments = (response as List)
          .map((data) => PatientAppointmentModel.fromJson(data))
          .toList();

      emit(PatientAppointmentsSuccess(appointments: appointments));
    } catch (e) {
      log('Error fetching appointments: $e');
      emit(PatientAppointmentsFailure('Failed to load appointments: ${e.toString()}'));
    }
  }
}
