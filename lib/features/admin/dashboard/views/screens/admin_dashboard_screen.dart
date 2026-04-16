import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/widgets/custom_app_bar.dart';
import 'package:khatwabekatwa/features/admin/dashboard/view_models/admin_dashboard_cubit/admin_dashboard_cubit.dart';
import 'package:khatwabekatwa/features/admin/dashboard/view_models/admin_dashboard_cubit/admin_dashboard_state.dart';
import 'package:khatwabekatwa/features/admin/dashboard/views/widgets/admin_dashboard_body.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminDashboardCubit()..startDashboardRealtime(),
      child: BlocListener<AdminDashboardCubit, AdminDashboardState>(
        listener: (context, state) {
          if (state is AdminDashboardLoggedOut) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteNames.signInScreen,
              (route) => false,
            );
          }
        },
        child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor: AppColors.background,
              appBar: CustomAppBar(
                shopName: 'Control Panel',
                showBackButton: false,
                actions: [
                  IconButton(
                    onPressed: () {
                      context.read<AdminDashboardCubit>().logout();
                    },
                    icon: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.logout_rounded,
                        color: Colors.redAccent,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
              body: const AdminDashboardBody(),
            );
          },
        ),
      ),
    );
  }
}
