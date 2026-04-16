import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/settings/view_models/settings_cubit/settings_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final SupabaseClient _supabase = Supabase.instance.client;

  SettingsCubit() : super(SettingsInitial());

  void loadSettings() {
    emit(SettingsLoaded(isDarkMode: false)); // Default
  }

  void toggleDarkMode(bool value) {
    emit(SettingsLoaded(isDarkMode: value));
  }

  Future<void> logout() async {
    try {
      emit(SettingsLoading());
      await _supabase.auth.signOut();
      emit(SettingsLoggedOut());
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }
}
