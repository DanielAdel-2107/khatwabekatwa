import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/view_models/sugar_logs_cubit/sugar_logs_cubit.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/view_models/sugar_logs_cubit/sugar_logs_state.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/views/widgets/sugar_indicator.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/views/widgets/sugar_input_section.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/views/widgets/sugar_save_button.dart';

class SugarMeasurementScreenBody extends StatelessWidget {
  const SugarMeasurementScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SugarLogsCubit, SugarLogsState>(
      buildWhen: (previous, current) => current is SugarLogsSuccess,
      builder: (context, state) {
        final currentLevel = (state is SugarLogsSuccess) ? state.currentLevel : 100.0;
        
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.08),
                child: Column(
                  children: [
                    SizedBox(height: SizeConfig.height * 0.04),
                    
                    // Visual Status Indicator
                    SugarIndicator(sugarLevel: currentLevel),
                    
                    SizedBox(height: SizeConfig.height * 0.06),
                    
                    // Controlled Input Section
                    SugarInputSection(
                      initialValue: currentLevel,
                      onLevelChanged: (level) => 
                          context.read<SugarLogsCubit>().updateLevel(level),
                    ),
                    
                    SizedBox(height: SizeConfig.height * 0.04),
                  ],
                ),
              ),
            ),
            
            // Fixed Bottom Save Button
            Padding(
              padding: EdgeInsets.fromLTRB(
                SizeConfig.width * 0.08,
                0,
                SizeConfig.width * 0.08,
                SizeConfig.height * 0.04,
              ),
              child: SugarSaveButton(
                onPressed: () => context.read<SugarLogsCubit>().saveSugarLog(),
              ),
            ),
          ],
        );
      },
    );
  }
}
