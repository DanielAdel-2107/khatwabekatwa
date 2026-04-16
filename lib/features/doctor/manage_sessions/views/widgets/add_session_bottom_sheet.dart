import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/models/doctor_session_model.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/view_models/manage_sessions_cubit/manage_sessions_cubit.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';

class AddSessionBottomSheet extends StatefulWidget {
  final SessionType initialType;

  const AddSessionBottomSheet({super.key, required this.initialType});

  @override
  State<AddSessionBottomSheet> createState() => _AddSessionBottomSheetState();
}

class _AddSessionBottomSheetState extends State<AddSessionBottomSheet> {
  TimeOfDay? _selectedTime;
  final TextEditingController _priceController = TextEditingController();
  late SessionType _selectedType;

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: SizeConfig.width * 0.06,
        right: SizeConfig.width * 0.06,
        top: SizeConfig.height * 0.03,
        bottom: MediaQuery.of(context).viewInsets.bottom + SizeConfig.height * 0.03,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Add New Session', style: AppTextStyles.title22BlackW600),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.03),
          Text('Session Time', style: AppTextStyles.title16BlackBold),
          SizedBox(height: SizeConfig.height * 0.01),
          GestureDetector(
            onTap: () async {
              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (time != null) setState(() => _selectedTime = time);
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                children: [
                  const Icon(Icons.access_time_rounded, color: AppColors.primary),
                  SizedBox(width: 12),
                  Text(
                    _selectedTime == null ? 'Select Time' : _selectedTime!.format(context),
                    style: _selectedTime == null ? AppTextStyles.title14Grey : AppTextStyles.title16Black,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.03),
          Text('Session Price (EGP)', style: AppTextStyles.title16BlackBold),
          SizedBox(height: SizeConfig.height * 0.01),
          TextField(
            controller: _priceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'e.g. 250',
              fillColor: AppColors.background,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: AppColors.divider),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: AppColors.primary),
              ),
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.04),
          CustomElevatedButton(
            name: 'Confirm and Add',
            width: double.infinity,
            onPressed: () {
              if (_selectedTime != null && _priceController.text.isNotEmpty) {
                final price = double.tryParse(_priceController.text) ?? 0.0;
                context.read<ManageSessionsCubit>().addSession(
                  _selectedTime!.format(context),
                  price,
                  _selectedType,
                );
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
