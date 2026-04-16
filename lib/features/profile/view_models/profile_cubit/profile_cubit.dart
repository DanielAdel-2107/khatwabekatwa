import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';
import 'package:khatwabekatwa/features/profile/view_models/profile_cubit/profile_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  final _supabase = Supabase.instance.client;

  Future<void> fetchProfile() async {
    emit(ProfileLoading());
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        emit(ProfileLoggedOut());
        return;
      }

      final userDoc = await _supabase
          .from('users')
          .select('full_name, role, image')
          .eq('id', userId)
          .single();

      final patientDoc = await _supabase
          .from('patients')
          .select('height, weight, age, isf, carb_ratio, target_sugar, diabetes_type')
          .eq('id', userId)
          .single();

      final user = UserProfileModel(
        name: userDoc['full_name'] ?? 'User',
        email: _supabase.auth.currentUser?.email ?? '',
        image: userDoc['image'] ?? '',
        height: (patientDoc['height'] as num?)?.toDouble() ?? 0.0,
        weight: (patientDoc['weight'] as num?)?.toDouble() ?? 0.0,
        age: (patientDoc['age'] as int?) ?? 0,
        isf: (patientDoc['isf'] as num?)?.toDouble() ?? 50.0,
        carbRatio: (patientDoc['carb_ratio'] as num?)?.toDouble() ?? 15.0,
        targetSugar: (patientDoc['target_sugar'] as num?)?.toDouble() ?? 100.0,
        diabetesType: patientDoc['diabetes_type'] ?? '',
      );

      emit(ProfileLoaded(user));
    } catch (e) {
      emit(ProfileLoaded(const UserProfileModel(
        name: 'User',
        email: '',
        image: '',
        height: 0.0,
        weight: 0.0,
      )));
    }
  }

  Future<void> saveProfile({
    required String name,
    required double height,
    required double weight,
    required double isf,
    required double carbRatio,
    required double targetSugar,
  }) async {
    // Get current user if available, or create a minimal one from the params
    final currentUser = state is ProfileLoaded
        ? (state as ProfileLoaded).user
        : state is ProfileUpdateSuccess
            ? (state as ProfileUpdateSuccess).user
            :  UserProfileModel(name: '', email: '', image: '',height: 0,weight: 0,age: 0,isf: 0,carbRatio: 0,targetSugar: 0,diabetesType: '');

    emit(ProfileLoading());

    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        emit(ProfileLoggedOut());
        return;
      }

      // Update users table
      await _supabase
          .from('users')
          .update({'full_name': name})
          .eq('id', userId);

      // Update patients table
      await _supabase.from('patients').update({
        'height': height,
        'weight': weight,
        'isf': isf,
        'carb_ratio': carbRatio,
        'target_sugar': targetSugar,
      }).eq('id', userId);

      final updatedUser = currentUser.copyWith(
        name: name,
        height: height,
        weight: weight,
        isf: isf,
        carbRatio: carbRatio,
        targetSugar: targetSugar,
      );

      emit(ProfileUpdateSuccess(updatedUser));
    } catch (e) {
      emit(ProfileError('Failed to save profile: $e'));
    }
  }

  Future<void> logout() async {
    emit(ProfileLoading());
    try {
      await _supabase.auth.signOut();
      emit(ProfileLoggedOut());
    } catch (e) {
      emit(ProfileLoggedOut());
    }
  }
}
