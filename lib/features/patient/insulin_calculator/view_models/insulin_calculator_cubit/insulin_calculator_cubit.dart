import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/models/insulin_calculator_result_model.dart';
import 'insulin_calculator_state.dart';

class InsulinCalculatorCubit extends Cubit<InsulinCalculatorState> {
  final SupabaseClient _supabase;
  
  double? _isf;
  double? _icr;
  double? _targetSugar;

  InsulinCalculatorCubit(this._supabase) : super(InsulinCalculatorInitial());

  Future<void> fetchConstants() async {
    try {
      emit(InsulinCalculatorLoading());
      
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception("User not logged in");

      final response = await _supabase
          .from('patients')
          .select('isf, carb_ratio, target_sugar')
          .eq('id', user.id)
          .single();

      _isf = (response['isf'] as num?)?.toDouble() ?? 50.0;
      _icr = (response['carb_ratio'] as num?)?.toDouble() ?? 10.0;
      _targetSugar = (response['target_sugar'] as num?)?.toDouble() ?? 100.0;

      // Initial calculation with fetched target or defaults
      calculateDose(
        currentSugar: _targetSugar! + 50, // Just a starting demo value
        targetSugar: _targetSugar!, 
        carbs: 0
      );
    } catch (e) {
      emit(InsulinCalculatorError("Please complete your medical profile first to use the calculator"));
    }
  }

  void calculateDose({
    required double currentSugar,
    required double targetSugar,
    required double carbs,
  }) {
    if (_isf == null || _icr == null) return;

    double correctionDose = (currentSugar - targetSugar) / _isf!;
    if (correctionDose < 0) correctionDose = 0;

    double carbDose = carbs / _icr!;
    double totalDose = correctionDose + carbDose;

    final result = InsulinCalculatorResult(
      correctionDose: double.parse(correctionDose.toStringAsFixed(1)),
      carbDose: double.parse(carbDose.toStringAsFixed(1)),
      totalDose: double.parse(totalDose.toStringAsFixed(1)),
    );

    emit(InsulinCalculatorCalculated(
      result: result,
      currentSugar: currentSugar,
      targetSugar: targetSugar,
      carbs: carbs,
    ));
  }

  Future<void> saveCalculation(InsulinCalculatorResult result) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;

      await _supabase.from('insulin_logs').insert({
        'user_id': user.id,
        'dose': result.totalDose,
        'reason': 'AI Calculator: Correction(${result.correctionDose}) + Carbs(${result.carbDose})',
      });
      
      // Optionally emit a success state or just keep the current calculation visible
    } catch (e) {
      // Handle error
    }
  }
}
