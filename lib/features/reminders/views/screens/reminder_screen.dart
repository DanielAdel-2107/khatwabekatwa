import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/reminders/view_models/reminder_cubit/reminder_cubit.dart';
import 'package:khatwabekatwa/features/reminders/view_models/reminder_cubit/reminder_state.dart';

class ReminderScreen extends StatelessWidget {
  const ReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReminderCubit()..loadSettings(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text('Reminders', style: AppTextStyles.title20BlackW600),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.settings_outlined, color: AppColors.textPrimary),
              onPressed: () {},
            ),
          ],
        ),
        body: Stack(
          children: [
            BlocBuilder<ReminderCubit, ReminderState>(
              builder: (context, state) {
                if (state is ReminderLoaded) {
                  final reminder = state.reminder;
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: SizeConfig.height * 0.02),
                        Text(
                          'Stay on track with your health routine 💊',
                          style: AppTextStyles.title16Grey.copyWith(height: 1.4),
                        ).animate().fade().slideX(),
                        SizedBox(height: SizeConfig.height * 0.04),

                        // Insulin Reminder Card
                        _buildReminderCard(
                          context,
                          title: 'Insulin Reminder',
                          icon: Icons.medication_rounded,
                          color: AppColors.accent,
                          isEnabled: reminder.insulinEnabled,
                          onToggle: (val) => context.read<ReminderCubit>().toggleInsulin(val),
                          children: [
                            _buildReminderDetail(
                              'Dose',
                              reminder.insulinDose,
                              Icons.straighten_rounded,
                            ),
                            const Divider(height: 30),
                            _buildReminderDetail(
                              'Time',
                              reminder.insulinTime,
                              Icons.access_time_rounded,
                            ),
                          ],
                        ).animate().fade(delay: 100.ms).slideY(begin: 0.1, end: 0),

                        SizedBox(height: SizeConfig.height * 0.03),

                        // Sugar Check Reminder Card
                        _buildReminderCard(
                          context,
                          title: 'Sugar Check',
                          icon: Icons.bloodtype_rounded,
                          color: AppColors.error,
                          isEnabled: reminder.sugarCheckEnabled,
                          onToggle: (val) => context.read<ReminderCubit>().toggleSugarCheck(val),
                          children: [
                            _buildReminderDetail(
                              'Morning Check',
                              reminder.morningSugarTime,
                              Icons.wb_sunny_rounded,
                            ),
                            const Divider(height: 30),
                            _buildReminderDetail(
                              'Evening Check',
                              reminder.eveningSugarTime,
                              Icons.nightlight_rounded,
                            ),
                          ],
                        ).animate().fade(delay: 200.ms).slideY(begin: 0.1, end: 0),

                        SizedBox(height: SizeConfig.height * 0.05),
                        
                        _buildInsightCard(),
                        SizedBox(height: SizeConfig.height * 0.05),
                      ],
                    ),
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required bool isEnabled,
    required Function(bool) onToggle,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(title, style: AppTextStyles.title18BlackW600),
                ),
                Switch.adaptive(
                  value: isEnabled,
                  onChanged: onToggle,
                  activeColor: color,
                ),
              ],
            ),
          ),
          AnimatedCrossFade(
            firstChild: Container(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
              child: Column(children: children),
            ),
            crossFadeState: isEnabled ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderDetail(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textLight),
        const SizedBox(width: 12),
        Text(label, style: AppTextStyles.title14Grey),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(value, style: AppTextStyles.title14BlackW600),
        ),
      ],
    );
  }

  Widget _buildInsightCard() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Great Start!',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'You\'ve completed 85% of your routine this week. Keep going!',
                  style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              color: Colors.white24,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.trending_up_rounded, color: Colors.white, size: 32),
          ),
        ],
      ),
    ).animate().fade(delay: 300.ms).slideY(begin: 0.1, end: 0);
  }
}
