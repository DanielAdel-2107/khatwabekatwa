import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/widgets/custom_app_bar.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/views/widgets/doctor_dashboard_body.dart';

class DoctorDashboardScreen extends StatelessWidget {
  const DoctorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        shopName: 'Doctor Dashboard',
        showBackButton: false,
      ),
      body: SafeArea(
        child: DoctorDashboardBody(),
      ),
    );
  }
}
