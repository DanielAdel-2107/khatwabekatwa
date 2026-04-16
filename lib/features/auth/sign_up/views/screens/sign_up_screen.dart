import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/auth/sign_up/view_models/cubit/sign_up_cubit.dart';
import 'package:khatwabekatwa/features/auth/sign_up/view_models/cubit/sign_up_state.dart';
import 'package:khatwabekatwa/features/auth/sign_up/views/widgets/sign_up_form.dart';
import 'package:khatwabekatwa/features/auth/sign_up/views/widgets/sign_up_header.dart';
import 'package:khatwabekatwa/features/auth/sign_up/views/widgets/social_sign_up.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final role =
        ModalRoute.of(context)!.settings.arguments as String? ?? 'patient';

    return BlocProvider(
      create: (context) => SignUpCubit(),
      child: BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpLoading) {
            CustomQuickAlert.loading();
          } else if (state is SignUpSuccess) {
            CustomQuickAlert.dismiss(); // Close loading
            Navigator.pushReplacementNamed(
              context,
              RouteNames.completeProfileScreen,
              arguments: state.role,
            );
          } else if (state is SignUpError) {
            CustomQuickAlert.dismiss(); // Close loading
            CustomQuickAlert.error(message: state.message);
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              _buildBackgroundBlobs(),
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.width * 0.06,
                    vertical: SizeConfig.height * 0.02,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                        color: AppColors.textPrimary,
                        onPressed: () => Navigator.pop(context),
                      ).animate().fade(duration: 400.ms).slideX(begin: -0.2),

                      SizedBox(height: SizeConfig.height * 0.02),

                      const SignUpHeader()
                          .animate()
                          .fade(duration: 800.ms, curve: Curves.easeOut)
                          .slideY(begin: -0.2, curve: Curves.easeOut),

                      SizedBox(height: SizeConfig.height * 0.04),

                      SignUpForm(role: role)
                          .animate()
                          .fade(
                            duration: 900.ms,
                            delay: 300.ms,
                            curve: Curves.easeOut,
                          )
                          .slideY(begin: 0.1, curve: Curves.easeOut),

                      SizedBox(height: SizeConfig.height * 0.04),

                      const SocialSignUp()
                          .animate()
                          .fade(
                            duration: 800.ms,
                            delay: 500.ms,
                            curve: Curves.easeOut,
                          )
                          .slideY(begin: 0.1, curve: Curves.easeOut),

                      SizedBox(height: SizeConfig.height * 0.02),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundBlobs() {
    return Stack(
      children: [
        Positioned(
          top: -SizeConfig.height * 0.05,
          left: -SizeConfig.width * 0.2,
          child: Container(
            width: SizeConfig.width * 0.85,
            height: SizeConfig.width * 0.85,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withOpacity(0.12),
                  AppColors.primary.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 1200.ms).scale(curve: Curves.easeOutExpo),

        Positioned(
              bottom: SizeConfig.height * 0.05,
              right: -SizeConfig.width * 0.2,
              child: Container(
                width: SizeConfig.width * 0.9,
                height: SizeConfig.width * 0.9,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.secondary.withOpacity(0.12),
                      AppColors.secondary.withOpacity(0.0),
                    ],
                  ),
                ),
              ),
            )
            .animate()
            .fadeIn(duration: 1500.ms, delay: 300.ms)
            .scale(curve: Curves.easeOutQuad),
      ],
    );
  }
}
