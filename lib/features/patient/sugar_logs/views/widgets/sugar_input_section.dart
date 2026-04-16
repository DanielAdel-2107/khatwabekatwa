import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class SugarInputSection extends StatefulWidget {
  final double initialValue;
  final ValueChanged<double> onLevelChanged;

  const SugarInputSection({
    super.key,
    required this.initialValue,
    required this.onLevelChanged,
  });

  @override
  State<SugarInputSection> createState() => _SugarInputSectionState();
}

class _SugarInputSectionState extends State<SugarInputSection> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue.toInt().toString());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateValues(double value) {
    setState(() {
      _controller.text = value.toInt().toString();
    });
    widget.onLevelChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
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
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.edit_note_rounded, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Text(
                'Log Measurement',
                style: AppTextStyles.title18BlackBold,
              ),
            ],
          ),
          const SizedBox(height: 32),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 6,
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.primary.withOpacity(0.1),
              thumbColor: AppColors.primary,
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 12,
                elevation: 4,
              ),
              overlayColor: AppColors.primary.withOpacity(0.1),
            ),
            child: Slider(
              value: widget.initialValue,
              min: 30,
              max: 400,
              onChanged: _updateValues,
            ),
          ),
          const SizedBox(height: 32),
          Container(
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black.withOpacity(0.05)),
            ),
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: AppTextStyles.title28BlackW700,
              onChanged: (value) {
                double? parsed = double.tryParse(value);
                if (parsed != null) {
                  if (parsed < 30) parsed = 30;
                  if (parsed > 400) parsed = 400;
                  widget.onLevelChanged(parsed);
                }
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.transparent,
                suffixText: 'mg/dL',
                suffixStyle: AppTextStyles.title14Grey,
                contentPadding: const EdgeInsets.symmetric(vertical: 20),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 600.ms).slideY(begin: 0.2, end: 0);
  }
}
