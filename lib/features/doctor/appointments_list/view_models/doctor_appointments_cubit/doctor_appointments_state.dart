import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';

abstract class DoctorAppointmentsListState {}

class DoctorAppointmentsListInitial extends DoctorAppointmentsListState {}

class DoctorAppointmentsListLoading extends DoctorAppointmentsListState {}

class DoctorAppointmentsListLoaded extends DoctorAppointmentsListState {
  final List<AppointmentModel> appointments;
  final String selectedStatus; // 'all', 'pending', 'confirmed', 'completed', 'cancelled'

  DoctorAppointmentsListLoaded(this.appointments, this.selectedStatus);
}

class DoctorAppointmentsListError extends DoctorAppointmentsListState {
  final String message;

  DoctorAppointmentsListError(this.message);
}

class DoctorAppointmentsListStatusLoading extends DoctorAppointmentsListState {}

class DoctorAppointmentsListStatusUpdated extends DoctorAppointmentsListState {
  final AppointmentStatus newStatus;

  DoctorAppointmentsListStatusUpdated(this.newStatus);
}
