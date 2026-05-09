import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/widgets/custom_app_bar.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/view_models/cubit/complete_profile_cubit.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/view_models/cubit/complete_profile_state.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/widgets/complete_profile_body.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';

class CompleteProfileScreen extends StatelessWidget {
  const CompleteProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final Object? args = ModalRoute.of(context)?.settings.arguments;
    final String role = (args is String) ? args : 'patient'; // Default to patient if missing

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(
        shopName: "Complete Profile",
        showBackButton: true,
        backgroundColor: Colors.white,
      ),
      body: BlocProvider(
        create: (context) => CompleteProfileCubit(),
        child: BlocListener<CompleteProfileCubit, CompleteProfileState>(
          listener: (context, state) {
            if (state is CompleteProfileLoading) {
              CustomQuickAlert.loading();
            } else if (state is LocationCaptured) {
              CustomQuickAlert.dismiss();
            } else if (state is CompleteProfileSuccess) {
              CustomQuickAlert.dismiss();
              CustomQuickAlert.success(
                message: "Profile completed successfully!",
              );
              Future.delayed(const Duration(seconds: 2), () {
                if (role == 'doctor') {
                  Navigator.pushReplacementNamed(
                    context,
                    RouteNames.pendingApprovalScreen,
                  );
                } else {
                  Navigator.pushReplacementNamed(
                    context,
                    RouteNames.dashboardScreen,
                  );
                }
              });
            } else if (state is CompleteProfileError) {
              CustomQuickAlert.dismiss();
              CustomQuickAlert.error(message: state.message);
            }
          },
          child: CompleteProfileBody(role: role),
        ),
      ),
    );
  }
}
