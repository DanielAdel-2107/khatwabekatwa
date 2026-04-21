import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/assets/images/app_images.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';
import 'package:khatwabekatwa/features/auth/select_role/view_models/select_role_cubit/select_role_cubit.dart';
import 'package:khatwabekatwa/features/auth/select_role/views/widgets/role_card.dart';

class SelectRoleScreen extends StatelessWidget {
  const SelectRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SelectRoleCubit(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        body: Stack(
          children: [
            // Background Decorative Elements
            Positioned(
              top: -SizeConfig.height * 0.1,
              right: -SizeConfig.width * 0.2,
              child: Container(
                width: SizeConfig.width * 0.6,
                height: SizeConfig.width * 0.6,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ).animate().scale(duration: 1000.ms, curve: Curves.easeOut),
            ),
            
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.05,
                  vertical: SizeConfig.height * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: SizeConfig.height * 0.04),
                    
                    // Header Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome to',
                          style: AppTextStyles.title18Grey.copyWith(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2),
                        Text(
                          'KhatwaBekatwa',
                          style: AppTextStyles.title32PrimaryColorBold.copyWith(
                            fontSize: 36,
                            height: 1.1,
                          ),
                        ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.1),
                        SizedBox(height: SizeConfig.height * 0.015),
                        Text(
                          'Choose your path to get started with the best healthcare experience.',
                          style: AppTextStyles.title16Grey.copyWith(
                            color: AppColors.textSecondary.withOpacity(0.8),
                          ),
                        ).animate().fadeIn(delay: 600.ms),
                      ],
                    ),
                    
                    SizedBox(height: SizeConfig.height * 0.06),
                    
                    // Role Cards
                    Expanded(
                      child: BlocBuilder<SelectRoleCubit, SelectRoleState>(
                        builder: (context, state) {
                          final cubit = context.read<SelectRoleCubit>();
                          return SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              children: [
                                RoleCard(
                                  title: 'Doctor',
                                  description: 'Provide professional medical consultations and manage your patients effectively.',
                                  iconData: Icons.medical_services_rounded,
                                  role: UserRole.doctor,
                                  isSelected: cubit.selectedRole == UserRole.doctor,
                                  onTap: () => cubit.selectRole(UserRole.doctor),
                                ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.2),
                                
                                SizedBox(height: SizeConfig.height * 0.01),
                                
                                RoleCard(
                                  title: 'Patient',
                                  description: 'Monitor your health, track sugar levels, and connect with top diabetes specialists.',
                                  iconData: Icons.person_rounded,
                                  role: UserRole.patient,
                                  isSelected: cubit.selectedRole == UserRole.patient,
                                  onTap: () => cubit.selectRole(UserRole.patient),
                                ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.2),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    
                    // Bottom Section
                    BlocBuilder<SelectRoleCubit, SelectRoleState>(
                      builder: (context, state) {
                        final isAnyRoleSelected = context.read<SelectRoleCubit>().selectedRole != null;
                        return Container(
                          padding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.01),
                          width: double.infinity,
                          child: CustomElevatedButton(
                            name: 'CONTINUE',
                            height: 60,
                            onPressed: isAnyRoleSelected
                                ? () {
                                    final role = context.read<SelectRoleCubit>().selectedRole;
                                    Navigator.pushNamed(
                                      context,
                                      RouteNames.signUpScreen,
                                      arguments: role == UserRole.doctor ? 'doctor' : 'patient',
                                    );
                                  }
                                : null,
                          ),
                        );
                      },
                    ).animate().fadeIn(delay: 1200.ms),
                    
                    SizedBox(height: SizeConfig.height * 0.01),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
