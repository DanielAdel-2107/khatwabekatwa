import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';

abstract class DoctorAppointmentDetailsState {}

class DoctorAppointmentDetailsInitial extends DoctorAppointmentDetailsState {}

class DoctorAppointmentDetailsLoading extends DoctorAppointmentDetailsState {}

class DoctorAppointmentDetailsLoaded extends DoctorAppointmentDetailsState {
  final AppointmentModel appointment;

  DoctorAppointmentDetailsLoaded(this.appointment);
}

class DoctorAppointmentDetailsError extends DoctorAppointmentDetailsState {
  final String message;

  DoctorAppointmentDetailsError(this.message);
}

class DoctorAppointmentDetailsStatusLoading extends DoctorAppointmentDetailsState {}

class DoctorAppointmentDetailsStatusUpdated extends DoctorAppointmentDetailsState {
  final AppointmentStatus newStatus;

  DoctorAppointmentDetailsStatusUpdated(this.newStatus);
}
