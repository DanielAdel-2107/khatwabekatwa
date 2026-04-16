import 'package:khatwabekatwa/core/models/doctor_model.dart';

abstract class DoctorSearchState {}

class DoctorSearchInitial extends DoctorSearchState {}

class DoctorSearchLoading extends DoctorSearchState {}

class DoctorSearchSuccess extends DoctorSearchState {
  final List<DoctorModel> doctors;
  final String query;
  final String? specialty;
  final String? location;
  final double? minRating;

  DoctorSearchSuccess({
    required this.doctors,
    this.query = '',
    this.specialty,
    this.location,
    this.minRating,
  });
}

class DoctorSearchFailure extends DoctorSearchState {
  final String message;
  DoctorSearchFailure(this.message);
}
