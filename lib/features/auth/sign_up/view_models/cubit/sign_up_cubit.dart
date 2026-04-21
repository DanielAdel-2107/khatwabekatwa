import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/network/supabase/auth/sign_up_with_password.dart';
import 'package:khatwabekatwa/core/network/supabase/database/add_data.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/helpers/zego_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    emit(SignUpLoading());
    try {
      await signUpWithPassword(email: email, password: password);
      final user = getIt<SupabaseClient>().auth.currentUser;
      if (user != null) {
        await addData(
          tableName: 'users',
          data: {
            'id': user.id, 
            'full_name': name, 
            'email': email, 
            'role': role
          },
        );

        try {
          final userDoc = await getIt<SupabaseClient>()
              .from('users')
              .select('zego_id')
              .eq('id', user.id)
              .maybeSingle();

          if (userDoc != null && userDoc['zego_id'] != null) {
            await ZegoServices.onUserLogin(
              userId: userDoc['zego_id'].toString(),
              userName: name,
            );
          }
        } catch (e) {
          log('Zego Initialization Error on SignUp: $e');
        }

        emit(SignUpSuccess(role: role));
      } else {
        emit(SignUpError(message: 'User authentication failed.'));
      }
    } catch (e) {
      log(e.toString());
      emit(SignUpError(message: e.toString()));
    }
  }
}
