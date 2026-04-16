import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'analytics_state.dart';
import '../../models/analytics_snapshot_model.dart';

class AnalyticsCubit extends Cubit<AnalyticsState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();

  AnalyticsCubit() : super(AnalyticsInitial());

  Future<void> loadAnalytics() async {
    // Admin Authorization Check
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(AnalyticsError('Unauthorized access: Only Admin can view Analytics.'));
      return;
    }

    emit(AnalyticsLoading());

    try {
      // Fetch all required data concurrently
      final results = await Future.wait([
        // Requests: appointments table — status & date
        _supabase.from('appointments').select('status, appointment_date'),
        // Patients: patients table — count + diabetes_type
        _supabase.from('patients').select('id, diabetes_type'),
        // Doctors: doctors table — specialty, status, approved
        _supabase.from('doctors').select('specialty, status, approved'),
      ]);

      final List<dynamic> appointmentsData = results[0] as List<dynamic>;
      final List<dynamic> patientsData = results[1] as List<dynamic>;
      final List<dynamic> doctorsData = results[2] as List<dynamic>;

      // ─── 1. REQUESTS (Appointments) ───────────────────────────────────
      final requestStatusStats = <String, int>{};
      final requestsByDate = <String, int>{};

      for (var appt in appointmentsData) {
        final String status = appt['status']?.toString().toLowerCase() ?? 'pending';
        final String date = appt['appointment_date']?.toString().substring(0, 10) ?? 'Unknown';

        requestStatusStats[status] = (requestStatusStats[status] ?? 0) + 1;
        requestsByDate[date] = (requestsByDate[date] ?? 0) + 1;
      }

      // ─── 2. PATIENTS ──────────────────────────────────────────────────
      final patientsByDiabetesType = <String, int>{};
      for (var patient in patientsData) {
        final String type = patient['diabetes_type'] as String? ?? 'Unknown';
        patientsByDiabetesType[type] = (patientsByDiabetesType[type] ?? 0) + 1;
      }

      // ─── 3. DOCTORS ───────────────────────────────────────────────────
      final specialtyDistribution = <String, int>{};
      int pendingDoctors = 0;
      int approvedDoctors = 0;

      for (var doctor in doctorsData) {
        final String specialty = doctor['specialty'] as String? ?? 'Other';
        final String status = doctor['status']?.toString().toLowerCase() ?? 'pending';

        specialtyDistribution[specialty] = (specialtyDistribution[specialty] ?? 0) + 1;

        if (status == 'pending') {
          pendingDoctors++;
        } else if (status == 'approved') {
          approvedDoctors++;
        }
      }

      final snapshot = AnalyticsSnapshot(
        totalRequests: appointmentsData.length,
        requestStatusStats: requestStatusStats,
        requestsByDate: requestsByDate,
        totalPatients: patientsData.length,
        patientsByDiabetesType: patientsByDiabetesType,
        totalDoctors: doctorsData.length,
        pendingDoctors: pendingDoctors,
        approvedDoctors: approvedDoctors,
        specialtyDistribution: specialtyDistribution,
      );

      emit(AnalyticsLoaded(snapshot));
    } catch (e) {
      emit(AnalyticsError('Failed to load analytics: ${e.toString()}'));
    }
  }
}
