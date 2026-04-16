import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/settings/view_models/settings_cubit/settings_cubit.dart';
import 'package:khatwabekatwa/features/settings/view_models/settings_cubit/settings_state.dart';
import 'package:khatwabekatwa/features/settings/views/widgets/settings_screen_body.dart';

import 'package:khatwabekatwa/core/app_route/route_names.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsCubit()..loadSettings(),
      child: BlocListener<SettingsCubit, SettingsState>(
        listener: (context, state) {
          if (state is SettingsLoggedOut) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteNames.signInScreen,
              (route) => false,
            );
          }
        },
        child: const Scaffold(
          body: SettingsScreenBody(),
        ),
      ),
    );
  }
}
