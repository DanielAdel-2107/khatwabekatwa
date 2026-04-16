import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/network/supabase/auth/sign_in_with_password.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(SignInInitial());

  Future<void> signIn({required String email, required String password}) async {
    emit(SignInLoading());
    try {
      // 1. Authenticate with Supabase
      await signInWithPassword(email: email, password: password);

      final supabase = getIt<SupabaseClient>();
      final currentUser = supabase.auth.currentUser;

      if (currentUser != null) {
        // 2. Fetch user role from 'users' table
        final userDoc = await supabase
            .from('users')
            .select('role')
            .eq('id', currentUser.id)
            .maybeSingle();

        if (userDoc == null) {
          emit(SignInError(message: "User account not found in 'users' table."));
          return;
        }

        final String role = userDoc['role']?.toString().toLowerCase() ?? 'patient';

        // Admin does not need to complete a profile in patients or doctors table
        if (role == 'admin') {
          emit(SignInSuccess(role: role));
          return;
        }

        // 3. Check profile completeness in role-specific table (doctors or patients)
        final String profileTable = (role == 'doctor') ? 'doctors' : 'patients';

        final profileDoc = await supabase
            .from(profileTable)
            .select()
            .eq('id', currentUser.id)
            .maybeSingle();

        if (profileDoc == null) {
          // If the profile entry in the specific table is missing, require profile completion
          emit(SignInIncompleteProfile(role: role));
        } else {
          // Check for doctor approval
          final status = profileDoc['status']?.toString().toLowerCase() ?? 'pending';
          if (role == 'doctor' && !(profileDoc['approved'] as bool? ?? false)) {
            emit(SignInPendingApproval(status: status));
            return;
          }
          // Login success with complete profile
          emit(SignInSuccess(role: role));
        }
      } else {
        emit(SignInError(message: "Authentication failed: User is null."));
      }
    } catch (e) {
      emit(SignInError(message: e.toString()));
    }
  }
}
