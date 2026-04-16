import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/admin/dashboard/view_models/admin_dashboard_cubit/admin_dashboard_cubit.dart';
import 'package:khatwabekatwa/features/admin/dashboard/view_models/admin_dashboard_cubit/admin_dashboard_state.dart';
import 'package:khatwabekatwa/features/admin/dashboard/views/widgets/admin_dashboard_cards.dart';

class AdminDashboardBody extends StatelessWidget {
  const AdminDashboardBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminDashboardCubit, AdminDashboardState>(
      builder: (context, state) {
        if (state is AdminDashboardLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AdminDashboardLoaded) {
          return _buildDashboardContent(context, state.stats);
        } else if (state is AdminDashboardError) {
          return Center(
            child: Text(state.message, style: AppTextStyles.title16BlackBold),
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildDashboardContent(BuildContext context, AdminStats stats) {
    final now = DateTime.now();
    final greeting = _getGreeting(now.hour);

    return RefreshIndicator(
      onRefresh: () => context.read<AdminDashboardCubit>().refreshStats(),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        greeting,
                        style: AppTextStyles.title16BlackBold.copyWith(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Admin Panel',
                        style: AppTextStyles.title24BlackBold.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    child: const Icon(Icons.admin_panel_settings_rounded, color: AppColors.primary, size: 28),
                  ),
                ],
              ),
            ),
          ),
          
          // METRICS SECTION (Horizontal Scroll)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text('Platform Pulse', style: AppTextStyles.title18BlackBold),
                  ),
                  SizedBox(
                    height: 155, // Fixed height to completely prevent overflow
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      physics: const BouncingScrollPhysics(),
                      children: [
                        DashboardMetricCard(
                          title: 'Active\nDoctors',
                          value: stats.totalDoctors.toString(),
                          icon: Icons.local_hospital_rounded,
                          color: Colors.blue,
                          backgroundColor: Colors.blue.shade50,
                        ),
                        DashboardMetricCard(
                          title: 'Total\nPatients',
                          value: stats.totalPatients.toString(),
                          icon: Icons.personal_injury_rounded,
                          color: Colors.green,
                          backgroundColor: Colors.green.shade50,
                        ),
                        DashboardMetricCard(
                          title: 'Pending\nApprovals',
                          value: stats.pendingApprovals.toString(),
                          icon: Icons.hourglass_top_rounded,
                          color: Colors.orange,
                          backgroundColor: Colors.orange.shade50,
                        ),
                        DashboardMetricCard(
                          title: 'Published\nArticles',
                          value: stats.totalArticles.toString(),
                          icon: Icons.article_rounded,
                          color: Colors.purple,
                          backgroundColor: Colors.purple.shade50,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // QUICK ACTIONS SECTION
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text('Management Hub', style: AppTextStyles.title18BlackBold),
                  const SizedBox(height: 16),
                  
                  ModernActionCard(
                    title: 'Insights & Analytics',
                    subtitle: 'Real-time platform metrics and revenue',
                    icon: Icons.query_stats_rounded,
                    color: Colors.indigo,
                    onTap: () => Navigator.pushNamed(context, RouteNames.adminAnalyticsScreen),
                  ),
                  const SizedBox(height: 16),
                  
                  ModernActionCard(
                    title: 'Doctors Control',
                    subtitle: 'Review registrations and clinical profiles',
                    icon: Icons.medical_information_rounded,
                    color: Colors.blueAccent,
                    onTap: () => Navigator.pushNamed(context, RouteNames.adminDoctorManagementScreen),
                  ),
                  const SizedBox(height: 16),
                  
                  ModernActionCard(
                    title: 'Users Directory',
                    subtitle: 'Manage patients and access controls',
                    icon: Icons.groups_rounded,
                    color: Colors.teal,
                    onTap: () => Navigator.pushNamed(context, RouteNames.adminUserManagementScreen),
                  ),
                  const SizedBox(height: 16),

                  ModernActionCard(
                    title: 'Content Desk',
                    subtitle: 'Create and moderate medical articles',
                    icon: Icons.auto_stories_rounded,
                    color: Colors.pinkAccent,
                    onTap: () => Navigator.pushNamed(context, RouteNames.adminArticlesListScreen),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting(int hour) {
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }
}
