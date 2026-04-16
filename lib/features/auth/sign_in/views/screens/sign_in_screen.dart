import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:khatwabekatwa/features/auth/sign_in/view_models/cubit/sign_in_state.dart';
import 'package:khatwabekatwa/features/auth/sign_in/views/widgets/sign_in_body.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(),
      child: BlocListener<SignInCubit, SignInState>(
        listener: (context, state) {
          if (state is SignInLoading) {
            CustomQuickAlert.loading();
          } else if (state is SignInSuccess) {
            CustomQuickAlert.dismiss();
            if (state.role == 'doctor') {
              Navigator.pushReplacementNamed(context, RouteNames.doctorDashboardScreen);
            } else if (state.role == 'admin') {
              Navigator.pushReplacementNamed(context, RouteNames.adminDashboardScreen);
            } else {
              Navigator.pushReplacementNamed(context, RouteNames.dashboardScreen);
            }
          } else if (state is SignInIncompleteProfile) {
            CustomQuickAlert.dismiss();
            Navigator.pushNamed(
              context,
              RouteNames.completeProfileScreen,
              arguments: state.role,
            );
          } else if (state is SignInPendingApproval) {
            CustomQuickAlert.dismiss();
            Navigator.pushReplacementNamed(
              context,
              RouteNames.pendingApprovalScreen,
              arguments: state.status,
            );
          } else if (state is SignInError) {
            CustomQuickAlert.dismiss();
            CustomQuickAlert.error(message: state.message);
          }
        },
        child: const Scaffold(
          backgroundColor: Colors.white,
          body: SignInBody(),
        ),
      ),
    );
  }
}
