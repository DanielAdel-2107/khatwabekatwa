import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'doctor_rating_state.dart';

class DoctorRatingCubit extends Cubit<DoctorRatingState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();

  DoctorRatingCubit() : super(DoctorRatingInitial());

  Future<void> submitRating({
    required String doctorId,
    required int rating,
    String? comment,
  }) async {
    emit(DoctorRatingLoading());

    try {
      final String? userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        emit(DoctorRatingError('يرجى تسجيل الدخول أولاً'));
        return;
      }

      // 1. Ensure user exists in patients table (Foreign Key requirement)
      final patientCheck = await _supabase
          .from('patients')
          .select('id')
          .eq('id', userId)
          .maybeSingle();

      if (patientCheck == null) {
        // If they don't exist in patients table, they might be a new user or a doctor
        // We'll try to create a basic record in patients table if they are supposed to be a patient
        try {
          await _supabase.from('patients').insert({
            'id': userId,
            'diabetes_type': 'Not Specified',
          });
        } catch (e) {
          emit(DoctorRatingError('Sorry, doctors cannot rate other doctors through a doctor account.'));
          return;
        }
      }

      // 2. Upsert the review
      await _supabase.from('doctor_reviews').upsert({
        'doctor_id': doctorId,
        'patient_id': userId,
        'rating': rating,
        'comment': comment ?? '',
        'created_at': DateTime.now().toIso8601String(),
      }, onConflict: 'doctor_id, patient_id');

      // 3. Recalculate average
      final reviewsResponse = await _supabase
          .from('doctor_reviews')
          .select('rating')
          .eq('doctor_id', doctorId);

      final reviews = reviewsResponse as List<dynamic>;
      double totalRating = 0.0;
      int count = reviews.length;

      for (var item in reviews) {
        totalRating += (item['rating'] as num).toDouble();
      }

      double finalRating = count > 0 ? (totalRating / count) : 0.0;

      // 4. Update doctor aggregate
      await _supabase.from('doctors').update({
        'rating': finalRating,
        'review_count': count,
      }).eq('id', doctorId);

      emit(DoctorRatingSuccess(finalRating, count));
    } catch (e) {
      print('Rating Error: $e');
      emit(DoctorRatingError('An error occurred while submitting your rating. Please try again.'));
    }
  }
}
