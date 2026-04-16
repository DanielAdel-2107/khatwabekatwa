import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:khatwabekatwa/core/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'user_management_state.dart';

class UserManagementCubit extends Cubit<UserManagementState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  StreamSubscription? _usersSubscription;

  UserManagementCubit() : super(UserManagementInitial());

  void getPatients() {
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(const UserManagementError('Unauthorized: Admin access only.'));
      return;
    }

    emit(UserManagementLoading());

    _usersSubscription?.cancel();
    _usersSubscription = _supabase
        .from('users')
        .stream(primaryKey: ['id'])
        .order('full_name', ascending: true)
        .listen((data) {
          _refreshPatients();
        }, onError: (e) {
          emit(UserManagementError('Error in users stream: ${e.toString()}'));
        });
  }

  Future<void> _refreshPatients() async {
    try {
      final response = await _supabase
          .from('users')
          .select('*, patients(*)')
          .eq('role', 'patient')
          .order('full_name', ascending: true);

      final List<dynamic> data = response as List<dynamic>;
      final List<UserModel> patients = data.map((json) => UserModel.fromJson(json)).toList();

      String currentSearch = '';
      if (state is UserManagementLoaded) {
        currentSearch = (state as UserManagementLoaded).searchQuery;
      }

      final filtered = patients.where((u) {
        return u.fullName.toLowerCase().contains(currentSearch.toLowerCase()) || 
               u.email.toLowerCase().contains(currentSearch.toLowerCase());
      }).toList();

      emit(UserManagementLoaded(
        patients: patients,
        filteredPatients: filtered,
        searchQuery: currentSearch,
      ));
    } catch (e) {
      emit(UserManagementError('Error refreshing patients: ${e.toString()}'));
    }
  }

  void searchPatients(String query) {
    if (state is UserManagementLoaded) {
      final currentState = state as UserManagementLoaded;
      final q = query.toLowerCase();

      final filtered = currentState.patients.where((u) {
        return u.fullName.toLowerCase().contains(q) || u.email.toLowerCase().contains(q);
      }).toList();

      emit(currentState.copyWith(
        searchQuery: query,
        filteredPatients: filtered,
      ));
    }
  }

  Future<void> deletePatient(String userId) async {
    emit(UserManagementActionLoading());
    try {
      await _supabase.from('users').delete().eq('id', userId);
      // الداتا ستتحدث تلقائياً عبر الـ Stream
      emit(const UserManagementSuccess('Patient deleted successfully!'));
    } catch (e) {
      emit(UserManagementError('Deletion failed: ${e.toString()}'));
    }
  }

  @override
  Future<void> close() {
    _usersSubscription?.cancel();
    return super.close();
  }
}
