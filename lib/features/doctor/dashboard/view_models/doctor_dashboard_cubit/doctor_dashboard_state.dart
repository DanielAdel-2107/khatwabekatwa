import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';

abstract class DoctorDashboardState {}

class DoctorDashboardInitial extends DoctorDashboardState {}

class DoctorDashboardLoading extends DoctorDashboardState {}

class DoctorDashboardLoaded extends DoctorDashboardState {
  final List<AppointmentModel> todayAppointments;
  final List<AppointmentModel> upcomingAppointments;
  final DoctorModel doctor;
  final int selectedTabIndex; // 0 for Today, 1 for Upcoming

  DoctorDashboardLoaded({
    required this.todayAppointments,
    required this.upcomingAppointments,
    required this.doctor,
    this.selectedTabIndex = 0,
  });

  DoctorDashboardLoaded copyWith({
    List<AppointmentModel>? todayAppointments,
    List<AppointmentModel>? upcomingAppointments,
    DoctorModel? doctor,
    int? selectedTabIndex,
  }) {
    return DoctorDashboardLoaded(
      todayAppointments: todayAppointments ?? this.todayAppointments,
      upcomingAppointments: upcomingAppointments ?? this.upcomingAppointments,
      doctor: doctor ?? this.doctor,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }
}

class DoctorDashboardError extends DoctorDashboardState {
  final String message;
  DoctorDashboardError(this.message);
}
