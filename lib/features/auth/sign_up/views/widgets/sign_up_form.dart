import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';
import 'package:khatwabekatwa/core/widgets/custom_text_form_field.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/features/auth/sign_up/view_models/cubit/sign_up_cubit.dart';
import 'package:khatwabekatwa/features/auth/sign_up/view_models/cubit/sign_up_state.dart';

class SignUpForm extends StatefulWidget {
  final String role;
  const SignUpForm({super.key, required this.role});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
        vertical: SizeConfig.height * 0.04,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.04),
            blurRadius: 32,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: AppColors.secondary.withOpacity(0.03),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Full Name", style: AppTextStyles.title14BlackW600),
            SizedBox(height: SizeConfig.height * 0.01),
            CustomTextFormField(
              controller: _nameController,
              hintText: "John Doe",
              prefixIcon: Icons.person_rounded,
              fillColor: AppColors.inputFill,
            ),

            SizedBox(height: SizeConfig.height * 0.025),

            Text("Email Address", style: AppTextStyles.title14BlackW600),
            SizedBox(height: SizeConfig.height * 0.01),
            CustomTextFormField(
              controller: _emailController,
              hintText: "hello@example.com",
              prefixIcon: Icons.email_rounded,
              fillColor: AppColors.inputFill,
            ),

            SizedBox(height: SizeConfig.height * 0.025),

            Text("Password", style: AppTextStyles.title14BlackW600),
            SizedBox(height: SizeConfig.height * 0.01),
            CustomTextFormField(
              controller: _passwordController,
              hintText: "••••••••",
              prefixIcon: Icons.lock_rounded,
              obscureText: !_isPasswordVisible,
              fillColor: AppColors.inputFill,
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: AppColors.textSecondary,
                  size: 22,
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
            ),

            SizedBox(height: SizeConfig.height * 0.025),

            Text("Confirm Password", style: AppTextStyles.title14BlackW600),
            SizedBox(height: SizeConfig.height * 0.01),
            CustomTextFormField(
              controller: _confirmPasswordController,
              hintText: "••••••••",
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: !_isConfirmPasswordVisible,
              fillColor: AppColors.inputFill,
              suffixIcon: IconButton(
                icon: Icon(
                  _isConfirmPasswordVisible
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: AppColors.textSecondary,
                  size: 22,
                ),
                onPressed: () {
                  setState(() {
                    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                  });
                },
              ),
            ),

            SizedBox(height: SizeConfig.height * 0.04),

            BlocBuilder<SignUpCubit, SignUpState>(
              builder: (context, state) {
                return SizedBox(
                      width: double.infinity,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: CustomElevatedButton(
                          name: state is SignUpLoading
                              ? "Signing Up..."
                              : "Sign Up",
                          height: SizeConfig.height * 0.065,
                          backgroundColor: AppColors.primary,
                          onPressed: state is SignUpLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    context.read<SignUpCubit>().signUp(
                                      name: _nameController.text,
                                      email: _emailController.text,
                                      password: _passwordController.text,
                                      role: widget.role,
                                    );
                                  }
                                },
                          textStyle: AppTextStyles.title18WhiteBold,
                        ),
                      ),
                    )
                    .animate(onPlay: (controller) => controller.repeat())
                    .shimmer(
                      duration: 3000.ms,
                      delay: 2000.ms,
                      color: Colors.white24,
                      angle: 1,
                    );
              },
            ),

            SizedBox(height: SizeConfig.height * 0.02),

            Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "By signing up, you agree to our\n",
                  style: AppTextStyles.title12Grey,
                  children: [
                    TextSpan(
                      text: "Terms of Service",
                      style: AppTextStyles.title12PrimaryColorW500,
                    ),
                    const TextSpan(text: " and "),
                    TextSpan(
                      text: "Privacy Policy",
                      style: AppTextStyles.title12PrimaryColorW500,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: SizeConfig.height * 0.03),

            // Sign In Link
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.popUntil(
                    context,
                    (route) => route.settings.name == RouteNames.signInScreen,
                  );
                },
                child: RichText(
                  text: TextSpan(
                    text: "Already have an account? ",
                    style: AppTextStyles.title14BlackW600.copyWith(
                      color: AppColors.textLight,
                    ),
                    children: [
                      TextSpan(
                        text: "Sign In",
                        style: AppTextStyles.title14Primary600Underline.copyWith(
                          decoration: TextDecoration.none,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2, end: 0),
          ],
        ),
      ),
    );
  }
}
