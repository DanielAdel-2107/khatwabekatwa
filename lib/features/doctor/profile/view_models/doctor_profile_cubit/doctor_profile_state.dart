import 'package:khatwabekatwa/core/models/doctor_model.dart';

abstract class DoctorProfileState {}

class DoctorProfileInitial extends DoctorProfileState {}

class DoctorProfileLoading extends DoctorProfileState {}

class DoctorProfileLoaded extends DoctorProfileState {
  final DoctorModel doctor;

  DoctorProfileLoaded(this.doctor);
}

class DoctorProfileError extends DoctorProfileState {
  final String message;
  DoctorProfileError(this.message);
}

class DoctorProfileLoggedOut extends DoctorProfileState {}
