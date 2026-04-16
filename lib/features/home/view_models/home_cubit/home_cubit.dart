import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  Future<void> getUserData() async {
    emit(HomeLoading());
    try {
      final supabase = Supabase.instance.client;
      final userId = supabase.auth.currentUser?.id;
      
      if (userId == null) {
        emit(HomeError("User not logged in"));
        return;
      }

      // 1. Get user data from 'users' table
      final userDoc = await supabase
          .from('users')
          .select('full_name, role, image')
          .eq('id', userId)
          .single();
      
      final String role = userDoc['role'];
      
      if (role == 'admin') {
        final user = UserProfileModel(
          name: userDoc['full_name'] ?? 'Admin',
          email: supabase.auth.currentUser?.email ?? '',
          image: userDoc['image'] ?? 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png',
          height: 0.0,
          weight: 0.0,
        );
        emit(HomeLoaded(user));
        return;
      }

      final String profileTable = (role == 'doctor') ? 'doctors' : 'patients';

      // 2. Get metrics from profileTable
      final profileDoc = await supabase
          .from(profileTable)
          .select()
          .eq('id', userId)
          .single();

      final user = UserProfileModel(
        name: userDoc['full_name'] ?? 'User',
        email: supabase.auth.currentUser?.email ?? '',
        image: userDoc['image'] ?? 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png',
        height: (profileDoc['height'] ?? 0.0).toDouble(),
        weight: (profileDoc['weight'] ?? 0.0).toDouble(),
      );

      emit(HomeLoaded(user));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void changeTab(int index) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(HomeLoaded(currentState.user, currentIndex: index));
    }
  }
}
