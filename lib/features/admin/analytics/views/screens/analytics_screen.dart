import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/widgets/custom_app_bar.dart';
import 'package:khatwabekatwa/features/admin/analytics/view_models/analytics_cubit/analytics_cubit.dart';
import 'package:khatwabekatwa/features/admin/analytics/views/widgets/analytics_body.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AnalyticsCubit()..loadAnalytics(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: const CustomAppBar(
          shopName: 'Platform Analytics',
          showBackButton: true,
        ),
        body: const AnalyticsBody(),
      ),
    );
  }
}
