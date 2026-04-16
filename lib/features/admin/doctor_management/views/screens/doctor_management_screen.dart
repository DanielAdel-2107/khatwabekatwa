import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/widgets/custom_app_bar.dart';
import 'package:khatwabekatwa/features/admin/doctor_management/view_models/doctor_management_cubit/doctor_management_cubit.dart';
import 'package:khatwabekatwa/features/admin/doctor_management/views/widgets/doctor_management_body.dart';

class DoctorManagementScreen extends StatelessWidget {
  const DoctorManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DoctorManagementCubit()..streamDoctors(),
      child: const Scaffold(
        appBar: CustomAppBar(
          shopName: 'Doctor Management',
          showBackButton: true,
        ),
        body: DoctorManagementBody(),
      ),
    );
  }
}
