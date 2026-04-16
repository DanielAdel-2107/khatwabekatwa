import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/widgets/custom_app_bar.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/view_models/manage_sessions_cubit/manage_sessions_cubit.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/views/widgets/manage_sessions_body.dart';

class ManageSessionsScreen extends StatelessWidget {
  const ManageSessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return BlocProvider(
      create: (context) => ManageSessionsCubit()..loadSessions(),
      child: const Scaffold(
        appBar: CustomAppBar(
          shopName: 'Manage Sessions',
          showBackButton: true,
        ),
        body: SafeArea(
          child: ManageSessionsBody(),
        ),
      ),
    );
  }
}
