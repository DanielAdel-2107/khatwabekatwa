import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/view_models/insulin_calculator_cubit/insulin_calculator_cubit.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/views/widgets/insulin_calculator_screen_body.dart';

class InsulinCalculatorScreen extends StatelessWidget {
  const InsulinCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => InsulinCalculatorCubit(getIt<SupabaseClient>())..fetchConstants(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.textPrimary,
                  size: 18,
                ),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          title: Text(
            'Insulin Calculator',
            style: AppTextStyles.title20BlackW600,
          ),
          centerTitle: true,
        ),
        body: const InsulinCalculatorScreenBody(),
      ),
    );
  }
}
