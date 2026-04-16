import 'package:flutter_bloc/flutter_bloc.dart';

abstract class SugarMeasurementState {}

class SugarMeasurementInitial extends SugarMeasurementState {}

class SugarMeasurementLoading extends SugarMeasurementState {}

class SugarMeasurementSuccess extends SugarMeasurementState {}

class SugarMeasurementError extends SugarMeasurementState {
  final String message;
  SugarMeasurementError(this.message);
}

class SugarMeasurementCubit extends Cubit<SugarMeasurementState> {
  SugarMeasurementCubit() : super(SugarMeasurementInitial());

  void saveMeasurement(double level) {
    emit(SugarMeasurementLoading());
    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      if (level > 0) {
        emit(SugarMeasurementSuccess());
      } else {
        emit(SugarMeasurementError('Please enter a valid sugar level'));
      }
    });
  }
}
