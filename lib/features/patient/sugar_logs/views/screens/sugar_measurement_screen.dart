import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/view_models/sugar_logs_cubit/sugar_logs_cubit.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/view_models/sugar_logs_cubit/sugar_logs_state.dart';
import 'package:khatwabekatwa/features/patient/sugar_logs/views/widgets/sugar_measurement_screen_body.dart';
import 'package:khatwabekatwa/core/widgets/loading_widget.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class SugarMeasurementScreen extends StatelessWidget {
  const SugarMeasurementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SugarLogsCubit(getIt<SupabaseClient>())..init(),
      child: BlocListener<SugarLogsCubit, SugarLogsState>(
        listener: (context, state) {
          if (state is SugarLogsLoading) {
            LoadingWidget.show(context, message: 'Saving your measurement...');
          } else if (state is SugarLogsError) {
            LoadingWidget.hide(context);
            CustomQuickAlert.error(message: state.message);
          } else if (state is SugarLogsSuccess && state.isSaved) {
            LoadingWidget.hide(context);
            CustomQuickAlert.success(
              message: 'Measurement saved successfully!',
            );
            Future.delayed(const Duration(seconds: 2), () {
              Navigator.pop(context);
            });
          }
        },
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
                  child: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: AppColors.textPrimary, size: 18),
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            title:
                Text('Sugar Measurement', style: AppTextStyles.title20BlackW600),
            centerTitle: true,
          ),
          body: const SafeArea(child: SugarMeasurementScreenBody()),
        ),
      ),
    );
  }
}
