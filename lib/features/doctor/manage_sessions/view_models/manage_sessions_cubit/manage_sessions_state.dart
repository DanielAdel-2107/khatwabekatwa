import 'package:khatwabekatwa/features/doctor/manage_sessions/models/doctor_session_model.dart';

abstract class ManageSessionsState {}

class ManageSessionsInitial extends ManageSessionsState {}

class ManageSessionsLoading extends ManageSessionsState {}

class ManageSessionsLoaded extends ManageSessionsState {
  final List<DoctorSessionModel> onlineSessions;
  final List<DoctorSessionModel> offlineSessions;
  final int selectedTabIndex; // 0 for Online, 1 for Offline

  ManageSessionsLoaded({
    required this.onlineSessions,
    required this.offlineSessions,
    this.selectedTabIndex = 0,
  });

  ManageSessionsLoaded copyWith({
    List<DoctorSessionModel>? onlineSessions,
    List<DoctorSessionModel>? offlineSessions,
    int? selectedTabIndex,
  }) {
    return ManageSessionsLoaded(
      onlineSessions: onlineSessions ?? this.onlineSessions,
      offlineSessions: offlineSessions ?? this.offlineSessions,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }
}

class ManageSessionsError extends ManageSessionsState {
  final String message;
  ManageSessionsError(this.message);
}
