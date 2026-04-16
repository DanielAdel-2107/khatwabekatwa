import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'doctor_management_state.dart';

class DoctorManagementCubit extends Cubit<DoctorManagementState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  StreamSubscription? _doctorsSubscription;

  DoctorManagementCubit() : super(DoctorManagementInitial());

  void streamDoctors() {
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(DoctorManagementError('Unauthorized: Only Admin can access this data.'));
      return;
    }

    emit(DoctorManagementLoading());

    _doctorsSubscription?.cancel();
    _doctorsSubscription = _supabase
        .from('doctors')
        .stream(primaryKey: ['id'])
        .listen((data) {
          _refreshDoctors();
        }, onError: (e) {
          emit(DoctorManagementError('Failed to sync doctors: ${e.toString()}'));
        });
  }

  Future<void> _refreshDoctors() async {
    try {
      final List<dynamic> response = await _supabase
          .from('doctors')
          .select('*, users(full_name, image)')
          .order('created_at', ascending: false);

      final List<DoctorModel> allDoctors =
          response.map((data) => DoctorModel.fromJson(data)).toList();

      final pending = allDoctors.where((doc) => doc.status == 'pending').toList();
      final approved = allDoctors.where((doc) => doc.status == 'approved').toList();
      final rejected = allDoctors.where((doc) => doc.status == 'rejected').toList();

      int currentTabIndex = 0;
      if (state is DoctorManagementLoaded) {
        currentTabIndex = (state as DoctorManagementLoaded).selectedTabIndex;
      }

      emit(DoctorManagementLoaded(
        pendingDoctors: pending,
        approvedDoctors: approved,
        rejectedDoctors: rejected,
        selectedTabIndex: currentTabIndex,
      ));
    } catch (e) {
      emit(DoctorManagementError('Failed to refresh doctors: ${e.toString()}'));
    }
  }

  Future<void> updateDoctorStatus(String doctorId, String newStatus) async {
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(DoctorManagementError('Unauthorized: Only Admin can perform this action.'));
      return;
    }

    emit(DoctorManagementActionLoading());
    bool isApproved = newStatus == 'approved';

    try {
      await _supabase
          .from('doctors')
          .update({'status': newStatus, 'approved': isApproved})
          .eq('id', doctorId);
      
      await _refreshDoctors();
      
      emit(DoctorManagementSuccess('Doctor status updated to $newStatus'));
    } catch (e) {
      emit(DoctorManagementError('Action failed: ${e.toString()}'));
    }
  }

  void changeTab(int index) {
    if (state is DoctorManagementLoaded) {
      emit((state as DoctorManagementLoaded).copyWith(selectedTabIndex: index));
    }
  }

  @override
  Future<void> close() {
    _doctorsSubscription?.cancel();
    return super.close();
  }
}
