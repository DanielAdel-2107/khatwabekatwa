import 'package:khatwabekatwa/features/patient/insulin_calculator/models/insulin_calculator_result_model.dart';

abstract class InsulinCalculatorState {}

class InsulinCalculatorInitial extends InsulinCalculatorState {}

class InsulinCalculatorLoading extends InsulinCalculatorState {}

class InsulinCalculatorCalculated extends InsulinCalculatorState {
  final InsulinCalculatorResult result;
  final double currentSugar;
  final double targetSugar;
  final double carbs;
  
  InsulinCalculatorCalculated({
    required this.result,
    required this.currentSugar,
    required this.targetSugar,
    required this.carbs,
  });
}

class InsulinCalculatorError extends InsulinCalculatorState {
  final String message;
  InsulinCalculatorError(this.message);
}
