import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/profile/view_models/profile_cubit/profile_cubit.dart';
import 'package:khatwabekatwa/features/profile/view_models/profile_cubit/profile_state.dart';

class HealthRecordScreen extends StatelessWidget {
  const HealthRecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit()..fetchProfile(),
      child: Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final user = state is ProfileLoaded
              ? state.user
              : state is ProfileUpdateSuccess
                  ? state.user
                  : null;

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Header
              SliverAppBar(
                expandedHeight: SizeConfig.height * 0.22,
                pinned: true,
                backgroundColor: AppColors.info,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.info, Color(0xFF0056D2)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: SizeConfig.height * 0.06),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                          child: const Icon(Icons.description_outlined, color: Colors.white, size: 36),
                        ),
                        const SizedBox(height: 12),
                        Text('Electronic Health Record', style: AppTextStyles.title18WhiteBold),
                        Text('Your complete medical summary', style: AppTextStyles.title12White70),
                      ],
                    ),
                  ),
                ),
              ),

              SliverPadding(
                padding: EdgeInsets.all(SizeConfig.width * 0.05),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Personal Info
                    _sectionCard(
                      title: 'Personal Information',
                      icon: Icons.person_outline_rounded,
                      color: AppColors.info,
                      children: [
                        _row('Name', user?.name ?? '--'),
                        _row('Email', user?.email ?? '--'),
                        _row('Age', user?.age != null && user!.age > 0 ? '${user.age} years' : '--'),
                      ],
                    ).animate().fade(delay: 100.ms).slideY(begin: 0.1),

                    const SizedBox(height: 16),

                    // Medical Info
                    _sectionCard(
                      title: 'Medical Parameters',
                      icon: Icons.science_outlined,
                      color: Colors.deepPurple,
                      children: [
                        _row('Diabetes Type', user?.diabetesType.isNotEmpty == true ? user!.diabetesType : '--'),
                        _row('ISF', user?.isf != null && user!.isf > 0 ? '${user.isf} mg/dL per unit' : '--'),
                        _row('Carb Ratio (ICR)', user?.carbRatio != null && user!.carbRatio > 0 ? '1 unit / ${user.carbRatio} g' : '--'),
                        _row('Target Blood Sugar', user?.targetSugar != null && user!.targetSugar > 0 ? '${user.targetSugar.toInt()} mg/dL' : '--'),
                      ],
                    ).animate().fade(delay: 200.ms).slideY(begin: 0.1),

                    const SizedBox(height: 16),

                    // Physical Info
                    _sectionCard(
                      title: 'Physical Metrics',
                      icon: Icons.monitor_weight_outlined,
                      color: AppColors.warning,
                      children: [
                        _row('Height', user?.height != null && user!.height > 0 ? '${user.height} cm' : '--'),
                        _row('Weight', user?.weight != null && user!.weight > 0 ? '${user.weight} kg' : '--'),
                        if (user?.height != null && user!.height > 0 && user.weight > 0)
                          _row('BMI', _calcBmi(user.weight, user.height)),
                      ],
                    ).animate().fade(delay: 300.ms).slideY(begin: 0.1),

                    SizedBox(height: SizeConfig.height * 0.03),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    ),   // closes Scaffold
    );   // closes BlocProvider
  }

  String _calcBmi(double weight, double height) {
    final bmi = weight / ((height / 100) * (height / 100));
    String label;
    if (bmi < 18.5) label = 'Underweight';
    else if (bmi < 25) label = 'Normal';
    else if (bmi < 30) label = 'Overweight';
    else label = 'Obese';
    return '${bmi.toStringAsFixed(1)} ($label)';
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87)),
          ]),
          const Divider(height: 24, thickness: 0.5),
          ...children,
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.black54, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w700)),
      ]),
    );
  }
}
