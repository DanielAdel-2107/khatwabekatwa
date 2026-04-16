import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';
import 'package:khatwabekatwa/core/widgets/custom_text_form_field.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:khatwabekatwa/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
            color: AppColors.primary.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Email Address", style: AppTextStyles.title14BlackW600),
          SizedBox(height: SizeConfig.height * 0.01),
          Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: _getInputDecorationTheme(),
            ),
            child: CustomTextFormField(
              controller: _emailController,
              hintText: "hello@example.com",
              prefixIcon: Icons.email_rounded,
              fillColor: AppColors.inputFill,
            ),
          ),

          SizedBox(height: SizeConfig.height * 0.025),

          Text("Password", style: AppTextStyles.title14BlackW600),
          SizedBox(height: SizeConfig.height * 0.01),
          Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: _getInputDecorationTheme(),
            ),
            child: CustomTextFormField(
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
          ),

          SizedBox(height: SizeConfig.height * 0.015),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  // TODO: Navigate to forgot password screen
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  "Forgot Password?",
                  style: AppTextStyles.title14Primary600Underline.copyWith(
                    decoration: TextDecoration.none,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: SizeConfig.height * 0.035),

          SizedBox(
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
                name: "Sign In",
                onPressed: () {
                  if (_emailController.text.isNotEmpty &&
                      _passwordController.text.isNotEmpty) {
                    context.read<SignInCubit>().signIn(
                      email: _emailController.text,
                      password: _passwordController.text,
                    );
                  } else {
                    CustomQuickAlert.error(
                      message: "Please enter email and password",
                    );
                  }
                },
              ),
            ),
          ).animate(onPlay: (controller) => controller.repeat())
           .shimmer(duration: 3000.ms, delay: 2000.ms, color: Colors.white24, angle: 1),

          SizedBox(height: SizeConfig.height * 0.03),

          // Sign Up Link
          Center(
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, RouteNames.selectRoleScreen);
              },
              child: RichText(
                text: TextSpan(
                  text: "Don't have an account? ",
                  style: AppTextStyles.title14BlackW600.copyWith(
                    color: AppColors.textLight,
                    fontWeight: FontWeight.w500,
                  ),
                  children: [
                    TextSpan(
                      text: "Sign Up",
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
    );
  }

  InputDecorationTheme _getInputDecorationTheme() {
    return InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inputFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: _getOutlineInputBorder(),
      enabledBorder: _getOutlineInputBorder(),
      focusedBorder: _getOutlineInputBorder(color: AppColors.primary, width: 1.5),
    );
  }

  OutlineInputBorder _getOutlineInputBorder({Color? color, double width = 1.0}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color ?? AppColors.inputBorder, width: width),
    );
  }
}
