import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';

class SpecialtyBarChart extends StatelessWidget {
  final Map<String, int> specialtyData;

  const SpecialtyBarChart({super.key, required this.specialtyData});

  @override
  Widget build(BuildContext context) {
    if (specialtyData.isEmpty) {
      return const Center(child: Text('No specialty data available'));
    }

    // Sort and take top 5
    final sortedData = specialtyData.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final displayData = sortedData.length > 5 ? sortedData.sublist(0, 5) : sortedData;

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: (displayData.map((e) => e.value).fold(0, (max, v) => v > max ? v : max)).toDouble() + 1,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            tooltipRoundedRadius: 8,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              return BarTooltipItem(
                '${displayData[group.x.toInt()].key}\n',
                const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                children: <TextSpan>[
                  TextSpan(
                    text: '${rod.toY.toInt()} Doctors',
                    style: TextStyle(color: AppColors.primary.withOpacity(0.9), fontSize: 10, fontWeight: FontWeight.w500),
                  ),
                ],
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() < 0 || value.toInt() >= displayData.length) {
                  return const SizedBox.shrink();
                }
                final specialty = displayData[value.toInt()].key;
                return Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Text(
                    specialty.length > 8 ? '${specialty.substring(0, 6)}..' : specialty,
                    style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w600),
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: displayData.asMap().entries.map((e) {
          return BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: e.value.value.toDouble(),
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primary.withOpacity(0.6)],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
                width: 22,
                borderRadius: BorderRadius.circular(12),
                backDrawRodData: BackgroundBarChartRodData(
                  show: true,
                  toY: metaDataToY(displayData),
                  color: Colors.grey.withOpacity(0.06),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  double metaDataToY(List<MapEntry<String, int>> data) {
    if (data.isEmpty) return 10;
    return data.map((e) => e.value).fold(0, (max, v) => v > max ? v : max).toDouble() + 1;
  }
}
