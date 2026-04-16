import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class UsersDistributionChart extends StatelessWidget {
  final Map<String, int> distribution;

  const UsersDistributionChart({super.key, required this.distribution});

  @override
  Widget build(BuildContext context) {
    if (distribution.isEmpty) return const Center(child: Text('No data'));

    final total = distribution.values.fold(0, (sum, val) => sum + val);

    return Column(
      children: [
        SizedBox(
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Center Label for Donut
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$total',
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.black87),
                  ),
                  Text(
                    'Users',
                    style: AppTextStyles.title12Grey,
                  ),
                ],
              ),
              PieChart(
                PieChartData(
                  sectionsSpace: 4,
                  centerSpaceRadius: 65,
                  pieTouchData: PieTouchData(enabled: true),
                  sections: distribution.entries.map((entry) {
                    final color = _getColorForRole(entry.key);
                    final percentage = (entry.value / total * 100).toStringAsFixed(1);
                    return PieChartSectionData(
                      color: color,
                      value: entry.value.toDouble(),
                      title: '$percentage%',
                      radius: 25,
                      titleStyle: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      badgeWidget: _buildBadge(entry.key, color),
                      badgePositionPercentageOffset: .98,
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: distribution.keys.map((role) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getColorForRole(role),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  role.toUpperCase(),
                  style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBadge(String role, Color color) {
    IconData icon;
    if (role.toLowerCase() == 'patient') icon = Icons.person_rounded;
    else if (role.toLowerCase() == 'doctor') icon = Icons.medical_services_rounded;
    else icon = Icons.admin_panel_settings_rounded;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
          )
        ],
      ),
      child: Icon(icon, size: 14, color: color),
    );
  }

  Color _getColorForRole(String role) {
    switch (role.toLowerCase()) {
      case 'patient':
        return AppColors.primary;
      case 'doctor':
        return const Color(0xFF8E44AD); // Deep Purple
      case 'admin':
        return const Color(0xFFF39C12); // Orange Warning
      default:
        return Colors.grey;
    }
  }
}
