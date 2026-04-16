import 'package:khatwabekatwa/features/patient/appointments/models/patient_appointment_model.dart';

abstract class PatientAppointmentsState {}

class PatientAppointmentsInitial extends PatientAppointmentsState {}

class PatientAppointmentsLoading extends PatientAppointmentsState {}

class PatientAppointmentsSuccess extends PatientAppointmentsState {
  final List<PatientAppointmentModel> appointments;

  PatientAppointmentsSuccess({required this.appointments});
}

class PatientAppointmentsFailure extends PatientAppointmentsState {
  final String message;

  PatientAppointmentsFailure(this.message);
}
