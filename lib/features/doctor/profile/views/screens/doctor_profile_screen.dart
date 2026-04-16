import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/profile/view_models/doctor_profile_cubit/doctor_profile_cubit.dart';
import 'package:khatwabekatwa/features/doctor/profile/view_models/doctor_profile_cubit/doctor_profile_state.dart';
import 'package:khatwabekatwa/features/doctor/profile/views/widgets/doctor_profile_body.dart';
import 'package:khatwabekatwa/core/widgets/custom_app_bar.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return BlocProvider(
      create: (context) => DoctorProfileCubit()..loadProfile(),
      child: BlocListener<DoctorProfileCubit, DoctorProfileState>(
        listener: (context, state) {
          if (state is DoctorProfileLoggedOut) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteNames.signInScreen,
              (route) => false,
            );
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            shopName: 'My Profile',
            showBackButton: false,
            backgroundColor: AppColors.primary,
            iconColor: Colors.white,
            titleStyle: AppTextStyles.title20WhiteBold,
          ),
          body: DoctorProfileBody(),
        ),
      ),
    );
  }
}
