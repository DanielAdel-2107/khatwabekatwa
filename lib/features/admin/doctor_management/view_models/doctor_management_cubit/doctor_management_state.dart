import 'package:khatwabekatwa/core/models/doctor_model.dart';

abstract class DoctorManagementState {}

class DoctorManagementInitial extends DoctorManagementState {}

class DoctorManagementLoading extends DoctorManagementState {}

class DoctorManagementLoaded extends DoctorManagementState {
  final List<DoctorModel> pendingDoctors;
  final List<DoctorModel> approvedDoctors;
  final List<DoctorModel> rejectedDoctors;
  final int selectedTabIndex;

  DoctorManagementLoaded({
    required this.pendingDoctors,
    required this.approvedDoctors,
    required this.rejectedDoctors,
    this.selectedTabIndex = 0,
  });

  DoctorManagementLoaded copyWith({
    List<DoctorModel>? pendingDoctors,
    List<DoctorModel>? approvedDoctors,
    List<DoctorModel>? rejectedDoctors,
    int? selectedTabIndex,
  }) {
    return DoctorManagementLoaded(
      pendingDoctors: pendingDoctors ?? this.pendingDoctors,
      approvedDoctors: approvedDoctors ?? this.approvedDoctors,
      rejectedDoctors: rejectedDoctors ?? this.rejectedDoctors,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }
}

class DoctorManagementActionLoading extends DoctorManagementState {}

class DoctorManagementSuccess extends DoctorManagementState {
  final String message;
  DoctorManagementSuccess(this.message);
}

class DoctorManagementError extends DoctorManagementState {
  final String message;
  DoctorManagementError(this.message);
}
