import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/admin/user_management/view_models/user_management_cubit/user_management_cubit.dart';
import 'package:khatwabekatwa/features/admin/user_management/views/widgets/user_management_body.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserManagementCubit()..getPatients(),
      child: const Scaffold(
        body: UserManagementBody(),
      ),
    );
  }
}
