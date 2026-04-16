import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/sugar_measurement/view_models/sugar_measurement_cubit/sugar_measurement_cubit.dart';

class SugarMeasurementScreen extends StatefulWidget {
  const SugarMeasurementScreen({super.key});

  @override
  State<SugarMeasurementScreen> createState() => _SugarMeasurementScreenState();
}

class _SugarMeasurementScreenState extends State<SugarMeasurementScreen> {
  final TextEditingController _controller = TextEditingController();
  double _sugarLevel = 100;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SugarMeasurementCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primary),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text('Sugar Measurement', style: AppTextStyles.title20BlackBold),
          centerTitle: true,
        ),
        body: BlocConsumer<SugarMeasurementCubit, SugarMeasurementState>(
          listener: (context, state) {
            if (state is SugarMeasurementSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Measurement saved successfully!'), backgroundColor: Colors.green),
              );
              Navigator.pop(context);
            } else if (state is SugarMeasurementError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.08),
              child: Column(
                children: [
                  SizedBox(height: SizeConfig.height * 0.05),
                  _buildVisualIndicator(),
                  SizedBox(height: SizeConfig.height * 0.06),
                  _buildInputSection(),
                  SizedBox(height: SizeConfig.height * 0.08),
                  _buildSaveButton(context, state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildVisualIndicator() {
    Color indicatorColor = _sugarLevel < 70 ? Colors.orange : (_sugarLevel > 180 ? Colors.red : Colors.green);
    String status = _sugarLevel < 70 ? 'Low' : (_sugarLevel > 180 ? 'High' : 'Normal');

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: indicatorColor.withOpacity(0.2), width: 15),
              ),
            ),
            Container(
              height: 160,
              width: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [BoxShadow(color: indicatorColor.withOpacity(0.1), blurRadius: 20, spreadRadius: 5)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.opacity_rounded, color: indicatorColor, size: 40),
                  Text('${_sugarLevel.toInt()}', style: AppTextStyles.title28BlackW700.copyWith(fontSize: 40, color: indicatorColor)),
                  Text('mg/dL', style: AppTextStyles.title14Grey),
                ],
              ),
            ),
          ],
        ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(color: indicatorColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Text(status, style: TextStyle(color: indicatorColor, fontWeight: FontWeight.bold)),
        ).animate().fade(delay: 300.ms),
      ],
    );
  }

  Widget _buildInputSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Enter your blood sugar level', style: AppTextStyles.title16BlackW500),
        const SizedBox(height: 15),
        Slider(
          value: _sugarLevel,
          min: 30,
          max: 400,
          activeColor: AppColors.primary,
          inactiveColor: AppColors.primary.withOpacity(0.1),
          onChanged: (value) {
            setState(() {
              _sugarLevel = value;
              _controller.text = value.toInt().toString();
            });
          },
        ),
        const SizedBox(height: 15),
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          style: AppTextStyles.title20BlackBold,
          onChanged: (value) {
            double? parsed = double.tryParse(value);
            if (parsed != null && parsed >= 30 && parsed <= 400) {
              setState(() {
                _sugarLevel = parsed;
              });
            }
          },
          decoration: InputDecoration(
            hintText: 'e.g., 120',
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
          ),
        ),
      ],
    ).animate().fade(delay: 500.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildSaveButton(BuildContext context, SugarMeasurementState state) {
    bool isLoading = state is SugarMeasurementLoading;
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : () => context.read<SugarMeasurementCubit>().saveMeasurement(_sugarLevel),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 5,
          shadowColor: AppColors.primary.withOpacity(0.4),
        ),
        child: isLoading
            ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            : const Text('Save Measurement', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    ).animate().fade(delay: 700.ms).slideY(begin: 0.1, end: 0);
  }
}
