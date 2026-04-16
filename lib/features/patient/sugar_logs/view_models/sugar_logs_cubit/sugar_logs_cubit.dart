import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'sugar_logs_state.dart';

class SugarLogsCubit extends Cubit<SugarLogsState> {
  final SupabaseClient _supabase;

  SugarLogsCubit(this._supabase) : super(SugarLogsInitial());

  double _currentLevel = 100.0;

  void init() {
    emit(SugarLogsSuccess(currentLevel: _currentLevel));
  }

  void updateLevel(double level) {
    _currentLevel = level;
    emit(SugarLogsSuccess(currentLevel: _currentLevel));
  }

  Future<void> saveSugarLog() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      emit(SugarLogsError('You must be logged in to save logs.'));
      return;
    }

    emit(SugarLogsLoading());

    try {
      // 1. Verify user profile exists in patients table
      final patientResult = await _supabase
          .from('patients')
          .select('id')
          .eq('id', userId)
          .maybeSingle();

      if (patientResult == null) {
        emit(SugarLogsError('Please complete your health profile first.'));
        return;
      }

      // 2. Insert into sugar_logs
      await _supabase.from('sugar_logs').insert({
        'user_id': userId,
        'sugar_level': _currentLevel,
        'measured_at': DateTime.now().toIso8601String(),
      });

      emit(SugarLogsSuccess(currentLevel: _currentLevel, isSaved: true));
    } catch (e) {
      emit(SugarLogsError('Failed to save log: ${e.toString()}'));
    }
  }
}
