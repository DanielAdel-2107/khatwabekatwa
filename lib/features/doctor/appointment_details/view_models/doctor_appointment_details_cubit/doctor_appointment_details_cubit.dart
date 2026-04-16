import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'doctor_appointment_details_state.dart';

class DoctorAppointmentDetailsCubit extends Cubit<DoctorAppointmentDetailsState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  late AppointmentModel _currentAppointment;

  DoctorAppointmentDetailsCubit(AppointmentModel initialAppointment) 
      : super(DoctorAppointmentDetailsLoaded(initialAppointment)) {
    _currentAppointment = initialAppointment;
  }

  Future<void> loadAppointment({bool silent = false}) async {
    if (!silent) {
      emit(DoctorAppointmentDetailsLoading());
    }
    try {
      final response = await _supabase
          .from('appointments')
          .select('*, users!patient_id(full_name, image, email)')
          .eq('id', _currentAppointment.id)
          .single();

      _currentAppointment = AppointmentModel.fromJson(response);
      emit(DoctorAppointmentDetailsLoaded(_currentAppointment));
    } catch (e) {
      emit(DoctorAppointmentDetailsError('Failed to load appointment: ${e.toString()}'));
    }
  }

  Future<void> updateAppointmentStatus(AppointmentStatus newStatus) async {
    try {
      emit(DoctorAppointmentDetailsStatusLoading());

      await _supabase
          .from('appointments')
          .update({'status': newStatus.name})
          .eq('id', _currentAppointment.id);

      emit(DoctorAppointmentDetailsStatusUpdated(newStatus));
      
      // Refresh details in background
      await loadAppointment(silent: true);
    } catch (e) {
      emit(DoctorAppointmentDetailsError('Failed to update status: ${e.toString()}'));
    }
  }
}
