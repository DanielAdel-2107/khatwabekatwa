import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';
import 'package:animate_do/animate_do.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';

class PendingApprovalScreen extends StatelessWidget {
  const PendingApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String status = (ModalRoute.of(context)!.settings.arguments as String?) ?? 'pending';
    final bool isRejected = status == 'rejected';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FadeInDown(
                child: Icon(
                  isRejected ? Icons.cancel_rounded : Icons.verified_user_rounded,
                  size: 30.w,
                  color: isRejected ? Colors.redAccent : AppColors.primary,
                ),
              ),
              SizedBox(height: 4.h),
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  isRejected ? 'Account Rejected' : 'Account Under Review',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title24BlackBold,
                ),
              ),
              SizedBox(height: 2.h),
              FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: Text(
                  isRejected
                      ? 'Unfortunately, your profile has been rejected by our administration team. Please contact support for more details.'
                      : 'Your profile is currently being reviewed by our administration team. You will be able to access the doctor dashboard once your account is approved.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title16GreyW500,
                ),
              ),
              SizedBox(height: 6.h),
              FadeInUp(
                delay: const Duration(milliseconds: 600),
                child: CustomElevatedButton(
                  onPressed: () async {
                    await Supabase.instance.client.auth.signOut();
                    if (context.mounted) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        RouteNames.signInScreen,
                        (route) => false,
                      );
                    }
                  },
                  name: 'Logout',
                  backgroundColor: Colors.grey[200],
                  forgroundColor: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
