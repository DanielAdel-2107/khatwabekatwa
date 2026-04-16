import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class InsulinInputCard extends StatelessWidget {
  final double currentSugar;
  final double targetSugar;
  final double carbs;
  final Function(double, double, double) onChanged;

  const InsulinInputCard({
    super.key,
    required this.currentSugar,
    required this.targetSugar,
    required this.carbs,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        children: [
          _buildSliderFactor(
            label: 'Current Sugar',
            value: currentSugar,
            min: 50,
            max: 400,
            unit: 'mg/dL',
            icon: Icons.monitor_heart_rounded,
            color: Colors.redAccent,
            onChanged: (val) => onChanged(val, targetSugar, carbs),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(height: 1),
          ),
          _buildSliderFactor(
            label: 'Target Sugar',
            value: targetSugar,
            min: 70,
            max: 150,
            unit: 'mg/dL',
            icon: Icons.ads_click_rounded,
            color: Colors.green,
            onChanged: (val) => onChanged(currentSugar, val, carbs),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(height: 1),
          ),
          _buildSliderFactor(
            label: 'Carbs',
            value: carbs,
            min: 0,
            max: 150,
            unit: 'grams',
            icon: Icons.restaurant_menu_rounded,
            color: Colors.orange,
            onChanged: (val) => onChanged(currentSugar, targetSugar, val),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderFactor({
    required String label,
    required double value,
    required double min,
    required double max,
    required String unit,
    required IconData icon,
    required Color color,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(label, style: AppTextStyles.title16BlackW500),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${value.toInt()} $unit',
                style: AppTextStyles.title14PrimaryColor.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: color,
            inactiveTrackColor: color.withOpacity(0.1),
            thumbColor: color,
            overlayColor: color.withOpacity(0.1),
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
