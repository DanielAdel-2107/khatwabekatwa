import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'dart:ui';

class LoadingWidget extends StatelessWidget {
  final String? message;
  const LoadingWidget({super.key, this.message});

  static void show(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => LoadingWidget(message: message),
    );
  }

  static void hide(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 5,
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 80,
                    height: 80,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      strokeWidth: 3,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                    ).animate(onPlay: (controller) => controller.repeat())
                     .rotate(duration: 2.seconds),
                  ),
                  Icon(
                    Icons.favorite_rounded,
                    color: AppColors.primary,
                    size: 30,
                  ).animate(onPlay: (controller) => controller.repeat())
                   .scale(
                     begin: const Offset(0.8, 0.8),
                     end: const Offset(1.2, 1.2),
                     duration: 800.ms,
                     curve: Curves.easeInOut,
                   ).then().scale(
                     begin: const Offset(1.2, 1.2),
                     end: const Offset(0.8, 0.8),
                     duration: 800.ms,
                     curve: Curves.easeInOut,
                   ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                message ?? 'Processing...',
                textAlign: TextAlign.center,
                style: AppTextStyles.title16BlackBold.copyWith(
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Please wait a moment',
                style: AppTextStyles.title12Grey,
              ).animate().fade(delay: 200.ms),
            ],
          ),
        ),
      ).animate().scale(
        begin: const Offset(0.8, 0.8),
        end: const Offset(1.0, 1.0),
        duration: 400.ms,
        curve: Curves.easeOutBack,
      ).fade(),
    );
  }
}
