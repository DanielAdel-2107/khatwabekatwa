import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/admin/analytics/view_models/analytics_cubit/analytics_cubit.dart';
import 'package:khatwabekatwa/features/admin/analytics/view_models/analytics_cubit/analytics_state.dart';
import 'package:khatwabekatwa/features/admin/analytics/views/widgets/requests_bar_chart.dart';
import 'package:khatwabekatwa/features/admin/analytics/views/widgets/specialty_bar_chart.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class AnalyticsBody extends StatelessWidget {
  const AnalyticsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalyticsCubit, AnalyticsState>(
      builder: (context, state) {
        if (state is AnalyticsLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AnalyticsError) {
          return Center(child: Text(state.message, style: AppTextStyles.title18BlackBold));
        } else if (state is AnalyticsLoaded) {
          final snapshot = state.snapshot;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ─── TOP 3 KPI CARDS ──────────────────────────────────
                FadeInDown(
                  duration: const Duration(milliseconds: 500),
                  child: _buildKpiRow(snapshot),
                ),
                SizedBox(height: 3.h),

                // ─── REQUESTS OVER TIME ───────────────────────────────
                FadeInUp(
                  delay: const Duration(milliseconds: 150),
                  duration: const Duration(milliseconds: 500),
                  child: _buildSection(
                    title: 'Requests Over Time',
                    icon: Icons.calendar_today_rounded,
                    iconColor: const Color(0xFF4F6AF5),
                    child: SizedBox(
                      height: 200,
                      child: RequestsBarChart(requestsByDate: snapshot.requestsByDate),
                    ),
                  ),
                ),
                SizedBox(height: 2.5.h),

                // ─── REQUEST STATUS CIRCULAR ──────────────────────────
                FadeInUp(
                  delay: const Duration(milliseconds: 250),
                  duration: const Duration(milliseconds: 500),
                  child: _buildSection(
                    title: 'Request Status',
                    icon: Icons.donut_large_rounded,
                    iconColor: const Color(0xFFE67E22),
                    child: _buildRequestStatusCircles(snapshot),
                  ),
                ),
                SizedBox(height: 2.5.h),

                // ─── DOCTORS ROW ──────────────────────────────────────
                FadeInUp(
                  delay: const Duration(milliseconds: 350),
                  duration: const Duration(milliseconds: 500),
                  child: _buildSection(
                    title: 'Doctors by Specialty',
                    icon: Icons.medical_services_rounded,
                    iconColor: const Color(0xFF8E44AD),
                    child: SizedBox(
                      height: 220,
                      child: SpecialtyBarChart(specialtyData: snapshot.specialtyDistribution),
                    ),
                  ),
                ),
                SizedBox(height: 2.5.h),

                // ─── DOCTOR STATUS (Pending vs Approved) ─────────────
                FadeInUp(
                  delay: const Duration(milliseconds: 400),
                  duration: const Duration(milliseconds: 500),
                  child: _buildDoctorStatusCards(snapshot),
                ),
                SizedBox(height: 2.5.h),

                // ─── PATIENTS DISTRIBUTION ────────────────────────────
                FadeInUp(
                  delay: const Duration(milliseconds: 450),
                  duration: const Duration(milliseconds: 500),
                  child: _buildSection(
                    title: 'Patients by Diabetes Type',
                    icon: Icons.people_alt_rounded,
                    iconColor: const Color(0xFF27AE60),
                    child: _buildPatientsList(snapshot),
                  ),
                ),
                SizedBox(height: 4.h),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // TOP KPI CARDS: Requests | Patients | Doctors
  // ═══════════════════════════════════════════════════════════════
  Widget _buildKpiRow(dynamic snapshot) {
    return Row(
      children: [
        Expanded(
          child: _buildKpiCard(
            title: 'Requests',
            value: snapshot.totalRequests,
            icon: Icons.assignment_rounded,
            gradient: const LinearGradient(
              colors: [Color(0xFF4F6AF5), Color(0xFF2EBAF1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: _buildKpiCard(
            title: 'Patients',
            value: snapshot.totalPatients,
            icon: Icons.people_alt_rounded,
            gradient: const LinearGradient(
              colors: [Color(0xFF27AE60), Color(0xFF2ECC71)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: _buildKpiCard(
            title: 'Doctors',
            value: snapshot.totalDoctors,
            icon: Icons.medical_services_rounded,
            gradient: const LinearGradient(
              colors: [Color(0xFF8E44AD), Color(0xFFBB5CE8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKpiCard({
    required String title,
    required int value,
    required IconData icon,
    required Gradient gradient,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(height: 12),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: value.toDouble()),
            duration: const Duration(milliseconds: 1200),
            curve: Curves.easeOutCirc,
            builder: (context, val, child) {
              return Text(
                val.toInt().toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // SECTION WRAPPER
  // ═══════════════════════════════════════════════════════════════
  Widget _buildSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const SizedBox(width: 10),
              Text(title, style: AppTextStyles.title16BlackBold),
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // REQUEST STATUS CIRCLES
  // ═══════════════════════════════════════════════════════════════
  Widget _buildRequestStatusCircles(dynamic snapshot) {
    final statusMap = snapshot.requestStatusStats as Map<String, int>;
    final total = statusMap.values.fold(0, (sum, val) => sum + val);

    if (statusMap.isEmpty) {
      return Center(child: Text('No requests yet', style: AppTextStyles.title12Grey));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: statusMap.entries.map((entry) {
          final progress = total > 0 ? (entry.value / total).clamp(0.0, 1.0) : 0.0;
          final percentage = (progress * 100).toStringAsFixed(1);
          final color = _getStatusColor(entry.key);
          return Padding(
            padding: const EdgeInsets.only(right: 24.0),
            child: Column(
              children: [
                CircularPercentIndicator(
                  radius: 46.0,
                  lineWidth: 10.0,
                  animation: true,
                  animationDuration: 1300,
                  percent: progress,
                  center: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$percentage%',
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: color),
                      ),
                      Text(
                        '${entry.value}',
                        style: TextStyle(fontSize: 10, color: color.withValues(alpha: 0.7), fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  circularStrokeCap: CircularStrokeCap.round,
                  progressColor: color,
                  backgroundColor: color.withValues(alpha: 0.1),
                ),
                const SizedBox(height: 12),
                Text(
                  entry.key.toUpperCase(),
                  style: AppTextStyles.title12BlackColorW400.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // DOCTOR STATUS CARDS (Pending vs Approved)
  // ═══════════════════════════════════════════════════════════════
  Widget _buildDoctorStatusCards(dynamic snapshot) {
    return Row(
      children: [
        Expanded(
          child: _buildStatusTile(
            label: 'Pending',
            value: snapshot.pendingDoctors,
            icon: Icons.hourglass_top_rounded,
            color: const Color(0xFFE67E22),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatusTile(
            label: 'Approved',
            value: snapshot.approvedDoctors,
            icon: Icons.verified_rounded,
            color: const Color(0xFF27AE60),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatusTile(
            label: 'Total',
            value: snapshot.totalDoctors,
            icon: Icons.group_rounded,
            color: const Color(0xFF4F6AF5),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusTile({
    required String label,
    required int value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            '$value',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.title12Grey,
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // PATIENTS BY DIABETES TYPE
  // ═══════════════════════════════════════════════════════════════
  Widget _buildPatientsList(dynamic snapshot) {
    final typesMap = snapshot.patientsByDiabetesType as Map<String, int>;
    final total = typesMap.values.fold(0, (sum, v) => sum + v);

    if (typesMap.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text('No patient data yet', style: AppTextStyles.title12Grey),
        ),
      );
    }

    final colors = [
      const Color(0xFF27AE60),
      const Color(0xFF4F6AF5),
      const Color(0xFFE67E22),
      const Color(0xFF8E44AD),
      Colors.grey,
    ];

    return Column(
      children: typesMap.entries.toList().asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final color = colors[index % colors.length];
        final progress = total > 0 ? (item.value / total) : 0.0;

        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item.key, style: AppTextStyles.title12BlackColorW400.copyWith(fontWeight: FontWeight.w600)),
                        Text('${item.value} patients', style: AppTextStyles.title12Grey),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: progress),
                        duration: const Duration(milliseconds: 1200),
                        curve: Curves.easeOutCubic,
                        builder: (context, val, child) {
                          return LinearProgressIndicator(
                            value: val,
                            backgroundColor: color.withValues(alpha: 0.08),
                            valueColor: AlwaysStoppedAnimation<Color>(color),
                            minHeight: 6,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // HELPERS
  // ═══════════════════════════════════════════════════════════════
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return const Color(0xFF27AE60);
      case 'confirmed':
        return const Color(0xFF4F6AF5);
      case 'cancelled':
        return const Color(0xFFE74C3C);
      case 'pending':
        return const Color(0xFFE67E22);
      default:
        return Colors.grey;
    }
  }
}
