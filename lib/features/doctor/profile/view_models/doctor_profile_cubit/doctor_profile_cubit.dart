import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'doctor_profile_state.dart';

class DoctorProfileCubit extends Cubit<DoctorProfileState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();

  DoctorProfileCubit() : super(DoctorProfileInitial());

  Future<void> loadProfile() async {
    emit(DoctorProfileLoading());

    try {
      final String? userId = _supabase.auth.currentUser?.id;

      if (userId == null) {
        emit(DoctorProfileError('User not authenticated'));
        return;
      }

      // Fetch concurrent data: Profile, Unique Patients, and Reviews
      // Explicitly specify <dynamic> to solve type inference issues with different Future types
      final results = await Future.wait<dynamic>([
        _supabase
            .from('doctors')
            .select('*, users(full_name, image)')
            .eq('id', userId)
            .single(),
        _supabase
            .from('appointments')
            .select('patient_id')
            .eq('doctor_id', userId),
        _supabase
            .from('doctor_reviews')
            .select('rating')
            .eq('doctor_id', userId),
      ]);

      final profileResponse = results[0] as Map<String, dynamic>?;
      final appointmentsResponse = results[1] as List<dynamic>? ?? [];
      final reviewsResponse = results[2] as List<dynamic>? ?? [];

      if (profileResponse == null) {
        emit(DoctorProfileError('Doctor Profile not found in database.'));
        return;
      }

      // Calculate unique patients safely
      final uniquePatients = appointmentsResponse
          .where((item) => item is Map && item['patient_id'] != null)
          .map((item) => (item as Map)['patient_id'].toString())
          .toSet()
          .length;

      // Calculate average rating safely
      double averageRating = 0.0;
      if (reviewsResponse.isNotEmpty) {
        double totalRating = 0.0;
        int validReviewsCount = 0;
        
        for (var item in reviewsResponse) {
          if (item is Map && item['rating'] != null) {
            String r = item['rating'].toString();
            double? parsedR = double.tryParse(r);
            if (parsedR != null) {
              totalRating += parsedR;
              validReviewsCount++;
            }
          }
        }
        
        if (validReviewsCount > 0) {
          averageRating = totalRating / validReviewsCount;
        }
      }

      final doctor = DoctorModel.fromJson(profileResponse).copyWith(
        patientsCount: uniquePatients,
        rating: averageRating,
        reviewCount: reviewsResponse.length,
      );
      
      emit(DoctorProfileLoaded(doctor));
    } catch (e) {
      String errorMessage = e.toString();
      if (e is PostgrestException) {
        errorMessage = 'Database Error: ${e.message} (${e.code})';
      }
      emit(DoctorProfileError(errorMessage));
    }
  }

  Future<void> logout() async {
    await _supabase.auth.signOut();
    emit(DoctorProfileLoggedOut());
  }
}
