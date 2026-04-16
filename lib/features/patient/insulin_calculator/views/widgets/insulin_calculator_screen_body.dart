import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/view_models/insulin_calculator_cubit/insulin_calculator_cubit.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/view_models/insulin_calculator_cubit/insulin_calculator_state.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/views/widgets/insulin_ai_banner.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/views/widgets/insulin_input_card.dart';
import 'package:khatwabekatwa/features/patient/insulin_calculator/views/widgets/insulin_result_display.dart';

class InsulinCalculatorScreenBody extends StatelessWidget {
  const InsulinCalculatorScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InsulinCalculatorCubit, InsulinCalculatorState>(
      builder: (context, state) {
        if (state is InsulinCalculatorLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is InsulinCalculatorError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline_rounded,
                      color: Colors.red, size: 64),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.title16BlackW500,
                  ),
                ],
              ),
            ),
          );
        }

        if (state is InsulinCalculatorCalculated) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const InsulinAIBanner(),
                const SizedBox(height: 30),
                InsulinInputCard(
                  currentSugar: state.currentSugar,
                  targetSugar: state.targetSugar,
                  carbs: state.carbs,
                  onChanged: (current, target, carbs) {
                    context.read<InsulinCalculatorCubit>().calculateDose(
                          currentSugar: current,
                          targetSugar: target,
                          carbs: carbs,
                        );
                  },
                ),
                const SizedBox(height: 30),
                InsulinResultDisplay(result: state.result),
                const SizedBox(height: 40),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
