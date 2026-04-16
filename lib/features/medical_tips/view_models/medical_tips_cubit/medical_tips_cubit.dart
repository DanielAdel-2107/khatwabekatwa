import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/features/medical_tips/models/tip_model.dart';
import 'package:khatwabekatwa/features/medical_tips/view_models/medical_tips_cubit/medical_tips_state.dart';

class MedicalTipsCubit extends Cubit<MedicalTipsState> {
  final SupabaseClient _supabase;
  List<TipModel> _allTips = [];

  MedicalTipsCubit(this._supabase) : super(MedicalTipsInitial());

  Future<void> loadTips() async {
    try {
      emit(MedicalTipsLoading());
      
      final response = await _supabase
          .from('articles')
          .select()
          .order('created_at', ascending: false);

      _allTips = (response as List).map((json) => TipModel.fromJson(json)).toList();

      emit(MedicalTipsLoaded(_allTips));
    } catch (e) {
      emit(MedicalTipsError("Failed to load medical tips. Please try again."));
    }
  }

  void filterByCategory(String category) {
    if (state is MedicalTipsLoaded) {
      if (category == 'All') {
        emit(MedicalTipsLoaded(_allTips, selectedCategory: 'All'));
      } else {
        final filtered = _allTips.where((t) => t.category == category).toList();
        emit(MedicalTipsLoaded(filtered, selectedCategory: category));
      }
    }
  }
}
